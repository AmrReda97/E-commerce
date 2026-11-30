# E-commerce Database & SQL Reports

## 📌 Project Overview

This project is a relational database for a simple e-commerce system, built using **PostgreSQL**.

It manages customers, products, categories, and orders. It also includes SQL queries for generating useful business reports, searching products, and generating personalized product recommendations.

## 🛠️ Technologies Used

- PostgreSQL
- SQL
- pgAdmin (Database Management Tool)

## 🗄️ Database Structure

The database consists of the following main tables:

| Table | Description |
|---|---|
| `Customer` | Stores customer information. |
| `Product` | Stores product details. |
| `Category` | Stores product categories. |
| `Order` | Stores customer orders and their dates. |
| `Order_details` | Stores the products and quantities included in each order. |

### Relationships

- A customer can place multiple orders.
- A category can contain multiple products.
- An order can contain multiple products.
- A product can appear in multiple orders.
- `Order_details` connects orders and products.

## 📊 SQL Reports & Queries

The project includes SQL queries for generating business reports and retrieving useful product information.

### 1. Daily Sales Report

Generates a report for a specific date, including:

- Total revenue.
- Total number of orders.

### 2. Top-Selling Products

Retrieves products ranked by the number of units sold within a specified period.

The report includes:

- Product name.
- Product description.
- Category name.
- Total units sold.

### 3. Customer Spending Report

Retrieves customers whose total order amount exceeds a specified threshold within a given period.

The report includes:

- Customer full name.
- Total order amount.

### 4. Product Search

Searches for products using a keyword in their name or description.

The search includes:

- Product name.
- Product price.
- Product description.
- Category name.

Uses PostgreSQL's `ILIKE` operator to perform case-insensitive searches.

### 5. Personalized Product Recommendations

Recommends popular products that the selected customer has not purchased yet.

The query:

- Calculates product popularity globally across all customers.
- Ranks products based on their total quantity sold.
- Uses total revenue as a secondary sorting criterion when products have equal quantities sold.
- Filters recommendations by product category.
- Excludes products already purchased by the selected customer.
- Returns one result per product.

Uses Common Table Expressions (CTEs) to separate global sales aggregation from customer purchase history.

## 🔐 Database Transactions & Concurrency

Practiced transaction-based row locking to prevent conflicting updates when multiple transactions access the same product concurrently.

### Row-Level Locking with `FOR UPDATE`

PostgreSQL's `SELECT ... FOR UPDATE` locks the matching **row**, even when the query selects only one column. PostgreSQL does not provide native column-level locks.

Example:

```sql
BEGIN;

SELECT stock_quantity
FROM "Product"
WHERE id = 211
FOR UPDATE;

-- Perform the required checks and updates here.

COMMIT;
```

The row lock remains active until the transaction ends with `COMMIT` or `ROLLBACK`. This allows related operations to be performed safely within the same transaction.

## 📚 SQL Concepts Practiced

- SELECT statements
- Filtering using WHERE
- Sorting using ORDER BY
- INNER JOIN
- Aggregate functions (`SUM`, `COUNT`)
- GROUP BY and HAVING
- Common Table Expressions (CTEs) using `WITH`
- DISTINCT
- Subqueries, including `IN`, `EXISTS`, and correlated subqueries
- NOT IN
- Date and time filtering
- String searching using `LIKE` and `ILIKE`
- String concatenation
- SQL constraints
- Primary and foreign keys
- Customer-specific filtering
- Product recommendation queries
- Single-column and composite indexes
- Transactions using `BEGIN`, `COMMIT`, and `ROLLBACK`
- Row-level locking using `SELECT ... FOR UPDATE`

## 📖 Additional Database Concepts Studied

The following concepts were also covered as part of the database learning process:

- **Views:** Reusable query definitions that present data as virtual tables.
- **Materialized Views:** Persisted query results that can be refreshed when updated data is needed.
- **Stored Procedures and Functions:** Reusable database routines for executing logic inside PostgreSQL.
- **Triggers:** Database actions that execute automatically in response to events such as `INSERT`, `UPDATE`, or `DELETE`.
- **Physical Database Tuning:** Improving query and data-access performance through indexes and other database-level techniques.
- **Concurrency Control:** Managing simultaneous database operations using transactions and locks.

## 🚀 Getting Started

1. Install PostgreSQL.
2. Create a new database.
3. Execute the database creation script.
4. Insert any data you want in the tables.
5. Run the SQL report queries.

## 🎯 Project Goals

The main goal of this project is to practice relational database design and develop practical SQL skills by solving real-world e-commerce reporting requirements. The project also serves as a learning environment for advanced SQL concepts, indexing, transactions, and database concurrency.
