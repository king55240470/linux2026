"""复算个人维护记录中的汇总数字，不连接主机。"""
from pathlib import Path
import csv


def load():
    with (Path(__file__).parent / "data/measurements.csv").open() as file:
        rows = csv.DictReader(file)
        return {(row["test"], int(row["setting"])): float(row["value"]) for row in rows}


def main():
    data = load()
    for task, first, last in [("pp512", 8, 40), ("tg128", 8, 40), ("tg128", 32, 40),
                              ("sysbench", 20, 40), ("randread", 1, 32), ("randwrite", 1, 32)]:
        ratio = data[task, last] / data[task, first]
        print(f"{task} {first} -> {last}: {(ratio - 1) * 100:+.1f}%")
    for threads in (1, 10, 20, 40):
        print(f"sysbench {threads}: {data['sysbench', threads]/data['sysbench', 1]:.2f}x")
    for depth in (1, 32):
        print(f"4 KiB random read QD{depth}: {data['randread', depth]/4:.1f} IOPS")


if __name__ == "__main__":
    main()
