# Olist E-commerce Business Analysis Using SQL & PostgreSQL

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

The project uses the Olist Brazilian E-Commerce Public Dataset, which contains information about orders, customers, products, sellers, payments, reviews, and geographical locations.

The database consists of nine tables:

| Table | Description |
|---|---|
| customers | Customer information and location details |
| orders | Order status and purchase/delivery timestamps |
| order_items | Products included in each order |
| order_payment | Payment information for orders |
| order_reviews | Customer reviews and ratings |
| products | Product details and categories |
| sellers | Seller information and location details |
| category_translation | Product category names and English translations |
| geoloation | Geographical coordinates associated with ZIP prefixes |

The original datasets were cleaned and prepared before being loaded into PostgreSQL.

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

![Olist Entity Relationship Diagram](documentation/olist_erd.png)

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
├── datasets
|    └── olist_customers_dataset.csv
|    └── olist_geolocation_dataset.csv   
|    └── olist_order_items_dataset.csv
|    └── olist_order_payment_dataset.csv
|    └── olist_order_reviews_dataset.csv
|    └── olist_orders_dataset.csv
|    └── olist_products_dataset.csv
|    └── olist_sellers_dataset.csv
|    └── product_category_name_translation.csv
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
