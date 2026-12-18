# Reproducible index benchmark

From the repository root, against a database created by the quick start:

```bash
psql "$DATABASE_URL" -X -f scripts/benchmark.sql
```

The script creates a **temporary** 100,000-row table using the column types and
defaults of the project's `Order` table, without copying its triggers or
foreign keys. Customer IDs are distributed evenly across 1,000 values. The
query is `SELECT sum(orderid) ... WHERE customerid=42`, a selective lookup
pattern. It measures the query before and after a B-tree index on `customerid`.

Each phase performs one unmeasured warm-up followed by five measured runs
using `EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON)`. The table and index disappear
when the psql session closes; the demo and historical dataset are unchanged.
The planner chooses the scan naturally, without forcing index scans.

## Recorded example

Measured on 2026-12-18 with PostgreSQL 18.1 on a local macOS development
machine using the temporary demonstration database:

| Phase | Rows | Measured runs | Mean execution time | Scan selected |
|---|---:|---:|---:|---|
| Before index | 100,000 | 5 | 2.791 ms | Seq Scan |
| After index | 100,000 | 5 | 0.019 ms | Bitmap Heap Scan |

Times exclude planning and index creation. This is a controlled synthetic
lookup experiment; it does not measure all analytical queries or reproduce
the original full CSV workload. Actual times depend on hardware, PostgreSQL
version, cache state and data distribution. CI checks that the benchmark
executes, without asserting a machine-dependent speedup.
