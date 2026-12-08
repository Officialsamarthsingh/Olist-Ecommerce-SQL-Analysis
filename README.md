# Olist E-commerce Business Analysis Using SQL

## Project Overview

This project focuses on analyzing the Olist Brazilian E-Commerce Public Dataset using PostgreSQL. The objective is to explore e-commerce transactional data and answer business-oriented questions related to sales performance, customer purchasing behaviour, product categories, seller performance, payment patterns, and delivery operations.

The project involves data cleaning and preparation using Python, relational database design in PostgreSQL, and SQL-based business analysis.

## Business Objectives

The analysis aims to investigate the following areas:

- **Sales Performance:** Analyze product sales value and monthly sales trends.
- **Customer Behaviour:** Understand customer purchasing patterns, repeat purchases, and retention.
- **Product Performance:** Identify high-performing products and categories.
- **Seller Performance:** Evaluate sellers based on their total product sales.
- **Payment Analysis:** Examine payment methods and customer payment behaviour.
- **Delivery Performance:** Analyze delivery timelines and late deliveries.

## Dataset Information

### Dataset Source

This project uses the **Brazilian E-Commerce Public Dataset by Olist**, publicly available on Kaggle.

The dataset contains approximately 100,000 orders placed between 2016 and 2018 through multiple Brazilian marketplaces. It provides transactional and operational information related to customers, orders, products, sellers, payments, reviews, and geographical locations.

### Dataset Files

The original dataset consists of nine CSV files:

| Dataset File | Description |
|---|---|
| `olist_customers_dataset.csv` | Customer identifiers and location information |
| `olist_orders_dataset.csv` | Order status and purchase, delivery, and estimated delivery timestamps |
| `olist_order_items_dataset.csv` | Products purchased, seller IDs, prices, and freight values |
| `olist_order_payments_dataset.csv` | Payment methods, payment values, and installments |
| `olist_order_reviews_dataset.csv` | Customer review scores and comments |
| `olist_products_dataset.csv` | Product details, categories, dimensions, and weight |
| `olist_sellers_dataset.csv` | Seller identifiers and location information |
| `olist_geolocation_dataset.csv` | Brazilian ZIP code prefixes and geographical coordinates |
| `product_category_name_translation.csv` | Portuguese-to-English product category translations |

### Data Preparation

The original CSV files were processed using Python and Pandas before being imported into PostgreSQL.

The preparation process included:
- Inspecting missing values and duplicate records.
- Removing exact duplicate records.
- Preserving missing values where appropriate.
- Preparing the cleaned datasets for relational database analysis.

### Dataset Availability

The original dataset is not included in this repository. It can be downloaded from the original Kaggle source.

**Dataset:** Brazilian E-Commerce Public Dataset by Olist  
**Provider:** Olist  
**Platform:** Kaggle  
**License:** CC BY-NC-SA 4.0

Please refer to the original dataset page for the complete license and attribution requirements.
## Tools & Technologies

- **Python:** Data cleaning and preparation.
- **Pandas:** Data manipulation and duplicate handling.
- **PostgreSQL:** Relational database management and SQL analysis.
- **pgAdmin:** Database management and ERD generation.
- **SQL:** Business analysis and data exploration.
- **GitHub:** Project documentation and version control.

## Data Cleaning & Preparation

Data preparation was performed using Python and Pandas before importing the datasets into PostgreSQL.

Key preparation activities included:

- Inspecting dataset structure, data types, and missing values.
- Identifying and handling duplicate records.
- Preserving missing values where deletion or arbitrary imputation was not appropriate.
- Removing exact duplicate records from the geographical dataset.
- Preparing cleaned datasets for PostgreSQL import.

## Database Design

The cleaned datasets were imported into PostgreSQL, followed by primary key and foreign key validation.

### Database Constraints

| Constraint Type | Number Created |
|---|---:|
| Primary Keys | 8 |
| Foreign Keys | 7 |
| Total Constraints | 15 |

Composite primary keys were used where individual columns did not uniquely identify records, including:

- `order_items`: `(order_id, order_item_id)`
- `order_payment`: `(order_id, payment_sequential)`
- `order_reviews`: `(review_id, order_id)`

The geographical table was kept separate because its ZIP prefix values were not unique enough to establish a reliable primary or foreign key relationship.

### Entity Relationship Diagram

The following ERD represents the PostgreSQL database structure and relationships between the tables.

![Olist Entity Relationship Diagram](documentations/olist_erd.png)

## SQL Analysis — 35 Business Questions

A total of 35 SQL questions were developed and solved using PostgreSQL.

The questions are organized into six sections:

| Section | Topics | Questions |
|---|---|---:|
| 1 | Basic SQL & Data Exploration | 10 |
| 2 | Aggregations & Business Metrics | 5 |
| 3 | Joins & Relational Analysis | 6 |
| 4 | Subqueries & Common Table Expressions (CTEs) | 5 |
| 5 | Window Functions | 5 |
| 6 | Advanced Business Analysis | 4 |

The analysis covers SQL concepts including:

- Filtering, sorting, and grouping.
- Aggregate functions.
- INNER JOIN and LEFT JOIN.
- Subqueries and CTEs.
- Window functions such as `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, and `LAG()`.
- Customer retention analysis.
- Seller performance classification.
- Delivery performance measurement.
- Payment behaviour analysis.

All SQL queries are available in:

`sql/olist_business_analysis_queries.sql`

## Project Structure

```text
Olist-Ecommerce-SQL-Analysis/
│
├── README.md
│
├── sql_queries/
|    └── 01-Insepecting-the-Database.sql
|    └── 02-Doing validation on tables.sql
|    └── 03- Correcting-problem-in-relationships.sql
|    └── 03-Rechecking-problems-in-order_reviews-table.sql
│    └── 04-Applying-Constraints.sql
|    └── 05-olist_business_analysis_queries.sql
│
|
├── documentations/
│   └── olist_erd.png
|   └── table_details.file
│
└── notebook/
    └── E-Commerce-Data-Cleaning.ipynb
```

## Key Learnings

Through this project, I practised:

- Cleaning and preparing real-world datasets using Python.
- Designing relational databases and defining primary and foreign key constraints.
- Writing SQL queries across multiple related tables.
- Applying aggregations, joins, subqueries, and CTEs.
- Using window functions for ranking and time-based analysis.
- Translating business questions into SQL queries.

## Project Scope

This project focuses on database preparation, SQL querying, and business analysis. It does not include a deployed application or an interactive dashboard.

## Author

**Samarth Singh**

- [GitHub](https://github.com/Officialsamarthsingh)
- [LinkedIn](https://www.linkedin.com/in/samarth-singh-062371215/)
- [Portfolio](https://samarthsinghportfolio.netlify.app/)
