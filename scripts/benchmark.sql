\set ON_ERROR_STOP on
-- Controlled, synthetic lookup workload using the project's Order column types.
-- All objects are temporary and disappear when this psql session ends.
CREATE TEMP TABLE benchmark_orders (LIKE public."Order" INCLUDING DEFAULTS);
INSERT INTO benchmark_orders(orderid,customerid,shipmentid,branchid,date)
SELECT n,(n % 1000)+1,1,1,timestamp '2026-01-01' + n * interval '1 minute'
FROM generate_series(1,100000) AS n;
ANALYZE benchmark_orders;
CREATE TEMP TABLE benchmark_results(phase text, run int, plan jsonb);
DO $$ DECLARE p json; BEGIN
  -- First pass warms each plan and is excluded from the measured mean.
  FOR i IN 0..5 LOOP
    EXECUTE 'EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) SELECT sum(orderid) FROM benchmark_orders WHERE customerid=42' INTO p;
    IF i>0 THEN INSERT INTO benchmark_results VALUES ('before index',i,p::jsonb); END IF;
  END LOOP;
END $$;
CREATE INDEX ON benchmark_orders(customerid);
ANALYZE benchmark_orders;
DO $$ DECLARE p json; BEGIN
  FOR i IN 0..5 LOOP
    EXECUTE 'EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON) SELECT sum(orderid) FROM benchmark_orders WHERE customerid=42' INTO p;
    IF i>0 THEN INSERT INTO benchmark_results VALUES ('after index',i,p::jsonb); END IF;
  END LOOP;
END $$;
SELECT phase, count(*) AS measured_runs,
       round(avg((plan->0->>'Execution Time')::numeric),3) AS mean_execution_ms,
       plan->0->'Plan'->'Plans'->0->>'Node Type' AS scan
FROM benchmark_results
GROUP BY phase,scan ORDER BY phase DESC;
