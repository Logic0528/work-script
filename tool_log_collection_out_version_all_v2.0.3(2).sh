#收集带内日志
#!/bin/bash
#$ -S /bin/bash
#$ -cwd
#$ -V
#$ -o /dev/null
#$ -b yes
#$ -hard 
#===============================================================================
# File name     : tool_log_collection_out_version_all.sh
# Version       : 1.8
# Date          : 2023年11月16日 19:18:08
# History       : create - 2023年11月17日 15:01:09
#===============================================================================
#===============================================================================
# File name     : tool_log_collection_out_version_all_v1.6.sh
# Version       : 1.6
# Date          : 2024年06月18日 19:18:08
# History       : create - 2024年6月20日16:08:03
# Change Log    : 1.网络信息采集时调整日志级别
#                 2.hccn_tool采集指标增加
#               : 3.环境env采集
#===============================================================================
#===============================================================================
# File name     : tool_log_collection_out_version_all_v1.7.sh
# Version       : 1.7
# Date          : 2024年12月18日 19:18:08
# History       : create - 2024年12月20日16:08:03
# Change Log    : 1.加入link_down_collect_v1.18的命令
#                 2.加入升级检查相关命令
#               : 3.新增ascend-dmi日志收集
#               : 4.Timeout不支持场景兼容
#===============================================================================
#===============================================================================
# File name     : tool_log_collection_out_version_all_v1.8.sh
# Version       : 1.8
# Date          : 2025年03月24日 19:18:08
# History       : create - 2025年03月24日16:08:03
# Change Log    : 1.网络信息采集时调整日志级别
#                 2.hccn_tool采集指标增加
#               : 3.环境env采集
#               : 4.证书采集
#===============================================================================
#===============================================================================
# File name     : tool_log_collection_out_version_all_v1.8.4.sh
# Version       : 1.8.4
# Date          : 2025年06月14日 15:55:08
# History       : create - 025年06月14日16:08:03
# Change Log    : 1.兼容A3
#                 2.加部分命令
#===============================================================================
#===============================================================================
# File name     : tool_log_collection_out_version_all_v1.8.5.sh
# Version       : 1.8.5
# Date          : 2025年07月03日 15:55:08
# History       : create - 2025年03月24日16:08:03
# Change Log    : 1.优化进度条逻辑，不会再出现device日志还没有收集完就开始压缩导致的报错
#                 2.减少部分报错信息打印
#               : 3.现在npu_card_info的信息可以被正确的记录到对应文件下
#               : 4.添加部分命令
#===============================================================================
#===============================================================================
# File name     : tool_log_collection_out_version_all_v1.9.0.sh
# Version       : 1.9.0
# Date          : 2025年06月26日 15:55:08
# History       : create - 2025年06月26日16:08:03
# Change Log    : 1.现在A3 的hccs的相关命令 可以正确的收集2个die（总共16个device）的信息
#                 2.优化hccs_tool的显示：现在会把原命令打印在回显前，方便查看
#===============================================================================
#===============================================================================
# File name     : tool_log_collection_out_version_all_v1.9.2.sh
# Version       : 1.9.2
# Date          : 2025年07月1日 15:55:08
# History       : create - 2025年07月1日16:08:03
# Change Log    : 1.在version_info下加入了免驱查询固件的方法
#                 2.修复了在thin模式下重复收集syslog的问题
#===============================================================================
#===============================================================================
# File name     : tool_log_collection_out_version_all_v1.9.3.sh
# Version       : 1.9.3
# Date          : 2025年07月03日 15:55:08
# History       : create - 2025年03月24日16:08:03
# Change Log    : 1.现在压缩包的名称在前面加入了该设备的SN 如果是多个设备的话不容易搞混
#                 2.优化了hccn 和 device日志的进度显示
#===============================================================================
#===============================================================================
# File name     : tool_log_collection_out_version_all_v1.9.4.sh
# Version       : 1.9.4
# Date          : 2025年07月04日 15:55:08
# History       : create - 2025年07月13日16:08:03
# Change Log    : 1.加入了hccn_tool -i {id} -serdes -g
#                 2.现在生成的压缩包会有脚本版本号
#===============================================================================
#===============================================================================
# File name     : tool_log_collection_out_version_all_v2.0.0.sh
# Version       : 2.0.0
# Date          : 2025年07月04日 15:55:08
# History       : create - 2025年07月15日16:08:03
# Change Log    : 1.加入参数--all,--mcuonly
#                 2.由于现网反馈mcu日志收集时间过长，所以现在默认不再收集mcu日志
#                 3.mcu日志现在有了1个小时的超时时间
#                 4.去除了mcu日志收集失败自动会重复的机制，用户可以用mcuonly参数只收集mcu日志
#===============================================================================
# File name     : tool_log_collection_out_version_all_v2.0.1.sh
# Version       : 2.0.1
# Date          : 2025年07月22日 15:55:08
# History       : create - 2025年07月22日16:08:03
# Change Log    : 1.去除 hccn_tool -I device_id -hilink_info -t 0/1
#                 2.去除 hccn_tool -I device_id -down_data -g
#===============================================================================
# File name     : tool_log_collection_out_version_all_v2.0.2.sh
# Version       : 2.0.2
# Date          : 2025年07月31日 15:55:08
# History       : create - 2025年07月31日16:08:03
# Change Log    : 1.hccn_tool 增加一个进程进行采集，压缩收集时间
#                 2.npu-smi的信息通过类型而不是卡进行分类
#                 3.加入hccn_tool -i $i -optical -dump all等22个网络配置收集命令
#===============================================================================
# File name     : tool_log_collection_out_version_all_v2.0.3.sh
# Version       : 2.0.3
# Date          : 2025年08月20日 15:34:08
# History       : create - 2025年07月31日16:08:03
# Change Log    : 1.兼容掉卡场景，对查询不到的卡，不进行进行采集，减少收集时间
#                 2.增加 A3 var/log/lingqu 日志收集
#                 3.修复-dump all有些场景下发失败的问题，现在下发失败会重复下发3次
#===============================================================================
#{{{ get script_path
version=""
mcuonly=no
nomcu=yes
all=no
thin=no
#判断设备是否支持timeout
if timeout --h >/dev/null 2>&1; 
then
   export HAS_TIMEOUT="timeout 30s"
   export HAS_TIMEOUT_60M="timeout 60m"
else
   export HAS_TIMEOUT=""
   export HAS_TIMEOUT_30M=""
fi


 # 判断架构
arch_echo=$(uname -m)
if [[ "$arch_echo" =~ ^i[3-6]86$ ]] || [[ "$arch_echo" == "x86_64" ]]; then
	arch="x86"
else
	arch="arm"
fi


npu_list=()
device_list=()

