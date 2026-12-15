# E-commerce Sales Analytics (SQL)

A portfolio project that models a small online shop in PostgreSQL and answers practical sales questions with SQL. The included sample records are fictional.

## Requirements

- PostgreSQL 16 or later
- `psql`, the PostgreSQL command-line client

## Run the project

Create a local database, then run the scripts from this folder:

```bash
createdb ecommerce_analytics
psql -d ecommerce_analytics -v ON_ERROR_STOP=1 -f sql/schema.sql
psql -d ecommerce_analytics -v ON_ERROR_STOP=1 -f sql/seed.sql
psql -d ecommerce_analytics -f sql/analysis.sql
```

The schema and sample data scripts can be rerun safely. The analysis script returns five result sets covering monthly revenue and growth, best-selling products, customer lifetime revenue, category revenue share, and sales-channel performance.

## Data model

```text
customers ──< orders ──< order_items >── products
```

`order_items` stores the unit price captured at purchase time, so later product price updates do not change historical revenue. Constraints enforce valid statuses, positive quantities, unique customer emails, and valid foreign-key relationships. Indexes support common date and customer lookups.

## SQL concepts demonstrated

- Relational table design, primary and foreign keys, `CHECK` and `UNIQUE` constraints
- Multi-table joins, common table expressions, filtered aggregates, and date grouping
- Window functions (`LAG`, `DENSE_RANK`, and windowed totals)
- Null handling, numeric rounding, indexes, and repeatable sample-data loading

## Project write-up (under 300 words)

I developed a PostgreSQL sales analytics project to explore order and product performance for a fictional online shop. I designed a relational schema with customers, products, orders, and order items. Primary keys, foreign keys, unique constraints, and check constraints help protect data quality. Order items retain the unit price at the time of purchase so that historical revenue remains accurate if a catalog price changes.

I populated the database with fictional sample data and wrote five reporting queries. They calculate monthly revenue and average order value, compare revenue with the previous month, rank products by units sold, summarize each customer's completed purchases, calculate revenue share by category, and compare sales channels. The queries use joins, common table expressions, filtered aggregates, date functions, and window functions such as `LAG`, `DENSE_RANK`, and windowed totals. Cancelled and pending orders are excluded from revenue reporting.

I organized the schema, seed data, and analysis queries as separate SQL scripts and documented how to run them with PostgreSQL's `psql` client. The sample records are fictional, and the seed script can be rerun without inserting duplicates.

## License

This project is available under the MIT License. See [LICENSE](LICENSE).

