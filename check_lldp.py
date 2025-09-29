#判断整体排序是否符合要求，3 4 1 2 7 8 5 6 ， 3 4 1 2 7 8 5 6 ，避免出现接口虽然相同但是顺序错误的情况
#!/usr/bin/env python3
# -*- coding: utf-8 -*-

expected_order = [3, 4, 1, 2, 7, 8, 5, 6]  # 期望顺序
order_len = len(expected_order)

def check_file(filename):
    # 保留空行，不跳过
    with open(filename, "r", encoding="utf-8") as f:
        lines = [line.rstrip("\n") for line in f]

    errors = []
    for idx, line in enumerate(lines):
        if not line.strip():  # 空行
            errors.append((idx+1, line, "空行，无法解析编号"))
            continue

        # 提取编号最后的5位
        suffix = line[-5:]
        try:
            digit = int(suffix[1])  # 千位上的数字
        except ValueError:
            errors.append((idx+1, line, "无法解析编号"))
            continue

        expected_digit = expected_order[idx % order_len]
        if digit != expected_digit:
            errors.append((idx+1, line, f"期望 {expected_digit}, 实际 {digit}"))

    if errors:
        print(f"发现 {len(errors)} 处顺序错误：")
        for lineno, content, msg in errors[:100]:  # 只打印前100条
            print(f"第{lineno}行: {content} -> {msg}")
        if len(errors) > 100:
            print(f"... 省略 {len(errors)-100} 条错误")
    else:
        print("✅ 顺序完全正确")

if __name__ == "__main__":
    check_file("lldp.txt")

