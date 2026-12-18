# BDBKala - Relational Database System

**Design and Implementation of a Multi-Branch E-Commerce Database (PostgreSQL)**

> Developed by *Sara Ghazavi*
> Sharif University of Technology – Winter 1404

---

## 📝 Description

This project was developed as part of the *Database Design* course at Sharif University of Technology. It implements the complete migration of an e-commerce platform from CSV-based storage to a fully structured relational database system.

The system models a multi-branch online retail platform supporting order management, warehouse operations, shipping, loyalty programs, wallet transactions, BNPL credit, supplier management, return processing, and flexible product specifications.

The project covers the full database lifecycle, including conceptual modeling, relational schema design, SQL implementation, data integrity enforcement, performance optimization, and analytical query development.

---

## Quick start

Requirements: PostgreSQL **16+** with `psql` and `createdb` available on PATH.
Use a new empty database owned by your development user. The demo path needs
no Python packages, CSV download or database dump.

```bash
git clone https://github.com/sarahghazavi/BDBKala-Winter-1404.git
cd BDBKala-Winter-1404
createdb bdbkala_demo
export DATABASE_URL=postgresql:///bdbkala_demo
psql "$DATABASE_URL" -X -f scripts/setup_demo.sql
psql "$DATABASE_URL" -X -f tests/smoke.sql
```

Set `DATABASE_URL` to your own local PostgreSQL connection if host, port or
role differ. The setup refuses an existing non-empty public schema. It loads
the original Phase 1 schema, Phase 2 constraints/triggers and analytical
functions, a small synthetic seed, and all five view definitions. A failed
setup may leave partial objects; retry in a new empty demo database.

The seed covers all 14 tables with two branches, two customers, three products
and two orders. All names, emails and transactions are fictional. The 12 SQL
regression checks cover relational integrity, state transitions, credit and
shipping rules, analytical results, view results and preservation of orders
when a branch is deleted. Tests roll back their changes.

GitHub Actions repeats setup and regression checks against PostgreSQL 16 and
18. It also checks all 14 documented generator CLI entry points and options:

```bash
python3 -m unittest discover -s tests -v
```

The controlled index benchmark runs with:

```bash
psql "$DATABASE_URL" -X -f scripts/benchmark.sql
```

See the [benchmark method and measured before/after table](docs/benchmark.md)
and the [corrected full-dataset generation commands](Phase2/README.md).
The original CSVs, reports, generated SQL and dump remain available as the
historical coursework dataset, separate from this small demo.

---

## 🏗 Phase 1 - Data Modeling & Schema Design

### ✔ Conceptual Design
- Complete **EER diagram (Chen notation)**
- Iterative refinement for new business requirements
- Modeling of:
  - Orders and order items
  - Customers
  - Branches and branch managers
  - Suppliers and supply relationships
  - Wallet system
  - BNPL credit system
  - Loyalty program
  - Return processing
  - Product specifications using JSON

### ✔ Logical Design
- Fully normalized relational schema
- Primary and foreign key constraints
- Associative entities for many-to-many relationships
- Multi-branch architecture support
- JSON fields for dynamic product attributes

### ✔ DDL Implementation
- PostgreSQL SQL scripts
- Schema creation and table definitions
- Referential integrity enforcement
- Structured migration-ready design

---

## 🗄 Phase 2 - Data, Constraints & Operations

### ✔ Data Import & Generation
- CSV-to-table migration
- Synthetic data generation where required
- Wallet transaction history reconstruction logic

### ✔ Integrity Constraints

Implemented using:
- CHECK constraints
- FOREIGN KEY constraints
- TRIGGERS
- Transaction-safe logic

Examples include:
- Discount validation
- Valid order status transitions
- Wallet credit limit enforcement
- Branch-manager consistency rules
- Shipping method restrictions
- Return state progression validation

---

## 🔍 Advanced SQL Queries

Many operational and analytical queries were implemented, including:

- Weighted profit margin per subcategory
- Product popularity ranking within time intervals
- High-value new customer detection
- Product association analysis
- Delayed shipment identification
- Tax aggregation per customer
- BNPL credit eligibility evaluation
- Supplier optimization per branch
- Customer lifetime value calculation
- JSON-based product attribute extraction

---

## ⚡ Performance Optimization

- Query execution plan analysis using `EXPLAIN`
- Index design based on workload observation
- Performance comparison before and after indexing
- Optimization of computationally heavy analytical queries

---

## 👁 Views & Materialized Views

Designed views for:

- Pending warehouse orders
- Daily sales and profit summary (Materialized View)
- Branch-level customer access control
- Loyalty statistics overview
- Return management monitoring

---

## 🛠 Technical Stack

- **DBMS:** PostgreSQL  
- **Language:** SQL (DDL, DML, Triggers, Views, Indexes)  
- **Advanced Features Used:**
  - Triggers
  - Functions & Procedures
  - JSON data types
  - Indexing strategies
  - Materialized Views
  - Execution plan analysis

---

## 📚 Learning Outcomes

- Advanced relational database design
- Constraint enforcement at database level
- Business rule implementation using triggers
- Performance-aware SQL development
- Modeling complex real-world transactional systems

---

## 👩‍💻 Author

**Sara Ghazavi**

Sharif University of Technology

Course: Database Design – Winter 1404
