\set ON_ERROR_STOP on
SET search_path TO public;
DO $$ BEGIN
  IF EXISTS (SELECT 1 FROM pg_class c JOIN pg_namespace n ON n.oid=c.relnamespace
             WHERE n.nspname='public')
     OR EXISTS (SELECT 1 FROM pg_proc p JOIN pg_namespace n ON n.oid=p.pronamespace WHERE n.nspname='public')
     OR EXISTS (SELECT 1 FROM pg_type t JOIN pg_namespace n ON n.oid=t.typnamespace WHERE n.nspname='public') THEN
    RAISE EXCEPTION 'Use a new empty database for the demo; existing objects will not be overwritten';
  END IF;
END $$;
\ir ../Phase1/phase1.sql
\ir ../Phase2/2_constraints/operate.sql
\ir ../demo/seed.sql
\ir ../Phase2/3_queries/queries.sql
\ir ../Phase2/4_views/views/1_unshipped_product_order_counts.sql
\ir ../Phase2/4_views/views/2_daily_sales_profit.sql
\ir ../Phase2/4_views/views/3_branch_customers.sql
\ir ../Phase2/4_views/views/4_customer_loyalty_marketing.sql
\ir ../Phase2/4_views/views/5_pending_return_requests.sql
