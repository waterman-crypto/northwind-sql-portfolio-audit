# 📊 Northwind E-Commerce SQL Audit & Performance Analytics

## 📌 Executive Summary

This project presents an end-to-end SQL operational and revenue audit of **Northwind Traders**, an international specialty foods supplier.

Using MySQL and the Northwind database, I conducted a five-part performance analysis to evaluate business growth, customer lifetime value, supply chain efficiency, product category performance, and customer activity.

The objective was to transform raw transactional data into meaningful business insights that can support data-driven decision-making.

---

## 🛠️ Tech Stack & Analytical Concepts

**Database:** MySQL  
**Environment:** MySQL Workbench

### Advanced SQL Techniques

- **Common Table Expressions (CTEs):** Used to structure complex queries into reusable, logical steps.
- **Window Functions:** Applied `LAG()` and `DENSE_RANK()` for month-over-month comparisons and ranking analysis.
- **Conditional Aggregation:** Used `SUM(CASE WHEN ...)` to calculate business-specific metrics.
- **Anti-Joins:** Used `LEFT JOIN ... WHERE IS NULL` to identify unmatched records.
- **Multi-Table Joins:** Combined data across orders, order details, customers, products, categories, and shippers.
- **Date Functions:** Used `DATE_FORMAT()` and `DATEDIFF()` for time-based analysis.
- **Aggregate Functions:** Applied `SUM()`, `AVG()`, and `COUNT()` to calculate key performance metrics.

---

## 🎯 Five Analytical Challenges & Business Solutions

### 1. Executive Monthly Revenue & Month-over-Month Growth Audit

**Business Need:**  
Track monthly revenue trends and identify changes in business performance over consecutive months.

**SQL Approach:**
- Calculated monthly revenue using `SUM()` and `DATE_FORMAT(OrderDate, '%Y-%m')`.
- Used a CTE to organize monthly revenue calculations.
- Applied `LAG() OVER (ORDER BY SalesMonth)` to retrieve the previous month's revenue.
- Calculated month-over-month (MoM) revenue growth.

**Key Finding:**  
Identified peak sales periods and highlighted revenue fluctuations across consecutive trading months, providing visibility into business growth trends.

---

### 2. Customer Segmentation & Lifetime Value (LTV) Audit

**Business Need:**  
Identify high-value customers and segment accounts based on their total purchasing contribution.

**SQL Approach:**
- Calculated customer lifetime spend using:

  ```sql
  SUM(UnitPrice * Quantity * (1 - Discount))
  ```

- Used `CASE WHEN` to categorize customers into spending tiers:
  - **VIP:** ≥ $10,000
  - **Gold:** ≥ $5,000
  - **Silver:** ≥ $1,000
  - **Bronze:** Below $1,000
- Applied `DENSE_RANK()` to rank customers based on their lifetime spending.

**Key Finding:**  
Identified high-value customers, including **Save-a-lot Markets** and **Ernst Handel**, providing an opportunity to prioritize customer retention and account management strategies.

---

### 3. Supply Chain & Shipping Bottleneck Audit

**Business Need:**  
Evaluate shipping performance across carriers and identify potential fulfillment delays across destination countries.

**SQL Approach:**
- Calculated shipping turnaround time using `DATEDIFF(ShippedDate, OrderDate)`.
- Classified shipments taking more than seven days as delayed.
- Used conditional aggregation with `SUM(CASE WHEN ... THEN 1 ELSE 0 END)` to count delayed shipments.
- Compared shipping performance across carriers and destination countries.

**Key Finding:**  
Highlighted potentially slow shipping routes and fulfillment bottlenecks, providing insights that could support logistics optimization and carrier performance evaluation.

---

### 4. Category Top-Performer Analysis

**Business Need:**  
Identify the top two revenue-generating products within each product category.

**SQL Approach:**
- Aggregated product revenue using order details.
- Used `DENSE_RANK()` with `PARTITION BY CategoryName` to rank products within each category.
- Organized the ranking logic inside a CTE.
- Filtered the results using `WHERE CategoryRank <= 2`.

**Key Finding:**  
Created a category-level ranking of top-performing products, helping category managers identify products contributing the most revenue.

---

### 5. Account Activity & Inventory Utilization Audit

**Business Need:**  
Identify customers who have never placed an order and products with no recorded sales.

**SQL Approach:**
- Implemented anti-joins using `LEFT JOIN ... WHERE IS NULL`.
- Compared customer records against order records to identify customers without orders.
- Compared product records against order details to identify products without recorded sales.

**Key Findings:**

- **Product Performance:** Found zero products without recorded sales, indicating that every product in the analyzed catalog had at least one recorded sale.
- **Customer Activity:** Identified customer accounts that had never placed an order, highlighting potential opportunities for targeted engagement campaigns.

---

## 🚀 How to Run This Project

1. Clone or download this repository.
2. Install MySQL and open MySQL Workbench.
3. Import the standard Northwind database schema (`Northwind.sql`).
4. Open the SQL script located at:

   ```text
   /queries/northwind_audit.sql
   ```

5. Execute the queries in MySQL Workbench to reproduce the analysis.

**Note:** The queries use MySQL-specific syntax, including `DATE_FORMAT()`. PostgreSQL users may need to adapt the syntax before execution.

---

## 📈 Project Outcome

This project demonstrates the practical application of SQL for business-oriented data analysis, including:

- Revenue trend analysis and growth measurement.
- Customer segmentation and lifetime value analysis.
- Shipping performance and operational bottleneck identification.
- Product ranking and category-level performance analysis.
- Customer activity auditing and product sales validation.

**The project focuses on converting relational database records into actionable business insights using SQL.**
