# Samsung Business Performance & Supply Chain Analytics

## 📌 Project Overview

This project is an end-to-end **Business Intelligence and Data Analytics project** built using **Microsoft Power BI, MySQL, SQL, and Python**.

The main objective of this project is to analyze Samsung's business operations across different departments, including Sales, Production, Procurement, Inventory, Suppliers, and Logistics.

The project combines SQL-based data analysis with interactive Power BI dashboards to transform raw business data into meaningful insights and support data-driven decision-making.

## 🎯 Project Objectives

- Analyze overall sales performance, revenue, profit, and product categories.
- Evaluate production volume and manufacturing quality.
- Compare supplier performance, procurement costs, and delivery times.
- Monitor inventory levels and identify low-stock products.
- Analyze shipment status, shipping costs, and carrier performance.
- Build interactive dashboards to present key business insights.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Power BI | Interactive dashboards and data visualization |
| MySQL | Database creation and data management |
| SQL | Data analysis and business queries |
| Python | Automated CSV data loading |
| Pandas | Data manipulation and processing |
| SQLAlchemy | Database connectivity |
| CSV | Source datasets |

## 📂 Project Structure

```text
Samsung-Business-Analytics/
│
├── Combine Project.pbix
│
├── Combine project.sql
│
├── loaddata.py
│
├── dim_customer.csv
├── dim_date.csv
├── dim_facility.csv
├── dim_product.csv
├── dim_supplier.csv
│
├── fact_inventory.csv
├── fact_procurement.csv
├── fact_production.csv
├── fact_sales.csv
└── fact_shipment.csv
```

## 📊 Dataset Description

The project contains 10 CSV datasets divided into two categories.

### 1. Dimension Tables

| Table | Description |
|---|---|
| dim_customer | Customer information and sales channels |
| dim_date | Date, month, quarter, year, and weekend information |
| dim_facility | Manufacturing and warehouse facility details |
| dim_product | Product categories, specifications, and pricing |
| dim_supplier | Supplier information, tiers, and quality benchmarks |

### 2. Fact Tables

| Table | Description |
|---|---|
| fact_sales | Sales transactions, revenue, discounts, and profit |
| fact_production | Production quantity and defective units |
| fact_procurement | Purchase orders, supplier costs, and lead times |
| fact_inventory | Stock levels, reorder points, and safety stock |
| fact_shipment | Shipment status, carrier, and shipping costs |

## 🔍 SQL Analysis – 15 Business Questions

The SQL file contains 15 business analysis queries divided into four major sections.

### 1. Sales Analysis (Q1–Q5)

- Category-wise total orders, net revenue, profit, and Average Order Value (AOV).
- Weekday vs. weekend sales performance.
- Products with above-average profit margins.
- Highest-revenue product within each category.
- Quarterly revenue analysis by sales channel for 2024.

### 2. Production Quality & Volume (Q6–Q8)

- Manufacturing facilities with more than 8,000 defective units.
- Zero-defect production batches comparison for 2023 and 2024.
- Product lines producing more than 500,000 units.

### 3. Procurement & Supplier Analysis (Q9–Q11)

- Tier 1 vs. Tier 2 supplier performance.
- Supplier-wise fast delivery percentage.
- Purchase orders performing below supplier quality benchmarks.

### 4. Inventory & Logistics Analysis (Q12–Q15)

- Warehouse-wise stock levels and reorder point comparison.
- Top 5 products with frequent low-stock occurrences.
- Shipment status and shipping cost analysis.
- Carrier-wise above-average shipping cost analysis.

**SQL Concepts Used:**
- JOINs
- GROUP BY and HAVING
- Aggregate Functions
- CASE Statements
- Subqueries
- CTEs (Common Table Expressions)
- Window Functions
- DENSE_RANK()
- ORDER BY and LIMIT

## 📈 Power BI Dashboard

The Power BI report contains six report pages:

1. **Home** – Main dashboard landing page.
2. **Overview** – Overall business performance.
3. **Supplier** – Supplier and procurement analysis.
4. **Inventory** – Inventory and stock monitoring.
5. **Shipment** – Shipment and logistics analysis.
6. **Customer** – Customer-related business analysis.

The dashboard provides an interactive way to explore business performance and monitor important operational metrics.

## ⚙️ Python Data Loading

The `loaddata.py` script automates the process of importing CSV datasets into MySQL.

**Process:**

1. Establishes a connection with MySQL.
2. Creates the Samsung database if it does not exist.
3. Reads all CSV files using Pandas.
4. Performs date conversion for the date dimension.
5. Loads datasets into MySQL tables using SQLAlchemy.
6. Displays the number of records loaded into each table.

## 🚀 How to Run the Project

### Step 1: Clone the Repository

```bash
git clone https://github.com/your-username/Samsung-Business-Analytics.git
```

### Step 2: Install Required Python Libraries

```bash
pip install pandas mysql-connector-python sqlalchemy
```

### Step 3: Configure MySQL

- Install and start MySQL Server.
- Create or configure your MySQL user.
- Update the database connection settings in `loaddata.py`.
- Keep database credentials in environment variables rather than hardcoding them.

### Step 4: Load CSV Data into MySQL

Place all CSV files in the project directory and run:

```bash
python loaddata.py
```

The script will create the `Samsung` database and load the CSV datasets into their respective tables.

### Step 5: Execute SQL Queries

Open `Combine project.sql` in MySQL Workbench and execute the queries to perform business analysis.

### Step 6: Open Power BI Dashboard

- Open `Combine Project.pbix` using Microsoft Power BI Desktop.
- Configure the MySQL connection if required.
- Refresh the data to view the latest results.

## 💡 Key Learnings

Through this project, I gained practical experience in:

- Working with relational databases and multiple datasets.
- Writing SQL queries to solve real-world business problems.
- Using advanced SQL concepts for analytical reporting.
- Automating data ingestion using Python.
- Connecting MySQL data with Power BI.
- Designing interactive business intelligence dashboards.
- Converting raw data into meaningful business insights.

## 👨‍💻 Author

**[Vishal Pawar]**

Aspiring Data Analyst | SQL | Power BI | Python | MySQL

---

⭐ If you find this project useful, feel free to star this repository!

**Thank you for visiting my project!**
