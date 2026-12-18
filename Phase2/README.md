# Phase 2: PostgreSQL data, constraints, queries and views

Run commands below from the **repository root**. For a small working database,
start with the [demo quick start](../README.md#quick-start) instead of loading
the full assignment data.

## Actual folder layout

- `Phase2/dataset/`: the original CSV inputs.
- `Phase2/1_script_generator/`: Python generators (standard library only).
- `Phase2/1_insert_sql/`: previously generated SQL files.
- `Phase2/2_constraints/operate.sql`: data normalization, constraints and triggers.
- `Phase2/3_queries/queries.sql`: analytical functions and indexes.
- `Phase2/4_views/views/`: view and materialized-view definitions.
- `Phase2/dbkala.sql`: the historical database dump, separate from the demo path.

## Regenerate SQL from the full CSV inputs (optional)

Requirements: Python 3.10+ and the five CSV files already listed under
`Phase2/dataset/`. The generators need no pandas installation. Use explicit
input/output arguments; running them without arguments only prints usage.
The commands below write into ignored `generated/sql/`, preserving the
historical checked-in SQL files.

```bash
mkdir -p generated/sql
python3 Phase2/1_script_generator/generate_manager.py --bps Phase2/dataset/branch_product_suppliers.csv --out generated/sql/insert_manager.sql
python3 Phase2/1_script_generator/generate_branch.py --bps Phase2/dataset/branch_product_suppliers.csv --out generated/sql/insert_branch.sql
python3 Phase2/1_script_generator/generate_supplier.py --bps Phase2/dataset/branch_product_suppliers.csv --out generated/sql/insert_supplier.sql
python3 Phase2/1_script_generator/generate_product.py --full Phase2/dataset/BDBKala_full.csv --props Phase2/dataset/products_properties.csv --out generated/sql/insert_product.sql
python3 Phase2/1_script_generator/generate_customer.py --full Phase2/dataset/BDBKala_full.csv --wallet Phase2/dataset/wallet_balances.csv --out generated/sql/insert_customer.sql
python3 Phase2/1_script_generator/generate_shipment_insert.py --full Phase2/dataset/BDBKala_full.csv --out generated/sql/insert_shipment.sql
python3 Phase2/1_script_generator/generate_order_insert.py --full Phase2/dataset/BDBKala_full.csv --bps Phase2/dataset/branch_product_suppliers.csv --out generated/sql/insert_order.sql
python3 Phase2/1_script_generator/generate_orderitem_insert.py --full Phase2/dataset/BDBKala_full.csv --out generated/sql/insert_orderitem.sql
python3 Phase2/1_script_generator/generate_supplies_insert.py --bps Phase2/dataset/branch_product_suppliers.csv --out generated/sql/insert_supplies.sql
python3 Phase2/1_script_generator/generate_stocks_insert.py --bps Phase2/dataset/branch_product_suppliers.csv --full Phase2/dataset/BDBKala_full.csv --out generated/sql/insert_stocks.sql
python3 Phase2/1_script_generator/generate_wallettransaction_insert.py --full Phase2/dataset/BDBKala_full.csv --wallet Phase2/dataset/wallet_balances.csv --out generated/sql/insert_wallettransaction.sql
python3 Phase2/1_script_generator/generate_repayment_insert.py --full Phase2/dataset/BDBKala_full.csv --out generated/sql/insert_repayment.sql
python3 Phase2/1_script_generator/generate_returnrequest_insert.py --full Phase2/dataset/BDBKala_full.csv --out generated/sql/insert_returnrequest.sql
python3 Phase2/1_script_generator/generate_feedback_insert.py --full Phase2/dataset/BDBKala_full.csv --reviews Phase2/dataset/reviews.csv --props Phase2/dataset/products_properties.csv --out generated/sql/insert_feedback.sql
```

Inspect regenerated SQL before importing it into a separate empty database.
The full assignment import follows the dependency order shown above after
loading `Phase1/phase1.sql`. Then apply `2_constraints/operate.sql`,
`3_queries/queries.sql`, and the five view files. Within psql, use
`ON_ERROR_STOP=1` so SQL errors stop the import. Do not mix the full import
with the small demo seed in the same database.
