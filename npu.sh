#!/bin/bash
# 收集所有NPU信息到CSV

OUTPUT="/tmp/npu_info.csv"

# 写表头
echo "序列号,型号,NPU序列号,Slot,PCIe,LLDP" > $OUTPUT

# 获取整机序列号
HOST_SN=$(dmidecode -s system-serial-number)

# 遍历0-15 NPU
for i in {0..15}; do
    INFO=$(npu-smi info -t board -i $i)

    MODEL=$(echo "$INFO" | grep "Product Name" | awk -F':' '{print $2}' | xargs)
    NPU_SN=$(echo "$INFO" | grep "Serial Number" | awk -F':' '{print $2}' | xargs)
    SLOT=$(echo "$INFO" | grep "Slot ID" | awk -F':' '{print $2}' | xargs)
    # 修正：完整的 PCIe Bus Info
    PCIE=$(echo "$INFO" | grep "PCIe Bus Info" | awk -F':' '{print $2 ":" $3 ":" $4}' | xargs)

    # LLDP
    LLDP=$(hccn_tool -i $i -lldp -g 2>/dev/null | grep "System Name TLV" -A 1 | tail -n1 | xargs)

    echo "$HOST_SN,$MODEL,$NPU_SN,$SLOT,$PCIE,$LLDP" >> $OUTPUT
done

