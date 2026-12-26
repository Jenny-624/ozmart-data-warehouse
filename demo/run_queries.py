"""Execute the original T-SQL ranking queries on a synthetic SQLite fixture."""
from pathlib import Path
import sqlite3
ROOT = Path(__file__).resolve().parents[1]

def run():
    sql = "\n".join(line for line in (ROOT / "source/ozmart_queries.sql").read_text().splitlines() if not line.startswith("--"))
    with sqlite3.connect(":memory:") as conn:
        conn.execute("ATTACH DATABASE ':memory:' AS dbo")
        conn.executescript((ROOT / "demo/fixture.sql").read_text())
        return [conn.execute(q).fetchall() for q in sql.split(";") if q.strip()]

if __name__ == "__main__":
    print("SYNTHETIC EXAMPLE — not original project outputs")
    for title, rows in zip(("Customer segmentation", "Product performance", "Supplier performance"), run()):
        print("\n" + title)
        for row in rows:
            print(*row, sep=" | ")
