# Retail Sales Analysis using SQL

A beginner-friendly SQL project that cleans a retail sales dataset and answers 10 common business questions using PostgreSQL.

## Project Overview

- **Project name:** SQL Retail Sales Analysis
- **Database:** `sql_project_p1`
- **Table:** `retail_sales`
- **SQL dialect:** PostgreSQL (uses `TO_CHAR`, `EXTRACT`, window functions)
- **Script:** `SQL_PROJECT_01_RETAIL_SALES.sql`

## Objectives

1. **Set up** a retail sales database and table.
2. **Clean** the data by finding and handling NULL values.
3. **Explore** the data: total sales, customers and categories.
4. **Analyze** the data with SQL to answer business questions.

## Dataset Schema

```sql
CREATE TABLE retail_sales (
    transactions_id INT PRIMARY KEY,
    sale_date       DATE,
    sale_time       TIME,
    customer_id     INT,
    gender          VARCHAR(15),
    age             INT,
    category        VARCHAR(15),
    quantiy         INT,        -- column name as spelled in the script
    price_per_unit  FLOAT,
    cogs            FLOAT,
    total_sale      FLOAT
);
```

| Column | Description |
|---|---|
| `transactions_id` | Unique ID of each transaction (primary key) |
| `sale_date` | Date of the sale |
| `sale_time` | Time of the sale |
| `customer_id` | Customer identifier |
| `gender` | Customer gender |
| `age` | Customer age |
| `category` | Product category (Electronics, Clothing, Beauty) |
| `quantiy` | Number of units sold |
| `price_per_unit` | Price of one unit |
| `cogs` | Cost of goods sold |
| `total_sale` | Total sale amount |

## Project Workflow

### 1. Database and table setup
Create the `sql_project_p1` database and the `retail_sales` table.

### 2. Data cleaning
- Checked for NULL values across all columns.
- Found NULLs in `age`, `quantiy`, `price_per_unit`, `cogs` and `total_sale`.
- Filled missing `age` values with the average age used for each gender: **40 for Male, 32 for Female**.
- Deleted rows that still had NULLs in key columns (`quantiy`, `cogs`, `total_sale`, and others).

### 3. Data exploration
- Total number of sales (records).
- Number of unique customers.
- Number of distinct categories: **3** (Electronics, Clothing, Beauty).

### 4. Business questions answered

| # | Question |
|---|---|
| Q1 | Retrieve all sales made on `2022-11-05` |
| Q2 | Find all Clothing transactions with quantity of 4 or more in November 2022 |
| Q3 | Calculate total sales and total orders for each category |
| Q4 | Find the average age of customers who bought from the Beauty category |
| Q5 | Find all transactions where `total_sale` is greater than 1000 |
| Q6 | Count transactions by gender in each category |
| Q7 | Calculate the average sale for each month and find the best-selling month in each year |
| Q8 | Find the top 5 customers by total sales |
| Q9 | Count unique customers in each category |
| Q10 | Group orders into shifts (Morning, Afternoon, Evening) and count orders per shift |

## SQL Concepts Used

- `CREATE DATABASE` / `CREATE TABLE`
- `UPDATE` with `CASE`
- `DELETE` with `WHERE`
- `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `LIMIT`
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `ROUND`
- `COUNT(DISTINCT ...)`
- Date and time functions: `EXTRACT`, `TO_CHAR`
- Window function: `RANK() OVER (PARTITION BY ...)`
- Subqueries and CTEs (`WITH`)
- `CASE WHEN` for creating shifts

## Shift Definition (Q10)

| Shift | Time of day |
|---|---|
| Morning | Before 12:00 |
| Afternoon | 12:00 to 17:59 |
| Evening | 18:00 onwards |

## How to Run

1. Install [PostgreSQL](https://www.postgresql.org/download/) and a client such as pgAdmin or DBeaver.
2. Clone this repository:
   ```bash
   git clone https://github.com/<OmGhate26>/<RETAIL_SALES_ANALAYSIS_SQL_P1>.git
   ```
3. Create the database and table by running the setup section of `SQL_PROJECT_01_RETAIL_SALES.sql`.
4. Import your retail sales CSV into the `retail_sales` table.
5. Run the cleaning, exploration and analysis queries in order.

## Repository Structure

```
.
├── SQL_PROJECT_01_RETAIL_SALES.sql   # Full SQL script
└── README.md                         # Project documentation
```

## Key Takeaways

- Cleaning NULL values first keeps the later aggregations accurate.
- Window functions such as `RANK()` make it easy to find the top month in each year.
- `CASE` statements are useful for grouping time-based data into shifts.

## Author

**Your Name**
- GitHub: [@yOmGhate26](https://github.com/OmGhate26)
- LinkedIn: [your-profile](https://www.linkedin.com/in/om-ghate2003)

---

If you found this project useful, please give it a star.
