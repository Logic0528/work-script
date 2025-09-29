#!/bin/bash
set -e

if [ -f /etc/hccn.conf ]; then
    post=$(date +"%Y%m%d%H%M%S")
    cp /etc/hccn.conf /etc/hccn.conf.bak-$post
    echo "已备份 hccn.conf 到 hccn.conf.bak-$post"
    echo '' > /etc/hccn.conf
fi

# 获取 NPU 设备数量
N=$(npu-smi info -l | grep Total | awk '{print $4}')
echo "主机 $HOSTNAME NPU设备数: $N"
# N=1

for ((phyid=0; phyid<N; phyid++));do
  # 一般来说，在ZS情况下，lldp的管理IP就是网关和DHCP
  gateway=$(hccn_tool -i "$phyid" -lldp -g | grep IPv4 | awk '{print $2}')

  # dhcp 获取IP
  echo "设备 $phyid 通过 udhcpc 获取IP"
  hccn_tool -i "$phyid" -udhcpc -a timeout 3 quit
  # 提取 ipaddr 和 netmask
  output=$(hccn_tool -i $phyid -ip -g)
  address=$(echo "$output" | grep 'ipaddr:' | cut -d':' -f2)
  netmask=$(echo "$output" | grep 'netmask:' | cut -d':' -f2)
  # 释放dhcp IP 租约；TODO: 若dhcp释放后，有从未分配过IP的机器也使用dhcp会IP分配冲突吗
  hccn_tool -i "$phyid" -udhcpc -r

  # 用于设置静态IP
  hccn_tool -i "$phyid" -ip -s address $address netmask $netmask
  # 配置网关; ref: https://support.huawei.com/enterprise/zh/doc/EDOC1100469494/87fdeb19?idPath=23710424|251366513|22892968|252309113|254184887
  echo "设备 $phyid 设置网关 $gateway"
  hccn_tool -i "$phyid" -gateway -s gateway $gateway

  echo "设备 $phyid 设置网络检测"
  # 设置免费ARP报文; ref: https://support.huawei.com/enterprise/zh/doc/EDOC1100469494/db831c8c?idPath=23710424|251366513|22892968|252309113|254184887
  hccn_tool -i "$phyid" -send_arp -s enable 1
  hccn_tool -i "$phyid" -send_arp -s period 60
  # 配置网络检测对象 IP 为网关; ref: https://support.huawei.com/enterprise/zh/doc/EDOC1100469494/533ad324?idPath=23710424|251366513|22892968|252309113|254184887
  hccn_tool -i "$phyid" -netdetect -s address $gateway

  # others
  echo "设备 $phyid 设置其他参数"
  hccn_tool -i "$phyid" -mtu -s size 9000
  # 关闭TLS; ref: https://support.huawei.com/enterprise/zh/doc/EDOC1100469494/74ffb32f?idPath=23710424|251366513|22892968|252309113|254184887
  hccn_tool -i "$phyid" -tls -s enable 0
  # 走队列5。ZS内部交换机都是队列5，如果服务器侧不是队列5，不走无损流量，性能下降
  hccn_tool -i "$phyid" -pfc -s bitmap 0,0,0,0,0,1,0,0
  # 走队列6，不走业务队列
  hccn_tool -i "$phyid" -dcqcn -s cnp_dscp 48
  hccn_tool -i "$phyid" -dcqcn -s enable 1 alg_mode 0
  # tc配置
  hccn_tool -i "$phyid" -prio_tc -s map 0,0,0,0,0,1,2,0
  hccn_tool -i "$phyid" -tc_cfg -s size 62720,1608960,62720,0,0,0,0,0 waterline 31360,1408960,31360,0,0,0,0,0
  hccn_tool -i "$phyid" -dscp_to_tc -s dscp 46 tc 1
  hccn_tool -i "$phyid" -dscp_to_tc -s dscp 48 tc 2
  hccn_tool -i "$phyid" -dscp_to_tc -s dscp  0 tc 2
done

sleep 5

# 检测网络状态
for ((phyid=0; phyid<N; phyid++));do
  echo "设备 $phyid 网络状态:"
  hccn_tool -i "$phyid" -net_health -g
done