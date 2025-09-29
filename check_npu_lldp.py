# 判断接口0和接口8是否匹配，1-9，2-10以此类推
import pandas as pd

# 读取 CSV
df = pd.read_csv("4000npu-info.csv")

# 结果存储
problems = []

# 遍历每个服务器序列号
for sn, group in df.groupby("序列号"):
    group = group.sort_values("Slot")  # 按 Slot 排序
    # 构造 slot → lldp 映射
    lldp_map = dict(zip(group["Slot"], group["LLDP"]))

    for i in range(8):  # 0–7
        lldp1 = lldp_map.get(i)
        lldp2 = lldp_map.get(i + 8)
        if lldp1 != lldp2:
            problems.append((sn, i, lldp1, i + 8, lldp2))

# 打印结果
if problems:
    print("发现不匹配的 LLDP：")
    for sn, s1, l1, s2, l2 in problems:
        print(f"序列号 {sn}：Slot {s1}({l1}) ≠ Slot {s2}({l2})")
else:
    print("所有 LLDP 信息匹配 ✅")

