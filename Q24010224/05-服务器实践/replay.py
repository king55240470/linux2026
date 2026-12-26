"""用合成数据演示采样缺口。无网络、无设备配置、无磁盘数据库。"""
import sqlite3
from contextlib import closing


def record(db, timestamp, watts):
    if watts is None:  # 读取失败，不能把它当成测到了 0 W。
        return
    previous = db.execute(
        "SELECT ts, segment FROM power ORDER BY ts DESC LIMIT 1"
    ).fetchone()
    if previous and timestamp <= previous[0]:
        return
    segment = timestamp if not previous or timestamp - previous[0] > 15 else previous[1]
    db.execute("INSERT INTO power VALUES (?, ?, ?)", (timestamp, watts, segment))


def main():
    # 相对时间用秒表示，故意让断点两侧落在同一分钟。
    samples = [(0, 50), (5, 90), (20, 70), (25, None), (40, 0), (45, 60),
               (45, 999), (42, 999)]
    with closing(sqlite3.connect(":memory:")) as db:
        db.execute("CREATE TABLE power(ts INTEGER PRIMARY KEY, watts REAL, segment INTEGER)")
        for ts, value in samples:
            record(db, ts, value)
        groups = db.execute("""
            SELECT MIN(ts), MAX(ts), COUNT(*), MIN(watts), MAX(watts), AVG(watts)
            FROM power GROUP BY ts / 60, segment ORDER BY MIN(ts)
        """).fetchall()
        if groups != [(0, 20, 3, 50, 90, 70), (40, 45, 2, 0, 60, 30)]:
            raise RuntimeError(groups)
        print("synthetic data | start, end, count, low, high, mean")
        for row in groups:
            print(row)
        print("PASS: 15 s retained, 20 s split, 0 W retained, missing and stale samples skipped")


if __name__ == "__main__":
    main()