# 读取 npu-smi 输出
while IFS= read -r line; do
    # 提取 NPU ID
    if [[ $line =~ NPU[[:space:]]+ID[[:space:]]*:[[:space:]]*([0-9\-]+) ]]; then
        npu_id=${BASH_REMATCH[1]}
        
    # 提取 Chip Count
    elif [[ $line =~ Chip[[:space:]]+Count[[:space:]]*:[[:space:]]*([0-9]+) ]]; then
        chip_count=${BASH_REMATCH[1]}

        # 跳过无效 NPU ID
        if [[ -z "$npu_id" || $npu_id -eq -1 ]]; then
            unset npu_id
            continue
        fi

        # 记录原始 NPU ID
        npu_list+=("$npu_id")

        # 计算该 NPU 对应的 device ID 起始地址
        start_dev_id=$((npu_id * chip_count))

        # 添加所有属于这个 NPU 的 device ID
        for (( i = 0; i < chip_count; i++ )); do
            device_list+=($((start_dev_id + i)))
        done

        unset npu_id
    fi
done < <(npu-smi info -l 2>/dev/null || echo "")

# 输出结果
echo "NPU List: ${npu_list[*]:-}"
echo "Device List: ${device_list[*]:-}"



product=$(lspci | grep -E "d801|d802" | wc -l)
if [ "$product" -ne 0 ]; then
    dev_count=$((8 + $(uname -a | grep -c 'x86') * 8))
else
    dev_count=16
fi
npu_nums=$((dev_count - 1))



if [[ "$0" =~ ^\/.* ]];
then
    script_path=$0
else
    script_path=$(pwd)/$0
