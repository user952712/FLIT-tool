import os
import re
import csv

# ===== 配置路径 =====
BASE_DIR = os.getcwd()
TEST_DIR = os.path.join(BASE_DIR, "test_dir_8", "realworld_Ablation_AV")
OUTPUT_CSV = os.path.join(BASE_DIR, "summary_NoPGF.csv")

PROGRAMS = [
    "blink1", "blink2", "blink3",
    "brake1", "brake2", "brake3",
    "i2c_pca_isa_1", "i2c_pca_isa_2", "i2c_pca_isa_3",
    "i8xx_tco_1", "i8xx_tco_2", "i8xx_tco_3",
    "logger1", "logger2", "logger3",
    "wdt_pci_1", "wdt_pci_2", "wdt_pci_3"
]

# ===== 正则 =====
PATTERNS = {
    "av_num": re.compile(r"find av num:\s*(\d+)"),
    "input_sum": re.compile(r"input_sum:\s*(\d+)"),
    "schedule_sum": re.compile(r"schedule_sum:\s*(\d+)"),
    "execute_sum": re.compile(r"execute_sum:\s*(\d+)"),
    "max_rss": re.compile(r"Maximum resident set size.*?:\s*(\d+)")
}


def extract_from_file(path):
    """
    从 out.res 中提取指标
    """
    result = {
        "av_num": 0,
        "input_sum": 0,
        "schedule_sum": 0,
        "execute_sum": 0,
        "max_rss": 0
    }

    try:
        with open(path, "r", errors="ignore") as f:
            content = f.read()

        for key, pattern in PATTERNS.items():
            match = pattern.search(content)
            if match:
                result[key] = int(match.group(1))

    except FileNotFoundError:
        print(f"[WARN] 未找到 {path}")

    return result


def main():
    rows = []

    for prog in PROGRAMS:
        out_file = os.path.join(TEST_DIR, prog, "out.res")

        metrics = extract_from_file(out_file)

        row = {
            "program": prog,
            "av_num": metrics["av_num"],
            "input_sum": metrics["input_sum"],
            "schedule_sum": metrics["schedule_sum"],
            "execute_sum": metrics["execute_sum"],
            "max_rss_kb": metrics["max_rss"]
        }

        rows.append(row)

    # 写 CSV
    with open(OUTPUT_CSV, "w", newline="") as f:
        writer = csv.DictWriter(
            f,
            fieldnames=[
                "program",
                "av_num",
                "input_sum",
                "schedule_sum",
                "execute_sum",
                "max_rss_kb"
            ]
        )
        writer.writeheader()
        writer.writerows(rows)

    print("✅ 结果提取完成")
    print(f"📄 输出文件: {OUTPUT_CSV}")


if __name__ == "__main__":
    main()
