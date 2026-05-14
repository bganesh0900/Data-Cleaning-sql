# 🧹 Data Cleaning & Transformation — Excel & SQL

End-to-end data cleaning project on a retail sales dataset using MySQL and Excel — achieving a **95% reduction in data errors**.

## 📌 Overview

Raw data is rarely clean. This project walks through a complete data cleaning pipeline — removing duplicates, fixing date formats, handling nulls — all documented with clear, reproducible steps.

> 💡 Similar techniques were applied during my internship at **NoviTech R&D Private Limited**.

---

## ✅ What This Project Covers

| Step | Technique | Tool |
|---|---|---|
| 1 | Remove duplicate rows | `ROW_NUMBER()`, `PARTITION BY`, CTE — SQL |
| 2 | Standardize date formats | `STR_TO_DATE()`, `ALTER TABLE` — SQL |
| 3 | Detect NULL & blank values | `IS NULL`, `= ''` — SQL |
| 4 | Fill missing values via self-join | `JOIN`, `UPDATE` — SQL |
| 5 | Delete irrelevant rows | `DELETE WHERE` — SQL |
| 6 | Structured validation & deduplication | Power Query, VLOOKUP, COUNTIFS — Excel |

---

## 📈 Results

- ✅ **95% reduction in data errors**
- ✅ Fully documented steps for reproducibility
- ✅ Clean, analysis-ready dataset for downstream reporting

---

## 🗃️ Dataset

Sales fact table with columns: `order_number`, `product_key`, `customer_key`, `order_date`, `shipping_date`, `due_date`, `sales_amount`, `quantity`, `price`

---

## 💡 Key SQL Snippets

```sql
-- Detect duplicates using window function
SELECT *, ROW_NUMBER() OVER (
  PARTITION BY order_number, product_key, customer_key,
               order_date, shipping_date, due_date,
               sales_amount, quantity, price
) AS row_num FROM facts_sales;

-- Standardize date columns
ALTER TABLE facts_sales2 MODIFY COLUMN order_date DATE;
ALTER TABLE facts_sales2 MODIFY COLUMN shipping_date DATE;
ALTER TABLE facts_sales2 MODIFY COLUMN due_date DATE;

-- Fill missing values via self-join
UPDATE bikes b1
JOIN bikes b2 ON b1.bike_name = b2.bike_name
SET b1.model = b2.model
WHERE b1.model IS NULL AND b2.model IS NOT NULL;

-- Delete rows with missing key data
DELETE FROM bikes
WHERE price IS NULL AND percentage_price IS NULL;
```

---

## 🛠️ Tools Used

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)

- **MySQL / MySQL Workbench** — Window functions, CTEs, JOINs, ALTER TABLE
- **Excel** — Power Query, VLOOKUP, COUNTIFS, data validation

---

## 📁 File

| File | Description |
|---|---|
| `Data cleaning by using sql.sql` | Full annotated SQL script with step-by-step comments |

---

## 👤 Author

**B Ganesh** · [LinkedIn](https://linkedin.com/in/bodevari-ganesh) · [bganesh0900@gmail.com](mailto:bganesh0900@gmail.com)