fi
script_path=$(readlink -f $script_path)
script_path=${script_path%/*}
#}}}

#===============================================================================
TOP_PATH=$(pwd)
SN=$(dmidecode -t1 | grep 'Serial Number:' | awk -F': ' '{print $2}')
# 获取自身脚本文件名
script_name=$(basename "$0")
param="${1#--}"              # 去掉"--"前缀
val="${param:-default}"      # 如果param为空，则用default
# 用正则获取版本号（如_v1.9.4）
if [[ "$script_name" =~ (_v[0-9]+(\.[0-9]+)*) ]]; then
    version_suffix="${BASH_REMATCH[1]}"  # version_suffix结果是 _v1.9.4 这种格式
    LOG_FILE_NAME="${SN}_$(date +"%Y-%m-%d_%H%M%S")${version_suffix}_$val"
else
    LOG_FILE_NAME="${SN}_$(date +"%Y-%m-%d_%H%M%S")_$val"
fi
LOG_FILE_PATH=${TOP_PATH}/${LOG_FILE_NAME}
INSTALL_INFO="/lib/davinci.conf"
Driver_Install_Path=`cat /etc/ascend_install.info | grep ^"Driver_Install_Path_Param" | awk -F "=" '{print $2}'`
mkdir -p ${LOG_FILE_PATH}

# log file
FILE_DRIVER_LOG=${LOG_FILE_PATH}/driver_info.log
FILE_OS_LOG=${LOG_FILE_PATH}/OS_info.log
FILE_PCIE_LOG=${LOG_FILE_PATH}/pcie_info.log
FILE_NPU_LOG=${LOG_FILE_PATH}/npu_card_info.log
FILE_HCCN_LOG=${LOG_FILE_PATH}/hccn_tool.log
FILE_SIGNAL_QUALITY_INFO=${LOG_FILE_PATH}/signal_quality.log
FILE_version_info=${LOG_FILE_PATH}/version_info.log
FILE_ENV_LOG=${LOG_FILE_PATH}/env.log
INSTALL_INFO_DIR=${LOG_FILE_PATH}/install_info

get_install_path() {
	INSTALL_PATH=`cat /lib/davinci.conf | awk -F '=' '{print $2}'`
}
get_install_path

echo "Driver_Install_Path:"${Driver_Install_Path}
echo "INSTALL_PATH:"${INSTALL_PATH}

do_tee=y

#===============================================================================

function green_echo () {
        local what=$*
        echo -e "\e[1;32m ${what} \e[0m"
}

function yellow_echo () {
        local what=$*
        echo -e "\e[1;33m[warnning] ${what} \e[0m"
}

function red_echo () {
        local what=$*
        echo -e "\e[1;31m[error] ${what} \e[0m"
        exit 1


}
try_tee() {
	if [ ${do_tee} == "y" ];then
		$1 | tee $2
	fi
}

get_driver_info() {
	# green_echo "================ Collect Driver info =============="
	date  > ${FILE_DRIVER_LOG}
	cat /etc/ascend_install.info  >> ${FILE_DRIVER_LOG}
	cat /etc/ascend_filelist.info >> ${FILE_DRIVER_LOG}
	cat /lib/davinci.conf >> ${FILE_DRIVER_LOG}
	echo "-----------Obtain device log level---------------" >> ${FILE_DRIVER_LOG}
	for i in "${device_list[@]}"; do echo "======>msnpureport -r -d ${i}";${HAS_TIMEOUT} msnpureport -r -d ${i} ; done >> ${FILE_DRIVER_LOG}
}

get_version_info() {
	green_echo "================ Collect Driver Version =============="
	echo "--------------- cat drvier build.info ---------------"
	cat /usr/local/Ascend/driver/build.info 
	echo "--------------- cat drvier version.info ---------------"
	cat ${INSTALL_PATH}/driver/version.info
	echo "--------------- cat firmware version.info ---------------" 
	if [ -f "${Driver_Install_Path}/firmware/version.info" ]; then
		cat ${INSTALL_PATH}/firmware/version.info
	else
		cat /usr/local/Ascend/firmware/version.info
	fi
	echo "--------------- cat drvier version.info ---------------"
	which npu-smi > /dev/null 2>&1
	if [ $? -eq 0 ];then
		${HAS_TIMEOUT} npu-smi info
	else
		echo "npu-smi no exist"
	fi
	echo "--------------- upgrade-tool --device_index -1 --system_version -------------------------"
	${HAS_TIMEOUT} ${INSTALL_PATH}/driver/tools/upgrade-tool --device_index -1 --system_version
	echo "--------------- upgrade-tool --device_index -1 --component -1 --version -------------------------"
	${HAS_TIMEOUT} ${INSTALL_PATH}/driver/tools/upgrade-tool --device_index -1 --component -1 --version
	bdf_list=$(lspci | egrep "d100|d500|d801|d802|d803" | awk '{print $1}') 
	echo "---------------  lspci -vvvs bdf-xxx | grep 4e0-----------------"
	for bdf in $bdf_list ;do lspci -vvvs $bdf -xxx | grep 4e0;done
	echo "--------------- lspci -vvvs begin-------------------------"
	for bdf in $bdf_list; do
		printf "\n--------------- lspci -vvvs %s -xxx ---------------\n" "$bdf"
		if ! lspci -vvvs "$bdf" -xxx 2>&1; then
			printf "Failed to get lspci info for %s\n" "$bdf"
		fi
	done
	echo "--------------- ${HAS_TIMEOUT} ascend-dmi -c ---------------"
	${HAS_TIMEOUT} ascend-dmi -c
	echo "--------------- ${HAS_TIMEOUT} dmidecode -t1 ---------------"
	${HAS_TIMEOUT} dmidecode -t1
	echo "--------------- ${HAS_TIMEOUT} dmidecode -t bios ---------------"
	${HAS_TIMEOUT} dmidecode -t bios

	echo "--------------- firmware version without driver ---------------"
	while read bdf dev rev; do
    	echo "Device: ${dev}, BDF: ${bdf} -> $(
        	lspci -xxxx -s ${bdf} | case ${dev} in
            d801 ) awk '/^d0:/{printf "xx.%s.xx.%s.%s\n", $7, $6, $11$10}' ;;
            d802 ) awk '/4e0:/{printf "xx.%s.xx.%s.%s\n", $9, $6, $8$7}' ;;
            d803 ) awk '/300|320|450/{v[i++]=substr($4,1,1);v[i++]=$5;} END{
                    printf("xx.%s.xx.%s.%s%s%s\n",v[1],v[5],v[4],v[3],v[2]);}' ;;
        	esac
    	) ${rev}"
	done < <(lspci -n | sed -rn 's/^(\S+).* 19e5:(d80.)/\1 \2/p')
}

function get_pcie_log() {
	# green_echo "================ Collect PCIe log =============="
	date > ${FILE_PCIE_LOG}

	echo "--------------- lspci ---------------" 		>> ${FILE_PCIE_LOG}
	lspci | egrep "d100|d500|d801|d802|d803" 				>> ${FILE_PCIE_LOG}

	echo "--------------- bdf_to_devid ---------------" 					>> ${FILE_PCIE_LOG}
	bdf_list=($(lspci | egrep "d100|d500|d801|d802|d803" | awk '{print $1}'))
	cat /sys/bus/pci/devices/0000:${bdf_list[0]}/devdrv_sysfs_bdf_to_devid 	>> ${FILE_PCIE_LOG}
	bdf_list=$(lspci | egrep "d100|d500|d801|d802|d803" | awk '{print $1}') 
	echo "--------------- firmware version ---------------" 				>> ${FILE_PCIE_LOG}
	for bdf in $bdf_list ;do lspci -vvvs $bdf -xxx | grep 4e0;done			>> ${FILE_PCIE_LOG}


	echo "--------------- LnkSta ---------------" >> ${FILE_PCIE_LOG}
	lspci | egrep "d100|d500|d801|d802|d803" | awk '{print $1}'|xargs -i lspci -vvvvs {}|grep -E 'LnkSta:'  >> ${FILE_PCIE_LOG}
	
	echo "--------------- NUMA ---------------" >> ${FILE_PCIE_LOG}
	for bdf in $bdf_list ;do echo ====$bdf====;lspci -vvvs $bdf | egrep "Lnk|NUMA";done >> ${FILE_PCIE_LOG}
	for bdf in $bdf_list ;do echo ====$bdf====;lspci -vvvs $bdf | egrep "NUMA";done >> ${FILE_PCIE_LOG}

	echo "--------------- lspci -tv ---------------" >> ${FILE_PCIE_LOG}
	lspci -tv >> ${FILE_PCIE_LOG}
	echo "--------------- lspci -d 19e5:xxx -k ---------------" >> ${FILE_PCIE_LOG}
	lspci -d 19e5:d803 -k >> ${FILE_PCIE_LOG}
	lspci -d 19e5:d802 -k >> ${FILE_PCIE_LOG}
	lspci -d 19e5:d801 -k >> ${FILE_PCIE_LOG}
	lspci -d 19e5:d500 -k >> ${FILE_PCIE_LOG}
	lspci -d 19e5:d100 -k >> ${FILE_PCIE_LOG}
}

function get_os_info() {
	green_echo "================ Collect os info =============="
	uname -a
	uname -r
	cat /proc/cmdline
	echo "--------------- os info ---------------" >> "${FILE_OS_LOG}"
	hostnamectl	2>/dev/null
	cat /etc/*release*
	cd /etc && ls -d $(pwd)/*|grep "version" | while read -r file; do cat "$file";done
	echo "--------------- meminfo ---------------" >> "${FILE_OS_LOG}"
	cat /proc/meminfo >> "${FILE_OS_LOG}"
	free -h >> "${FILE_OS_LOG}"
	echo "--------------- dmidecode ---------------" >> "${FILE_OS_LOG}"
	dmidecode -t slot >> "${FILE_OS_LOG}"
	echo "--------------- ps -ef ---------------" >> "${FILE_OS_LOG}"
	ps -ef >> "${FILE_OS_LOG}"
	echo "--------------- ls -l /boot ---------------" >> "${FILE_OS_LOG}"
	ls -l /boot >> "${FILE_OS_LOG}"
	echo "--------------- cpuinfo ---------------" >> "${FILE_OS_LOG}"
	cat /proc/cpuinfo >> "${FILE_OS_LOG}"
	echo "--------------- interrupts ---------------" >> "${FILE_OS_LOG}"
	cat /proc/interrupts >> "${FILE_OS_LOG}"
	echo "--------------- last reboot ---------------" >> "${FILE_OS_LOG}"
	last reboot >> "${FILE_OS_LOG}"
	echo "--------------- lsmod ko info ---------------" >> "${FILE_OS_LOG}"
	lsmod >> "${FILE_OS_LOG}"
	echo "--------------- df -h / ---------------" >> "${FILE_OS_LOG}"
	df -h / >> "${FILE_OS_LOG}"
	echo "--------------- df -h /usr/local/Ascend/ ---------------" >> "${FILE_OS_LOG}"
	df -h /usr/local/Ascend/ >> "${FILE_OS_LOG}"
	echo "-----------who -b---------------" 
	who -b >> "${FILE_OS_LOG}"
	echo "-----------lscpu---------------" 
	lscpu >> "${FILE_OS_LOG}"
	echo -e "\n-----------nsystemctl list-units --type service---------------">> ${FILE_OS_LOG}
	systemctl list-units --type service >> ${FILE_OS_LOG}
	echo "-----------systemctl list-units --type service success---------------" >> ${FILE_OS_LOG}
	cd ${LOG_FILE_PATH}
	mkdir ./mod_info
	cd ./mod_info
	lsmod > lsmod.log
	cp /lib/modules/`uname -r`/modules* ./
	cp -rn /lib/modules/`uname -r`/updates/ ./
	cd ${TOP_PATH}
}

function get_kernel_msg() {
	local DIR_KERN_LOG=${LOG_FILE_PATH}/host_kern_log
	cd ${LOG_FILE_PATH}
	# green_echo "================ Collect kern log =============="
	mkdir -p ${DIR_KERN_LOG}
	dmesg > ${DIR_KERN_LOG}/dmesg.log 		2>/dev/null
	dmesg -T > ${DIR_KERN_LOG}/dmesg_T.log 	2>/dev/null
	if [ ${thin} != "yes" ]; then
		cp -r /var/log/messages* ${DIR_KERN_LOG} 	2>/dev/null
		cp -r /var/log/kern*.log ${DIR_KERN_LOG} 	2>/dev/null
		cp -r /var/log/syslog* ${DIR_KERN_LOG}		2>/dev/null
	else
		tail -20000 /var/log/messages  >> ${DIR_KERN_LOG}/host_messages.log 2>/dev/null
    	tail -20000 /var/log/syslog >> "${DIR_KERN_LOG}/host_syslog.log" 2>/dev/null
    fi
}

function get_qemu_log() {
	# green_echo "================ Collect qemu log =============="
	mkdir -p ${LOG_FILE_PATH}/qemu_log
	cp -rf /var/log/libvirt/qemu ${LOG_FILE_PATH}/qemu_log 2>/dev/null
}

function get_device_log() {
	cd ${LOG_FILE_PATH}
  	msnpureport -f >> progress.txt

	# green_echo "================ Collect device log =============="
	cd ${TOP_PATH}
}

function get_install_variable()
{
    INSTALL_PATH=$(cat /lib/davinci.conf | awk -F '=' '{print $2}' | head -1)
}

function collect_ascend_bug_log()
{
	get_install_variable
    green_echo "$(date) start collect ascend_bug_report log" 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    chmod 440 $LOG_COLLECT_RUNING_INFO
    $INSTALL_PATH/driver/tools/ascend_bug_report.sh "$@" 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    mv $TOP_DIR/ascend_log_* $LOG_COLLECT_DIR/
    chmod 440 $LOG_COLLECT_DIR/ascend_log_*
    green_echo "$(date) End collect ascend_bug_report log"1>> $LOG_COLLECT_RUNING_INFO 2>&1
}

function get_npu_log() {
	echo "$(date) start collect run log" >> $LOG_COLLECT_RUNING_INFO
	date > ${FILE_NPU_LOG}

    mkdir -p $LOG_COLLECT_DIR/nputools_log/root
    cd $LOG_COLLECT_DIR/nputools_log/root
    cp /var/log/nputools_LOG_ERR.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_ERR.log.1 ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_ERR.log-[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9] ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_ERR.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_INFO.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_INFO.log.1 ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_INFO.log-[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9] ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_INFO.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_OP.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_OP.log.1 ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_OP.log-[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9] ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    cp /var/log/nputools_LOG_OP.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1

    user_name_list=$(dir /home)
    for user_name in $user_name_list
    do
        if [ ! -d "/home/$user_name/var/log" ]
        then
            continue
        else
            mkdir -p $LOG_COLLECT_DIR/nputools_log/$user_name
            cd $LOG_COLLECT_DIR/nputools_log/$user_name
            cp /home/$user_name/var/log/nputools_LOG_ERR.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cp /home/$user_name/var/log/nputools_LOG_ERR.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cp /home/$user_name/var/log/nputools_LOG_INFO.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cp /home/$user_name/var/log/nputools_LOG_INFO.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cp /home/$user_name/var/log/nputools_LOG_OP.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cp /home/$user_name/var/log/nputools_LOG_OP.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cd $CURRENT_DIR
        fi
    done

	echo "---------------${HAS_TIMEOUT} npu-smi info ---------------" >> "${FILE_NPU_LOG}"
	${HAS_TIMEOUT} npu-smi info >> "${FILE_NPU_LOG}"

	echo "---------------${HAS_TIMEOUT} npu-smi info -l---------------" >> "${FILE_NPU_LOG}"
	${HAS_TIMEOUT} npu-smi info -l >> "${FILE_NPU_LOG}" 

	echo "---------------${HAS_TIMEOUT} npu-smi info -m---------------" >> "${FILE_NPU_LOG}"
	${HAS_TIMEOUT} npu-smi info -m >> "${FILE_NPU_LOG}" 


	chip_list=$(npu-smi info -l | grep "Chip Count" | awk -F ":" '{ print $2 }')
	dev_list=$(npu-smi info -l | grep "NPU ID" | awk -F ":" '{ print $2 }')

	info_types=("board" "health" "ecc" "hccs" "spod-info")
	no_chip_tyes=("common" "board")
	chip_count_list=($chip_list)
	# dev_id_list=npu_list

	for info_type in "${info_types[@]}"; do
		echo "=========== Collect $info_type info for all NPUs =============">> "${FILE_NPU_LOG}"
		j=0
		for dev_id in "${npu_list[@]}"; do
			chip_count=${chip_count_list[j]:-0}
			for ((i=0; i<chip_count; i++)); do
				# "spod-info" 只有PCI为d803才收集
				if [[ "$info_type" == "spod-info" ]]; then
					if ! lspci | grep -q d803; then
						continue
					fi
				fi
				echo "###### NPU $dev_id chip $i $info_type info ######">> "${FILE_NPU_LOG}"
				echo "npu-smi info -t $info_type -i $dev_id -c $i" >> "${FILE_NPU_LOG}"
				${HAS_TIMEOUT} npu-smi info -t $info_type -i $dev_id -c $i >> "${FILE_NPU_LOG}"
			done
			((j++))
		done
	done
	for info_type in "${no_chip_tyes[@]}"; do
		echo "=========== Collect $info_type info for all NPUs =============" >> "${FILE_NPU_LOG}"
		for dev_id in "${npu_list[@]}"; do
			echo "###### NPU $dev_id chip $i $info_type info ######">> "${FILE_NPU_LOG}"
			echo "npu-smi info -t $info_type -i $dev_id ">> "${FILE_NPU_LOG}"
			${HAS_TIMEOUT} npu-smi info -t $info_type -i $dev_id>> "${FILE_NPU_LOG}"
		done
	done

	
	green_echo "$(date) end collect npu log" >> $LOG_COLLECT_RUNING_INFO


	
}

function get_hccn_log_bef_device() {
	cd ${LOG_FILE_PATH}
	date > ${FILE_HCCN_LOG}


	echo "------------optical -dump all---------------" >> ${FILE_HCCN_LOG}


	# 判断是否在 x86 架构，并且 NPU 数量大于等于 8
	# dev_list="0\n1\n2\n3\n4\n5\n6\n7\n8"  # 示例
	# device_list=(0 1 2 3 4 5 6 7 8)       # 示例

	if [[ $arch == "x86" ]] && (( dev_count >= 8 )); then
		# x86 且 8 张卡及以上：每隔一个 ID 执行一次（偶数 ID）

		for i in "${device_list[@]}"; do
			echo "====> hccn_tool -i $i -optical -dump all" >> "${FILE_HCCN_LOG}"
			if (( id % 2 != 0 )); then
				continue
			fi
			count=0
			while [ $count -lt 3 ]; do
				${HAS_TIMEOUT} hccn_tool -i $i -optical -dump all > tmp_hccn_log 2>/dev/null
				cat tmp_hccn_log >> "${FILE_HCCN_LOG}"
				if ! grep -q "I2c is busy" tmp_hccn_log; then
					break
				fi
				((count++))
				echo "[retry $count] I2c is busy, retrying..." >> "${FILE_HCCN_LOG}"
			done
			rm -f tmp_hccn_log
		done
	else
		for i in "${device_list[@]}"; do
			echo "====> hccn_tool -i $i -optical -dump all" >> "${FILE_HCCN_LOG}"
			count=0
			while [ $count -lt 3 ]; do
				${HAS_TIMEOUT} hccn_tool -i $i -optical -dump all > tmp_hccn_log 2>/dev/null
				cat tmp_hccn_log >> "${FILE_HCCN_LOG}"
				if ! grep -q "I2c is busy" tmp_hccn_log; then
					break
				fi
				((count++))
				echo "[retry $count] I2c is busy, retrying..." >> "${FILE_HCCN_LOG}"
			done
			rm -f tmp_hccn_log
		done
	fi



	echo "-----------scdr -t 4---------------" >> ${FILE_HCCN_LOG}
  	# for i in "${device_list[@]}";do echo "====> hccn_tool -i "$i" -scdr -t 4" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i "$i" -scdr -t 4 >> ${FILE_HCCN_LOG} 2>/dev/null;done
	for i in "${device_list[@]}"; do
		echo "====> hccn_tool -i $i -scdr -t 4" >> "${FILE_HCCN_LOG}"
		count=0
		while [ $count -lt 3 ]; do
			${HAS_TIMEOUT} hccn_tool -i "$i" -scdr -t 4 > tmp_hccn_log 2>/dev/null
			cat tmp_hccn_log >> "${FILE_HCCN_LOG}"
			if ! grep -q "I2c is busy" tmp_hccn_log; then
				break
			fi
			((count++))
			echo "[retry $count] I2c is busy, retrying..." >> "${FILE_HCCN_LOG}"
		done
		rm -f tmp_hccn_log
	done
	
	echo -e "\n-----------cdr5 snr 1 times---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -scdr -t 5" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -scdr -t 5 >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-----------cdr5 snr 2 times---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -scdr -t 5" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -scdr -t 5 >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-----------cdr5 snr 3 times---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -scdr -t 5" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -scdr -t 5 >> ${FILE_HCCN_LOG} 2>/dev/null;done

}


function get_hccn_log() {

	echo "-----------link---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}"; do echo "====>hccn_tool -i ${i} -link -g";${HAS_TIMEOUT} hccn_tool -i ${i} -link -g ; done >> ${FILE_HCCN_LOG}
	
	echo "-----------optical---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -optical -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -optical -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo "------------stat_extra -g---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -stat_extra -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -stat_extra -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-----------link stat---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -link_stat -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -link_stat -g >> ${FILE_HCCN_LOG} 2>/dev/null;done
	echo -e "\n-----------serdes -g---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -serdes -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -serdes -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-----------pcs link---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -reg -a 0x106040f0 " >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -reg -a 0x106040f0 >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-----------mac link---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -reg -a 0x10600420" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -reg -a 0x10600420 >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-----------rf lf---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -reg -a 0x10600460" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -reg -a 0x10600460 >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n------------stat_extra -g---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -stat_extra -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -stat_extra -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------hilink_info---------------" >> ${FILE_HCCN_LOG}  //-t 0有风险，-t 1可以输入
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -hilink_info -t 1" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -hilink_info -t 1 >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n------------vnic -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -vnic -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -vnic -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n------------route -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -route -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -route -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------ip_rule -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -ip_rule -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -ip_rule -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------dscp_to_tc -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -dscp_to_tc -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -dscp_to_tc -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------prio_tc -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -prio_tc -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -prio_tc -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------pfc -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -pfc -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -pfc -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------pfc_stat -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -pfc_stat -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -pfc_stat -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------tc_cfg -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -tc_cfg -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -tc_cfg -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------tc_stat -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -tc_stat -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -tc_stat -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------speed -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -speed -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -speed -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------shaping -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -shaping -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -shaping -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------cur_tc_buf -g tc---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -cur_tc_buf -g tc" >> ${FILE_HCCN_LOG};for  tc in 0 1 2 3;do ${HAS_TIMEOUT} hccn_tool -i $i -cur_tc_buf -g tc $tc >> ${FILE_HCCN_LOG} 2>/dev/null;done;done

	echo -e "\n-------------udp -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -udp -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -udp -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------netdetect -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -netdetect -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -netdetect -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------mac -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -mac -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -mac -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------mtu -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -mtu -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -mtu -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-------------mtu -g---------------" >> ${FILE_HCCN_LOG} 
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -mtu -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -mtu -g >> ${FILE_HCCN_LOG} 2>/dev/null;done
	
	#查询所有卡的【纠前误码统计】，重定向输出到${FILE_HCCN_LOG}
	echo -e "\n-----------纠前误码统计---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -reg -a 0x10608908" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -reg -a 0x10608908 >> ${FILE_HCCN_LOG} 2>/dev/null;done

	#查询所有卡的【纠后误码统计】，重定向输出到${FILE_HCCN_LOG}
	echo -e "\n-----------纠后误码统计--------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -reg -a 0x10608910" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -reg -a 0x10608910 >> ${FILE_HCCN_LOG} 2>/dev/null;done

	#查询所有卡【未纠正误码统计】，重定向输出到${FILE_HCCN_LOG}
	echo -e "\n-----------未纠正误码统计---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -reg -a 0x10608918" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -reg -a 0x10608918 >> ${FILE_HCCN_LOG} 2>/dev/null;done

	#查询所有卡【pcs err】，重定向输出到${FILE_HCCN_LOG}
	echo -e "\n-----------pcs err---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -reg -a 0x1060446c" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -reg -a 0x1060446c >> ${FILE_HCCN_LOG} 2>/dev/null;done
	
	echo -e "\n-----------status---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -status -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -status -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-----------stat---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -stat -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -stat -g >> ${FILE_HCCN_LOG} 2>/dev/null;done
	
	#查询cdr snr是否有异常
	echo -e "\n-----------lldp---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -lldp -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -lldp -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n-----------ip---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -ip -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -ip -g >> ${FILE_HCCN_LOG} 2>/dev/null;done
	
	echo -e "\n------------tls -g---------------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}"; do echo "====> hccn_tool -i "$i" -tls -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i "$i" -tls -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo -e "\n------------tlsca -showcert all--------" >> ${FILE_HCCN_LOG}
	for i in "${device_list[@]}";do echo "====> hccn_tool -i $i -tlsca -showcert all" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i $i -tlsca -showcert all >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo "-------------optical -g v2---------------" >> ${FILE_HCCN_LOG}
  	for i in "${device_list[@]}";do echo "====> hccn_tool -i "$i" -optical -g v2" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i "$i" -optical -g v2 >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo "--------------optical -g dfx_cfg---------------" >> ${FILE_HCCN_LOG}
  	for i in "${device_list[@]}";do echo "====> hccn_tool -i "$i" -optical -g dfx_cfg" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i "$i" -optical -g dfx_cfg >> ${FILE_HCCN_LOG} 2>/dev/null;done

	echo "--------------auto_downgrade -g---------------" >> ${FILE_HCCN_LOG}
  	for i in "${device_list[@]}";do echo "====> hccn_tool -i "$i" -auto_downgrade -g" >> ${FILE_HCCN_LOG};${HAS_TIMEOUT} hccn_tool -i "$i" -auto_downgrade -g >> ${FILE_HCCN_LOG} 2>/dev/null;done

  	echo "-----------driver_link success---------------" >> ${FILE_HCCN_LOG}

	echo -e "\n-----------nmcli con show---------------">> ${FILE_HCCN_LOG}
	nmcli con show 2>&1 | tee -a ${FILE_HCCN_LOG} > /dev/null
	echo "-----------nmcli con show success---------------" >> ${FILE_HCCN_LOG}

	echo "\n-----------net_conf success---------------\n" >> ${FILE_HCCN_LOG}
		
	cp /etc/hccn.conf ./ 2>/dev/null
	cp -rf /var/log/hccn_tool ./ 2>/dev/null
	
	cd ${TOP_PATH}
}

get_signal_quality_info(){
	# 收集眼图数据

	echo "-----------ascend-dmi --sq -t hccs---------------" >> ${FILE_SIGNAL_QUALITY_INFO}
	ascend-dmi --sq -t hccs >> ${FILE_SIGNAL_QUALITY_INFO}
	echo "-----------ascend-dmi --sq -t roce---------------" >> ${FILE_SIGNAL_QUALITY_INFO}
	ascend-dmi --sq -t roce >> ${FILE_SIGNAL_QUALITY_INFO}
	echo "-----------ascend-dmi --sq -t pcie---------------" >> ${FILE_SIGNAL_QUALITY_INFO}
	ascend-dmi --sq -t pcie >> ${FILE_SIGNAL_QUALITY_INFO}
}


function get_linqu_log(){
	# A3 收集灵衢日志
	if lspci | grep -q d803; then
		mkdir -p ${LOG_FILE_PATH}/lingqu
		cp -rf /var/log/lingqu ${LOG_FILE_PATH}/lingqu 2>/dev/null
	fi
}


function get_install_log() {
	green_echo "================ Collect install log =============="
	mkdir -p ${LOG_FILE_PATH}/ascend_seclog
	cp -rf /var/log/ascend_seclog ${LOG_FILE_PATH} 2>/dev/null
	cp -rf /var/log/upgradetool $INSTALL_INFO_DIR 2> /dev/null
	cd ${LOG_FILE_PATH}
}

function show_title() {
    echo
    if [ $1 -eq 1 ]; then
        echo "# $2"
    elif [ $1 -eq 2 ]; then
        echo "## $2"
    elif [ $1 -eq 3 ]; then
        echo "### $2"
    fi
    echo "---"
}

function get_install_log() {
	# green_echo "================ Collect install log =============="


	mkdir -p $INSTALL_INFO_DIR
	cp -rf /var/log/ascend_seclog $INSTALL_INFO_DIR 2>/dev/null
	cp -rf /var/log/upgradetool $INSTALL_INFO_DIR 2> /dev/null


	echo "Collecting install info..." > $INSTALL_INFO_DIR/progress.txt
    cd $INSTALL_INFO_DIR


    (
        echo "[toc]"
        show_title 1 "install path"
        echo "\`\`\`"
        cat /lib/davinci.conf
        echo "\`\`\`"

        show_title 1 "driver info"
        echo "\`\`\`"
        cat /etc/ascend_install.info
        cat /etc/ascend_filelist.info 2>&1
        echo "\`\`\`"

        show_title 1 "driver version"
        echo "\`\`\`"
        $INSTALL_PATH/driver/tools/upgrade-tool --device_index -1 --system_version
        echo "\`\`\`"

        echo "\`\`\`"
        $INSTALL_PATH/driver/tools/upgrade-tool --device_index -1 --component -1 --version
        echo "\`\`\`"

        show_title 1 "module info"
        echo "\`\`\`"
        lsmod | grep drv
        echo "\`\`\`"
        MODULES=$(lsmod | grep drv | awk '{print $1}')
        for i in $MODULES
        do
            echo "\`\`\`"
            modinfo $i 2> /dev/null
            echo "\`\`\`"
        done
    ) >> install_info.md
	echo "end install info..." >> $INSTALL_INFO_DIR/progress.txt
	cd ${LOG_FILE_PATH}
}

function get_driver_log() {
	# green_echo "================ Collect driver log =============="
	cp -rf /var/log/npu "${LOG_FILE_PATH}" > /dev/null 2>&1
	cp -rf /var/log/upgradetool "${LOG_FILE_PATH}" > /dev/null 2>&1
	# green_echo "================ Collect plog log =============="
	cp -rf ~/ascend "${LOG_FILE_PATH}" > /dev/null 2>&1
	# 为了兼容伙伴装备环境的plog采集
	mkdir -p  ${LOG_FILE_PATH}/TestPlat
	if [ -d "~/TestPlat/check2/os_switch_test%NPUAicore_102-TUORDER-16/retfile/plog" ]; then
		cp -rf ~/TestPlat/check2/os_switch_test%NPUAicore_102-TUORDER-16/retfile/plog "${LOG_FILE_PATH}/TestPlat" > /dev/null 2>&1
    fi
}

get_path_env() {
	# green_echo "================ Collect env =============="
	env >> ${FILE_ENV_LOG}
}

function set_imp_log_level() {
	level=$1
	# green_echo "================ Set IMP log level: ${level}=============="
	for i in "${device_list[@]}";do msnpureport -m IMP:${level} -d $i;done
}

function get_ascend_dmi_log() {
	# green_echo "================ Collect ascend dmi log =============="
	mkdir -p ${LOG_FILE_PATH}/ascend-dmi
	cp -rf /var/log/ascend-dmi ${LOG_FILE_PATH} 2>/dev/null

}

function get_crash_log(){
	# green_echo "================ Collect crash log =============="
	mkdir -p ${LOG_FILE_PATH}/crash
	cp -rf /var/log/crash ${LOG_FILE_PATH} 2>/dev/null
}

GREEN='\033[1;32m'
NC='\033[0m'



function collect_mcu_log() {

    local mcu_log_dir mcu_running_log arch arch_echo dev_list id idx

    # 初始化路径
    mkdir -p "${LOG_FILE_PATH}/mcu_log"
    mcu_running_log="${LOG_FILE_PATH}/mcu_log/log_collect_runing_info.txt"

    echo "$(date) start mcu_log" >> "$mcu_running_log"
    chmod 440 "$mcu_running_log"

	
	 # 判断架构
	arch_echo=$(uname -m)
	if [[ "$arch_echo" =~ ^i[3-6]86$ ]] || [[ "$arch_echo" == "x86_64" ]]; then
		arch="x86"
	else
		arch="arm"
	fi

    # 清理日志
    if [ -d "/run/mcu_log" ]; then
        rm -f /run/mcu_log/error_log*.log /run/mcu_log/maintaince_log*.log /run/mcu_log/operate_log*.log >> "$mcu_running_log" 2>/dev/null
    fi

    # 获取设备列表
   	# dev_list=$(npu-smi info -l | grep "NPU ID" | awk -F ":" '{ print $2 }')
    local mcu_npu_list=()
    idx=0

    for id in "${npu_list[@]}"; do
        # x86 并且设备个数>8时，每隔1个收集（即偶数下标）
        if [[ "$arch" == "x86" && $dev_count -gt 8 ]]; then
            (( idx % 2 == 0 )) && mcu_npu_list+=("$id")
            ((idx++))
        else
            mcu_npu_list+=("$id")
        fi
    done

	echo "NPU List: ${npu_list[*]:-}"  >> "$mcu_running_log"
	echo "mcu_npu_list: ${mcu_npu_list[*]:-}"  >> "$mcu_running_log"

	for dev_id in "${mcu_npu_list[@]}"
    do
        (
            npu-smi set -t collect-log -i $dev_id 1>> "$mcu_running_log" 2>&1 
            mkdir -p $LOG_FILE_PATH/mcu_log/card_${dev_id}_mcu_log
            cp -f /run/mcu_log/error_log_${dev_id}_*.log /run/mcu_log/maintaince_log_${dev_id}_*.log /run/mcu_log/operate_log_${dev_id}_*.log $LOG_FILE_PATH/mcu_log/card_${dev_id}_mcu_log/ 1>> "$mcu_running_log" 2>&1
        ) &
    done
    wait
    echo "" >> "$mcu_running_log"
    echo "$(date) end collect mcu_log" >> "$mcu_running_log"
}


function collect_ascend_bug_log()
{
    echo "$(date) start collect ascend_bug_report log" | tee -a $LOG_COLLECT_RUNING_INFO
    chmod 440 $LOG_COLLECT_RUNING_INFO
    $INSTALL_PATH/driver/tools/ascend_bug_report.sh "$@" 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    mv $TOP_DIR/ascend_log_* $LOG_COLLECT_DIR/
    chmod 440 $LOG_COLLECT_DIR/ascend_log_*
    echo "$(date) end collect ascend_bug_report log" | tee -a $LOG_COLLECT_RUNING_INFO
}

function collect_nputools_run_log()
{
    echo "$(date) start collect run log" >> $LOG_COLLECT_RUNING_INFO
    mkdir -p $LOG_COLLECT_DIR/nputools_log/root
    cd $LOG_COLLECT_DIR/nputools_log/root
    cp /var/log/nputools_LOG_ERR.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_ERR.log.1 ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_ERR.log-[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9] ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_ERR.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_INFO.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_INFO.log.1 ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_INFO.log-[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9] ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_INFO.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_OP.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_OP.log.1 ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_OP.log-[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9] ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cp /var/log/nputools_LOG_OP.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
    cd $CURRENT_DIR
    user_name_list=$(dir /home)
    for user_name in $user_name_list
    do
        if [ ! -d "/home/$user_name/var/log" ]
        then
            continue
        else
            mkdir -p $LOG_COLLECT_DIR/nputools_log/$user_name
            cd $LOG_COLLECT_DIR/nputools_log/$user_name
            cp /home/$user_name/var/log/nputools_LOG_ERR.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cp /home/$user_name/var/log/nputools_LOG_ERR.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cp /home/$user_name/var/log/nputools_LOG_INFO.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cp /home/$user_name/var/log/nputools_LOG_INFO.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cp /home/$user_name/var/log/nputools_LOG_OP.log ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cp /home/$user_name/var/log/nputools_LOG_OP.log.bak ./ 1>> $LOG_COLLECT_RUNING_INFO 2>&1
            cd $CURRENT_DIR
        fi
    done
    echo "$(date) end collect run log" | tee -a $LOG_COLLECT_RUNING_INFO
}

function create_log_collect_dir()
{
    LOG_COLLECT_DIR=$LOG_FILE_PATH/npu_log_collect
    if [ ! -d "$LOG_COLLECT_DIR" ]; then
        mkdir -p $LOG_COLLECT_DIR
        if [ $? -ne 0 ]; then
            echo "Error: Create log collect directory failed. Please check." 
            exit 1
        fi
    fi
    LOG_COLLECT_RUNING_INFO=$LOG_COLLECT_DIR/collect_scripts_running_log
}


pack_tar() {
    # 检查关键变量是否为空
    if [ -z "$TOP_PATH" ] || [ -z "$LOG_FILE_PATH" ] || [ -z "$LOG_FILE_NAME" ]; then
        echo "[ERROR]Required variable is empty."
        return 1
    fi

    # 进入目标目录
    pushd "$TOP_PATH" > /dev/null 2>&1 || { echo "[ERROR]Cannot enter $TOP_PATH"; return 1; }
    
    chmod 777 "$LOG_FILE_PATH"
    # sleep 10  # 如果sleep10是必要的请取消注释
    
    tar -czf "${LOG_FILE_NAME}.tar.gz" "$LOG_FILE_NAME" >/dev/null 2>&1
    if [ $? -ne 0 ]; then
        echo "[ERROR]Compressing failed."
        popd > /dev/null
        return 1
    fi

    rm -rf "$LOG_FILE_PATH"
    popd > /dev/null
}


usage() {
    echo "Usage: $(basename $0)"
    echo "  or   $(basename $0) [OPTION]"
    echo "Example:"
    echo "$(basename $0)                    Collect logs other than MCU logs."
	echo "$(basename $0) -all               Collect all logs."
    echo "$(basename $0) -mcuonly           Only collect logs from the MCU."
	echo "$(basename $0) -thin              Do not collect MCU logs, and only collect the latest 20,000 lines of messages and syslog."
    echo "Options:"
    echo "    -h, --help                 Help."
    echo "    -mcuonly, --mcuonly        Only collect logs from the MCU."
    echo "    -thin, --thin              Do not collect MCU logs, and only collect the latest 20,000 lines of messages and syslog."
	echo "    -all, --all                Collect all logs."

}


function parse_args()
{
    while [ "$1" != "" ]; do
        case "$1" in
            -mcuonly | --mcuonly )
				mcuonly=yes
                nomcu=no 
                shift
                ;;
            -all | --all )
                all=yes
				nomcu=no
                shift
                ;;
            -thin | --thin )
                thin=yes
                nomcu=yes
                shift
                ;;
            -h | --help )
                usage
                exit
                ;;
            * )
                usage
                exit 1
        esac
        shift
    done
}

function show_progress() { 
    local progress=$1 
    local width=50 
    local progress_bar=""

    # Calculate the number of "=" to display
    local filled=$((progress * width / 100)) 
    local empty=$((width - filled)) 
    # Create the progress bar string
    progress_bar=$(printf "%${filled}s" "" | tr ' ' '=')
    progress_bar="${progress_bar}$(printf "%${empty}s" "" | tr ' ' '-')"
    # Display the progress bar with percentage
    printf "\rProgress: [${progress_bar}] %d%%" "${progress}" 
    } 



function get_mcu_log_with_timeout() {
    local npu_list_str=$(printf '%s\n' "${npu_list[@]}" | paste -sd ' ')
    local dev_count_str="$dev_count"
    local log_file_path="$LOG_FILE_PATH"

    ${HAS_TIMEOUT_60M} env \
        NPULIST="$npu_list_str" \
        DEV_COUNT="$dev_count_str" \
        LOG_FILE_PATH="$log_file_path" \
        bash -c "
            $(declare -f show_progress)
            $(declare -f collect_mcu_log)
            # 重新定义数组（从环境变量还原）
            IFS=' ' read -ra npu_list <<< \"\$NPULIST\"
            dev_count=\$DEV_COUNT
            LOG_FILE_PATH=\$LOG_FILE_PATH
            collect_mcu_log
        "
}

function get_all() {

	start_time=$(date +%s)
	date > ${LOG_FILE_PATH}/date.txt
	create_log_collect_dir


	get_path_env

	if [ ${mcuonly} != "yes" ]; then

		get_install_log&
		get_install_pid=$!
		get_driver_info&
		get_driver_pid=$!

		get_version_info >> ${FILE_version_info}&
		get_version_pid=$!
		get_pcie_log 2>/dev/null&
		get_pcie_pid=$!
		get_os_info >> ${FILE_OS_LOG}&
		get_os_info_pid=$!
		get_kernel_msg&
		get_kernel_msg_pid=$!
		get_qemu_log&
		get_qemu_pid=$!
		get_driver_log&
		get_driver_pid=$!
		get_ascend_dmi_log&
		get_ascend_dmi_pid=$!
		get_crash_log&
		get_crash_log_pid=$!
		get_signal_quality_info&
		get_signal_quality_pid=$!

		get_npu_log & 
		get_npu_log_pid=$!

		get_linqu_log &
		get_linqu_log_pid=$!

		func_pids=($get_install_pid $get_driver_pid $get_version_pid $get_pcie_pid $get_os_info_pid $kernel_msg_pid $qemu_pid $driver_pid $ascend_dmi_pid $crash_log_pid $signal_quality_pid $get_linqu_log_pid)

		green_echo "waiting for pids \nget_install_pid: $get_install_pid, get_driver_pid: $get_driver_pid, get_version_pid: $get_version_pid, get_pcie_pid: $get_pcie_pid, get_os_info_pid: $get_os_info_pid, get_kernel_msg_pid: $get_kernel_msg_pid, get_qemu_pid: $get_qemu_pid, get_linqu_log_pid:  $get_linqu_log_pid"
		green_echo "get_os_info_pid: $get_os_info_pid, get_kernel_msg_pid: $get_kernel_msg_pid, get_driver_pid: $get_driver_pid, get_ascend_dmi_pid: $get_ascend_dmi_pid, get_crash_log_pid: $get_crash_log_pid, get_signal_quality_pid: $get_signal_quality_pid,get_npu_log_pid: $get_npu_log_pid"

		x=0
		total_steps=${#func_pids[@]}
		show_progress $x $width

		for func_pid in "${func_pids[@]}"; do
			while true; do
				if kill -0 $func_pid 2>/dev/null; then
					sleep 1
				else
					x=$((x + 1))
					show_progress $x $width
					wait $func_pid
					break
				fi
			done
		done

		show_progress 100 $width
		echo ""


		
		# 修改日志为info级别
		green_echo "============Change the log level to info=========="
		set_imp_log_level "info"

		green_echo "============get_hccn_log_bef_device================"
		
		
		total_time=300    # 预计总耗时（秒）
		interval=2       # 进度刷新间隔（秒）
		steps=$((total_time / interval))
		width=50

		get_hccn_log_bef_device &
		get_hccn_log_bef_device_pid=$!


		for ((i=1; i<=100; i++)); do
		show_progress "$i"
		if kill -0 "$get_hccn_log_bef_device_pid" 2>/dev/null; then
			sleep 2  # hccn_log还在运行的进度条
		else
			# 如果发现进程已退出，直接快速推满进度条
			for ((j=i+1;j<=100;j++)); do
				show_progress "$j"
				sleep 0.01  # 快速推满进度条
			done
			break
		fi
		done
		wait "$get_hccn_log_bef_device_pid"
		show_progress 100
		echo ""

		total_time=300      # 预计总耗时（秒）
		interval=5          # 进度刷新间隔（秒）
		width=50

		get_hccn_log &             
		get_hccn_log_pid=$!
		get_device_log &           
		get_device_log_pid=$!


		green_echo "waiting for pids \nget_hccn_log_pid: $get_hccn_log_pid, get_device_log_pid: $get_device_log_pid ,get_npu_log_pid: $get_npu_log_pid"

		step=$((100 / (total_time/interval)))  # 每次递进百分比
		current=0

		for ((i=1; i<=100; i++)); do
			show_progress "$i"
			# 检查两个命令是否都还在
			if kill -0 "$get_hccn_log_pid" 2>/dev/null || kill -0 "$get_device_log_pid" 2>/dev/null || kill -0 "$get_npu_log_pid" 2>/dev/null; then
				sleep "$interval"
			else
				# 二者都结束，快速推满
				for ((j=i+1; j<=100; j++)); do
					show_progress "$j"
					sleep 0.01
				done
				break
			fi
		done

		# 保证进程都已完结
		wait "$get_hccn_log_pid"
		wait "$get_device_log_pid"
		wait "$get_npu_log_pid"

		show_progress 100
		echo ""
		# # 这个比较慢
		# get_npu_log
		# # 还原日志为error级别
		green_echo "============Change the log level to error=========="
		set_imp_log_level "error"
		
    fi


	if [[ "${mcuonly}" == "yes" || "${all}" == "yes" ]]; then
		green_echo "============get_mcu_log================"
		get_mcu_log_with_timeout &
		get_mcu_pid=$!
		for ((i=1; i<=100; i++)); do
			show_progress "$i"
			if kill -0 "$get_mcu_pid" 2>/dev/null; then
				sleep 10  # 
			else
				# 如果发现进程已退出，直接快速推满进度条
				for ((j=i+1;j<=100;j++)); do
					show_progress "$j"
					sleep 0.01  # 快速推满进度条
				done
			break
		fi
		done
    fi
	echo ""
	end_time=$(date +%s)
	execution_time=$((end_time - start_time))
	echo "脚本执行总时间为 $execution_time 秒"
}


parse_args "$@"
green_echo "================ Start! =============="
get_all 
green_echo "================ Collect success! =============="

echo "[INFO]Compressing log files, please wait......"

pack_tar &
pack_tar_pid=$!

for ((i=1; i<=100; i++)); do
    show_progress "$i"
    if kill -0 "$pack_tar_pid" 2>/dev/null; then
        sleep 1  # 压缩程序还在运行的进度条
    else
        # 如果发现进程已退出，直接快速推满进度条
        for ((j=i+1;j<=100;j++)); do
            show_progress "$j"
            sleep 0.01  # 快速推满进度条
        done
        break
    fi
done

wait "$pack_tar_pid"
show_progress 100

echo ""
echo "[INFO]Compressing success."
