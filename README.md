# MySQL E-Learning Purchase Data Analysis

## 📌 Project Overview

This project focuses on designing, querying, and analyzing an e-learning purchase database using **MySQL**.

An online learning platform offers various digital courses to learners across different countries. Each learner can purchase multiple courses belonging to different categories.

The main objective of this project is to analyze purchase data to understand sales trends, learner purchasing behavior, course popularity, and category-wise revenue performance.

The project involves creating a relational database, inserting sample records, performing SQL queries, and extracting meaningful business insights using different SQL concepts.

This project demonstrates my practical SQL skills and analytical thinking as part of my journey as an **Aspiring Data Analyst**.

## 🎯 Project Objectives

- Design and create a relational database using MySQL.
- Create tables with appropriate primary and foreign keys.
- Insert sample learner, course, and purchase records.
- Retrieve information using INNER JOIN, LEFT JOIN, and RIGHT JOIN.
- Analyze learner spending and purchasing behavior.
- Identify the most popular courses and categories.
- Calculate total revenue and unique learner counts.
- Apply subqueries and correlated subqueries.
- Use Common Table Expressions (CTEs) for analytical queries.
- Classify learners using CASE expressions.
- Handle missing values using IFNULL() and COALESCE().
- Create SQL views for category performance analysis.
- Generate meaningful business insights from purchase data.

## 🛠️ Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| MySQL | Database creation and data analysis |
| MySQL Workbench | SQL query execution |
| SQL | Data retrieval and analysis |
| CTE | Simplifying complex analytical queries |
| SQL Joins | Combining related tables |
| Subqueries | Performing advanced data analysis |
| Views | Creating reusable analytical queries |
| GitHub | Project documentation and portfolio management |

## 🗄️ Database Structure

**Database Name:** `elearning_db`

The project consists of three relational tables.

### 1. Learners Table

Stores learner information.

| Column Name | Description | Constraint |
|---|---|---|
| learner_id | Unique learner identifier | PRIMARY KEY |
| full_name | Learner's full name | VARCHAR |
| country | Country of residence | VARCHAR |

### 2. Courses Table

Stores information about available digital courses.

| Column Name | Description | Constraint |
|---|---|---|
| course_id | Unique course identifier | PRIMARY KEY |
| course_name | Course title | VARCHAR |
| category | Course category | VARCHAR |
| unit_price | Price per course | DECIMAL |

### 3. Purchases Table

Stores learner purchase transactions.

| Column Name | Description | Constraint |
|---|---|---|
| purchase_id | Unique purchase identifier | PRIMARY KEY |
| learner_id | Learner reference | FOREIGN KEY |
| course_id | Course reference | FOREIGN KEY |
| quantity | Number of courses purchased | INT |
| purchase_date | Date of purchase | DATE |

## 🔗 Database Relationships

Established relationships between the three tables using primary and foreign keys.

**Relationship 1: Learners and Purchases**
- Primary Key: `learners.learner_id`
- Foreign Key: `purchases.learner_id`

**Relationship 2: Courses and Purchases**
- Primary Key: `courses.course_id`
- Foreign Key: `purchases.course_id`

These relationships allow learner and course information to be connected with purchase transactions.

## 🔄 Project Workflow

### 1. Database Setup and Data Entry

- Created a new database using CREATE DATABASE.
- Created Learners, Courses, and Purchases tables.
- Defined appropriate data types.
- Established primary key and foreign key constraints.
- Inserted sample records:
  - 4–5 learners.
  - 4–5 courses across different categories.
  - 6–8 purchase transactions.

### 2. Data Exploration Using SQL Joins

Used different JOIN operations to combine learner, course, and purchase information.

**INNER JOIN**
- Retrieved matching records from all three tables.
- Displayed learner names, course names, categories, quantities, purchase dates, and total amounts.

**LEFT JOIN**
- Retrieved all learners along with their purchase information.
- Included learners who had not made any purchases.

**RIGHT JOIN**
- Retrieved all courses along with their purchase information.
- Included courses that had never been purchased.

Additional formatting:
- Used column aliases for better readability.
- Formatted currency values to two decimal places.
- Sorted results by highest total purchase amount.

### 3. Core Analytical Queries (Q1–Q5)

Performed business-focused analysis using SQL.

**Q1. Learner Spending Analysis**
- Calculated the total spending of each learner.
- Displayed learner names along with their countries.

**Q2. Top 3 Most Purchased Courses**
- Identified the three most purchased courses based on total quantity.

**Q3. Category Performance Analysis**
Calculated the following metrics for each category:
- Total revenue.
- Number of unique learners.

**Q4. Multi-Category Learner Analysis**
- Identified learners who purchased courses from more than one category.

**Q5. Unpurchased Courses**
- Identified courses that have never been purchased.

