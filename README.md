# TXON_02 – SQL Data Extraction & Aggregation Queries

**TXON Data Analyst Internship | Week 2, Task 02**

This project uses SQL to explore a sample e-commerce database. It filters and sorts records, combines tables with joins, and summarizes sales metrics to answer everyday business questions about customers, products and revenue.

**Tech stack:** MySQL 8, MySQL Workbench, GitHub

---

## Repository Structure

```
TXON_02/
├── README.md
├── 01_schema_and_data.sql      # Database dump: table structures + all data
├── 02_analysis_queries.sql     # Analysis queries shown below
├── data/
│   ├── customers.csv
│   ├── order_items.csv
│   └── products.csv
└── screenshots/
    ├── q1_customers_preview.jpeg
    ├── q2_lagos_customers.jpeg
    ├── q3_products_over_50.jpeg
    ├── q4_cheapest_products.jpeg
    ├── q5_electronics_sports_price_range.jpeg
    ├── q6_total_revenue.jpeg
    └── q7_revenue_by_category.jpeg
```

---

## Dataset

The `ecommerce_db` database has four related tables:

| Table | Rows | Description |
|---|---|---|
| `customers` | 40 | Customer name, email, city, country and signup date |
| `products` | 20 | Product name, category and list price |
| `orders` | 160 | Order date, customer and status (Delivered, Shipped, Pending, Cancelled) |
| `order_items` | 385 | Products, quantities and unit prices within each order |

**Relationships:** `customers` → `orders` (one customer, many orders) → `order_items` (one order, many items) ← `products`.

Customers are located in Nigeria, Ghana, Kenya, the United Kingdom and the United States. Orders cover January–December 2024.

---

## How to Run

1. Open MySQL Workbench and connect to your local server.
2. Run `01_schema_and_data.sql` to create `ecommerce_db` and load all the data.
3. Open `02_analysis_queries.sql` and run each query one at a time (place the cursor inside a query and press **Ctrl + Enter**).

---

## Queries & Results

### Q1. Preview the customers table
**Concepts:** `SELECT`, `LIMIT`

```sql
SELECT *
FROM customers
LIMIT 10;
```

Returns the first 10 customers, which is a quick way to check that the data loaded correctly and see the column layout.

![Q1 result](Screenshots/q1_customers_preview.jpeg.jpeg)

---

### Q2. Which customers are based in Lagos?
**Concepts:** `WHERE`

```sql
SELECT customer_id, first_name, last_name, city
FROM customers
WHERE city = 'Lagos';
```

**Result:** 12 of the 40 customers (30%) are in Lagos, which makes it the largest single customer city.

![Q2 result](Screenshots/q2_lagos_customers.jpeg.jpeg)

---

### Q3. Which products cost more than 50, from most to least expensive?
**Concepts:** `WHERE`, `ORDER BY ... DESC`

```sql
SELECT product_name, category, price
FROM products
WHERE price > 50
ORDER BY price DESC;
```

**Result:** 8 products are priced above 50. The Laptop 14-inch (649.00) costs about five times as much as the next item, the Smart Watch (129.00).

![Q3 result](Screenshots/q3_products_over_50.jpeg.jpeg)

---

### Q4. What are the 5 cheapest products?
**Concepts:** `ORDER BY ... ASC`, `LIMIT`

```sql
SELECT product_name, price
FROM products
ORDER BY price ASC
LIMIT 5;
```

**Result:** The Gel Pen Box (4.99) is the cheapest item, followed by the Coffee Mug, Notebook Pack, Smartphone Case and Cotton T-Shirt, all priced at 12.00 or less.

![Q4 result](Screenshots/q4_cheapest_products.jpeg.jpeg)

---

### Q5. Which Electronics and Sports products are priced between 15 and 80?
**Concepts:** `WHERE ... IN`, `BETWEEN`, multi-column `ORDER BY`

```sql
SELECT product_name, category, price
FROM products
WHERE category IN ('Electronics', 'Sports')
  AND price BETWEEN 15 AND 80
ORDER BY category, price;
```

**Result:** 6 products fall in this mid-price range, 3 from each category, from the Wireless Mouse (15.99) to the Dumbbell Set (79.00).

![Q5 result](Screenshots/q5_electronics_sports_price_range.jpeg.jpeg)

---

### Q6. What is the total revenue from non-cancelled orders?
**Concepts:** `SUM`, `ROUND`, `INNER JOIN`

```sql
SELECT ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
FROM order_items AS oi
INNER JOIN orders AS o ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled';
```

Revenue is calculated as `quantity × unit_price` for each order line. Cancelled orders are excluded because they don't represent real sales.

**Result:** Total revenue is **72,656.95**.

![Q6 result](Screenshots/q6_total_revenue.jpeg.jpeg)

---

### Q7. How does each product category perform?
**Concepts:** `INNER JOIN` (three tables), `SUM`, `AVG`, `GROUP BY`

```sql
SELECT
  p.category,
  SUM(oi.quantity)                           AS items_sold,
  ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue,
  ROUND(AVG(oi.unit_price), 2)               AS avg_unit_price
FROM order_items AS oi
INNER JOIN products AS p ON oi.product_id = p.product_id
INNER JOIN orders   AS o ON oi.order_id   = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY p.category
ORDER BY revenue DESC;
```

| Category | Items sold | Revenue | Avg unit price |
|---|---|---|---|
| Electronics | 261 | 50,666.12 | 198.73 |
| Fashion | 198 | 10,195.11 | 51.00 |
| Sports | 155 | 6,098.50 | 38.95 |
| Home & Kitchen | 164 | 5,309.12 | 33.06 |
| Stationery | 66 | 388.10 | 6.12 |

![Q7 result](Screenshots/q7_revenue_by_category.jpeg.jpeg)

---

## Key Findings

- **Electronics drives the business.** It brings in 50,666.12, about **70% of total revenue**, even though it accounts for only about 31% of the items sold. Its high average unit price (198.73) comes mostly from the Laptop 14-inch.
- **Volume and value don't always match.** Home & Kitchen sold more items than Sports (164 vs 155) but earned less revenue, because its products are cheaper.
- **Stationery contributes very little.** It earns under 400 in total, about 0.5% of revenue. It may work better as an add-on or bundle item than as a standalone category.
- **The product range is top-heavy on price.** One product (the 649.00 laptop) is priced far above everything else, so revenue depends heavily on laptop sales.
- **Lagos is the largest customer base.** 30% of customers live there, which makes it the obvious focus for local marketing and delivery.

---

# Author

**Ayotomide Gbadamosi**
TXON Data Analyst Intern
Linkedin walk through video:https://lnkd.in/p/e5kK6E4N
