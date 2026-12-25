# Load CSVs into PostgreSQL

Create database `olist_analytics`. In pgAdmin Query Tool, create/import the nine tables with the same base names as their CSV files (remove `_dataset` suffix if desired, but update SQL accordingly). Recommended column types:
- IDs and categorical values: TEXT
- timestamps: TIMESTAMP
- prices, freight and payment values: NUMERIC
- item counts, sequence numbers and review scores: INTEGER

For reliable imports, use pgAdmin Import/Export on each CSV and enable header. Then run SQL scripts in lexical order. The SQL pack expects table names: `orders`, `order_items`, `customers`, `products`, `category_translation`, `sellers`, `order_payments`, `order_reviews`.
