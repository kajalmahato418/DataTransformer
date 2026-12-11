# 🔄 Data Transformer

> A SQL project that transforms raw data into meaningful insights using Joins, Subqueries, Date & String Functions, Window Functions and CASE statements.

---

## 📖 Project Description

**Data Transformer** (Project 2) is a SQL assignment from *Red & White Skill Education*. It uses a MySQL database named `DataTransformer` with three tables — **Customers**, **Orders** and **Employees** — and solves **17 queries** that combine, filter, format, rank and categorize data.

The project shows how different SQL concepts can be used together to answer real-world business questions, such as finding high-value customers, calculating running totals, ranking orders and grouping employees by salary.

**📌 Assumptions**
- Each table holds 4 sample records, used only to demonstrate the queries.
- `Orders.CustomerID` is a foreign key referencing `Customers.CustomerID`.
- MySQL does not support `FULL OUTER JOIN`, so it is simulated using `LEFT JOIN` + `UNION` + `RIGHT JOIN`.
- `DaysAgo` (Query 8) depends on the current date (`CURDATE()`) at the time the query is run.
- Window functions require **MySQL 8.0 or above**.

---

## ✨ Features

- 🗄️ **Database Design** – 3 tables with primary keys, a foreign key and sample data
- 🔑 **Data Integrity** – `NOT NULL` constraints, `AUTO_INCREMENT` keys and a foreign key between Orders and Customers
- ♻️ **Re-runnable Script** – `DROP TABLE IF EXISTS` and `CREATE DATABASE IF NOT EXISTS` let the script run multiple times without errors
- 🔗 **Joins** – INNER, LEFT, RIGHT and FULL OUTER JOIN (Queries 1–4)
- 🧩 **Subqueries** – customers with above-average orders and employees with above-average salaries (Queries 5–6)
- 📅 **Date Functions** – `YEAR`, `MONTH`, `DATEDIFF`, `DATE_FORMAT` (Queries 7–9)
- 🔤 **String Functions** – `CONCAT`, `REPLACE`, `UPPER`, `LOWER`, `TRIM` (Queries 10–13)
- 📊 **Window Functions** – running total with `SUM() OVER` and ranking with `RANK() OVER` (Queries 14–15)
- 🧠 **CASE Statements** – discount slabs and salary categories (Queries 16–17)
- 📝 **Well-commented Code** – every query is numbered and labelled for easy understanding

---

## 🗃️ Database Overview

| Table | Columns | Description |
|-------|---------|-------------|
| 👥 **Customers** | CustomerID, FirstName, LastName, Email, RegistrationDate | Customer details |
| 🛒 **Orders** | OrderID, CustomerID, OrderDate, TotalAmount | Orders placed by customers |
| 🧑‍💼 **Employees** | EmployeeID, FirstName, LastName, Department, HireDate, Salary | Employee details |

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| 🐬 **MySQL 8.0+** | Database and query execution |
| 📝 **SQL** | Data definition, manipulation and querying |
| 💻 **VS Code** | Writing and editing SQL code |
| 🖥️ **MySQL Workbench** | Running and testing queries |
| 🌐 **Git & GitHub** | Version control and project hosting |
| 📄 **Markdown** | Project documentation |

---

## 🚀 How to Run

**✅ Prerequisites**
- MySQL Server 8.0 or above installed
- MySQL Workbench or the MySQL command line
- VS Code (optional, for viewing and editing the code)

**▶️ Steps**

1. **Download the project files** – save the `Data_Transformer` folder to your computer.

2. **Open MySQL**
   ```
   mysql -u root -p
   ```

3. **Run the SQL script**
   ```
   SOURCE Transformer.sql;
   ```
   *(or open `Transformer.sql` in MySQL Workbench and click ⚡ Execute)*

4. **View the results** – the script creates the `DataTransformer` database, inserts the sample data and runs all 17 queries. The results are also saved in `output.txt`.

---

## 📁 Project Structure

```
 ┣ 📜 Transformer.sql  # Database, tables, sample data and all 17 queries
 ┣ 📜 output.txt       # Output of the executed queries
 ┗ 📜 README.md        # Project documentation
```

---

## 🎯 Learning Outcomes

- Understood how to combine data from multiple tables using different types of joins
- Learned to write nested queries using subqueries
- Practiced formatting and calculating with dates and strings
- Applied window functions for running totals and rankings
- Used `CASE` statements to add conditional logic to query results

---

## 👩‍💻 Author

**Kajal**

---


