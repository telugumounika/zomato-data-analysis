#  Zomato SQL Data Analytics Project

##  Project Overview

This project simulates a real-world food delivery platform similar to Zomato using MySQL. The objective is to design a relational database and perform advanced SQL-based business analysis to generate actionable insights related to customer behavior, restaurant performance, revenue trends, payment preferences, and delivery operations.

The project demonstrates practical SQL skills commonly used by Data Analysts, Business Analysts, and BI Developers.

---

##  Project Objectives

* Design a normalized relational database schema
* Create realistic food delivery business data
* Perform business intelligence and analytics using SQL
* Apply advanced SQL concepts such as:

  * Joins
  * Aggregate Functions
  * Window Functions
  * Common Table Expressions (CTEs)
  * Subqueries
  * Ranking Functions
* Generate meaningful business insights from transactional data

---

##  Database Schema

The database consists of the following tables:

| Table Name        | Description                  |
| ----------------- | ---------------------------- |
| customers         | Customer information         |
| restaurants       | Restaurant details           |
| orders            | Order transactions           |
| menu_items        | Restaurant menu items        |
| delivery_partners | Delivery executive details   |
| payments          | Payment transaction details  |
| reviews           | Customer ratings and reviews |

---

##  Entity Relationships

* One Customer → Multiple Orders
* One Restaurant → Multiple Orders
* One Delivery Partner → Multiple Deliveries
* One Restaurant → Multiple Menu Items
* One Order → One Payment
* One Order → One Review

---

##  Analysis Performed

### Revenue Analysis

* Total Revenue
* Monthly Sales Trends
* Revenue by Cuisine
* Revenue by Restaurant
* Revenue by Payment Mode
* Highest Revenue Generating Restaurants

### Customer Analytics

* Top Spending Customers
* Customer Retention Analysis
* Repeat Customer Analysis
* Customer Spending Patterns
* City-wise Customer Distribution

### Restaurant Performance Analysis

* Restaurant Revenue Ranking
* Average Ratings Analysis
* Cuisine Performance Comparison
* High Revenue but Low Rating Restaurants
* Discount Analysis

### Payment Analysis

* Most Used Payment Method
* Payment Method Usage Percentage
* Revenue by Payment Mode
* Failed and Pending Payments

### Delivery Performance Analysis

* Average Delivery Time
* Fastest Delivery Cities
* Delivery Partner Performance
* Weekend Delivery Trends
* Delivery Time vs Customer Ratings

---

##  Advanced SQL Concepts Used

### Window Functions

* RANK()
* DENSE_RANK()
* LAG()
* LEAD()
* OVER()
* PARTITION BY

### Common Table Expressions (CTEs)

* Customer Spending Analysis
* Monthly Sales Summaries
* Customer Retention Calculations

### Subqueries

* Above Average Spending Customers
* Above Average Rated Restaurants
* Second Highest Revenue Restaurants

### Aggregate Functions

* SUM()
* AVG()
* COUNT()
* MAX()
* MIN()

---

##  Sample Business Insights Generated

* Identified top-performing restaurants by revenue.
* Determined the most profitable cuisines.
* Analyzed customer retention and repeat purchase behavior.
* Measured the impact of discounts on customer ratings.
* Evaluated delivery performance across cities.
* Identified preferred payment methods among high-spending customers.

---

## Technologies Used

* MySQL
* MySQL Workbench
* SQL
* GitHub

---

## Project Structure

```text
├── Database_Schema.sql
├── Sample_Data.sql
├── Business_Analysis_Queries.sql
├── README.md
```

---

## Skills Demonstrated

* SQL Development
* Relational Database Design
* Data Analysis
* Business Intelligence
* Query Optimization
* Window Functions
* CTEs & Subqueries
* KPI Reporting

---

##  Conclusion

This project demonstrates how SQL can be used to transform raw transactional data into meaningful business insights. The analysis covers revenue, customer behavior, restaurant performance, payment trends, and operational efficiency, providing a strong foundation for Data Analytics and Business Intelligence projects.

---

###  If you found this project useful, feel free to star the repository.