### 4. Subqueries and Correlated Subqueries (Q6–Q8)

Applied advanced SQL queries to compare learner spending and course prices.

**Q6. Above-Average Spending**
- Identified learners whose total spending was higher than the average spending across all learners.

**Q7. Course Price Comparison**
- Retrieved courses whose prices were higher than any course price in the Beginner category.

**Q8. Country-Wise Spending Analysis**
- Identified learners whose spending exceeded the average learner spending within their respective countries.

### 5. CTE, CASE, NULL Handling, and Views (Q9–Q12)

**Q9. Common Table Expression (CTE)**
- Created a CTE to calculate total spending per learner.
- Retrieved learners whose total spending exceeded ₹10,000.

**Q10. CASE Expression**

Classified learners into spending categories:

| Spending Range | Classification |
|---|---|
| Above ₹15,000 | High Value |
| ₹8,000–₹15,000 | Medium Value |
| Below ₹8,000 | Low Value |

Used CASE expressions to categorize learners based on their total spending.

**Q11. NULL Handling**
- Displayed all available courses.
- Identified courses without purchase records.
- Used IFNULL() or COALESCE() to replace NULL purchase counts with 0.

**Q12. SQL View**

Created a view named `category_performance_view`.

The view includes:

- Category
- Total Revenue
- Number of Purchases
- Average Revenue per Purchase

This view provides a reusable summary of category-level business performance.

## 📊 Key Business Analysis Areas

| Analysis Area | Business Purpose |
|---|---|
| Learner Spending | Identify high-value learners |
| Course Popularity | Find the most purchased courses |
| Category Performance | Compare revenue across categories |
| Learner Behavior | Understand multi-category purchasing patterns |
| Course Performance | Identify courses with no purchases |
| Country-Wise Analysis | Compare learner spending across countries |
| Revenue Analysis | Understand overall sales performance |

## 💡 Business Insights

The SQL queries help the management team understand:

- Which learners contribute the highest revenue.
- Which courses are most popular among learners.
- Which categories generate the highest revenue.
- Which learners purchase courses across multiple categories.
- Which courses have not attracted any purchases.
- Which learners spend more than the average.
- How purchasing behavior differs across countries.
- Which categories perform better based on revenue and purchase activity.

These insights can help the company improve course marketing strategies, identify valuable learners, and make better business decisions.

## 📚 Key Learning Outcomes

Through this project, I gained practical experience in:

- Creating relational databases using MySQL.
- Designing tables with primary and foreign keys.
- Inserting and managing sample records.
- Combining tables using INNER, LEFT, and RIGHT JOIN.
- Performing calculations using SUM(), AVG(), COUNT(), and other aggregate functions.
- Applying GROUP BY and HAVING clauses.
- Writing nested and correlated subqueries.
- Using Common Table Expressions (CTEs).
- Applying CASE expressions for data classification.
- Handling NULL values using IFNULL() and COALESCE().
- Creating reusable SQL views.
- Analyzing learner purchasing behavior and sales performance.
- Converting business requirements into SQL queries.

## 📁 Project Structure

The repository is organized as follows:

```text
MySQL-E-Learning-Purchase-Analysis/
│
├── README.md
│
├── SQL/
│   ├── 01_Database_and_Table_Creation.sql
│   ├── 02_Data_Insertion.sql
│   ├── 03_SQL_Joins.sql
│   ├── 04_Core_Analytical_Queries.sql
│   ├── 05_Subqueries.sql
│   ├── 06_CTE_and_CASE.sql
│   ├── 07_NULL_Handling.sql
│   └── 08_Category_Performance_View.sql
│
└── Screenshots/
    ├── Database_Creation.png
    ├── SQL_Joins.png
    ├── Learner_Spending_Analysis.png
    ├── Course_Performance.png
    ├── Subqueries_and_CTE.png
    └── Category_Performance_View.png
```

*Note: Update the folder and file names according to the actual files uploaded to your repository.*

## 🏁 Conclusion

This project provided hands-on experience in designing and analyzing an e-learning purchase database using MySQL.

By applying SQL joins, aggregate functions, subqueries, CTEs, CASE expressions, and views, I explored learner spending patterns, course popularity, category performance, and revenue distribution.

The project strengthened my SQL querying skills, database knowledge, and analytical thinking while demonstrating how SQL can transform transactional data into meaningful business insights.

As an **Aspiring Data Analyst**, I am continuously improving my technical and analytical skills through practical projects involving MySQL, Microsoft Excel, Power BI, and Python.

## 👨‍💻 About Me

**Jeeva S**

Aspiring Data Analyst

### Technical Skills

- SQL
- MySQL
- Microsoft Excel
- Power BI
- Python
- Data Cleaning
- Data Analysis
- Data Visualization
- Business Intelligence

---

⭐ Thank you for visiting my GitHub repository!
