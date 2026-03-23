# E-Commerce System

## Overview
This project represents a simple E-Commerce database system designed to manage customers, products, categories, and orders. It demonstrates how relational database design can support real-world business operations and how SQL queries can be used to extract meaningful insights.

The system includes:
- Customer management
- Product and category organization
- Order processing
- Sales and analytics reporting

---

## ERD Diagram

![ERD Diagram](https://github.com/AmrElhady11/E-Commerce/blob/main/images/E-commerceERD.png)

---

## Database Entities

- **Customer**: Stores customer information such as name, email, and account details.
- **Orders**: Represents customer purchases with total amount and status.
- **Order Details**: Stores detailed information for each product within an order (quantity, price).
- **Product**: Stores product data including name, price, and stock.
- **Category**: Organizes products into groups.

---

# SQL Reports & Analytics

## 1. Total Revenue for a Specific Day

```sql
SELECT SUM(o.total_amount) AS total_revenue
FROM orders o
WHERE o.order_date BETWEEN '2023-12-01 00:00:00' AND '2023-12-01 23:59:59';
```

### Description
Calculates the total revenue generated in a specific day.

### Sample Output

| total_revenue |
|--------------|
| 12500.75     |

---

## 2. Top Selling Products in December

```sql
SELECT p.product_id, p.name, p.description,
       SUM(od.quantity * od.unit_price) AS saled_quantity
FROM order_details od
INNER JOIN product p ON od.product_id = p.product_id
INNER JOIN orders o ON od.order_id = o.order_id
WHERE o.order_date BETWEEN '2023-12-01 00:00:00' AND '2023-12-31 23:59:59'
  AND o.status = 'delivered'
GROUP BY p.product_id
ORDER BY saled_quantity DESC
LIMIT 100;
```

### Description
Retrieves the top selling products in December based on total sales value.

### Sample Output

| product_id | name       | description     | saled_quantity |
|------------|------------|-----------------|----------------|
| 1          | Laptop     | Gaming Laptop   | 50000          |
| 2          | Headphones | Wireless        | 20000          |

---

## 3. High-Value Customers in December

```sql
SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS full_name,
       c.email,
       SUM(o.total_amount) AS total_palced_orders_amount
FROM customer c
INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_date BETWEEN '2023-12-01 00:00:00' AND '2023-12-31 23:59:59'
  AND o.status = 'delivered'
GROUP BY c.customer_id
HAVING SUM(o.total_amount) > 100
ORDER BY total_palced_orders_amount DESC;
```

### Description
Identifies customers who spent more than 100 during December.

### Sample Output

| customer_id | full_name    | email            | total_palced_orders_amount |
|-------------|-------------|------------------|----------------------------|
| 1           | Ahmed Ali   | ahmed@mail.com   | 1500                       |
| 2           | Sara Hassan | sara@mail.com    | 900                        |

---

## 4. Number of Products per Category

```sql
SELECT c.category_id,
       c.category_name,
       COUNT(p.product_id) AS total_number_of_products
FROM product p
INNER JOIN category c ON c.category_id = p.category_id
GROUP BY c.category_id;
```

### Description
Counts the number of products in each category.

### Sample Output

| category_id | category_name | total_number_of_products |
|-------------|--------------|--------------------------|
| 1           | Electronics  | 50                       |
| 2           | Clothing     | 120                      |

---

## 5. Top Customers Overall

```sql
SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS full_name,
       c.email,
       SUM(o.total_amount) AS total_palced_orders_amount
FROM customer c
INNER JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.customer_id
ORDER BY total_palced_orders_amount DESC;
```

### Description
Retrieves top customers based on total spending across all time.

### Sample Output

| customer_id | full_name    | email            | total_palced_orders_amount |
|-------------|-------------|------------------|----------------------------|
| 3           | Mohamed Ali | mo@mail.com      | 5000                       |
| 1           | Ahmed Ali   | ahmed@mail.com   | 3200                       |

---

## 6. Low Stock Products

```sql
SELECT p.product_id, p.name, p.price, p.stock_quantity
FROM product p
WHERE p.stock_quantity < 10;
```

### Description
Finds products with low stock (less than 10 items).

### Sample Output

| product_id | name     | price | stock_quantity |
|------------|----------|-------|----------------|
| 10         | Mouse    | 15    | 5              |
| 15         | Keyboard | 25    | 3              |

---

## 7. Revenue per Category

```sql
SELECT c.category_id,
       c.category_name,
       SUM(od.unit_price * od.quantity) AS total_revenue
FROM order_details od
INNER JOIN product p ON p.product_id = od.product_id
INNER JOIN category c ON c.category_id = p.category_id
GROUP BY c.category_id;
```

### Description
Calculates total revenue generated for each category.

### Sample Output

| category_id | category_name | total_revenue |
|-------------|--------------|---------------|
| 1           | Electronics  | 100000        |
| 2           | Clothing     | 45000         |

---

