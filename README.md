# MySQL Chapter 8 & 9 Assignment: Data Types and Functions

## Summary
This project contains SQL scripts designed for the `sakila` sample database (and relational schema modeling) to practice working with MySQL data types, string manipulation, date/time functions, conditional logic, and subqueries. Specifically, the queries accomplish the following:
* **Schema & Data Types (Chapter 8):** Designs normalized relational tables (`country`, `store`, `employee`, `category`, `gender`, `color`, `size`, `item`, `customer`, `transaction`, and `transaction_item`) using appropriate unsigned integer types, decimals, varchars, auto-increment primary keys, constraints (`NOT NULL`, `UNIQUE`), and audit timestamps.
* **Query 1 (Customer UserID & Email Generation):** Uses string functions (`LEFT`, `CONCAT`, `LOWER`) to generate standardized lowercase user IDs for all Sakila customers, then wraps the query as an inline view (derived table in the `FROM` clause) to append `@sakila.org` and create company email addresses.
* **Query 2 (Rental Date & Time Formatting):** Extracts the calendar quarter and week number from rental timestamps and formats the time into a readable 12-hour `AM/PM` format sorted chronologically[cite: 1].
* **Query 3 (Weekend Due Date Adjustment):** Joins the `rental`, `inventory`, and `film` tables to filter unreturned rentals (`return_date IS NULL`), calculates original due dates and their day-of-week values, and uses an inline view with a `CASE` statement to extend weekend due dates (adding 2 days for Saturday and 1 day for Sunday)[cite: 1].

---

## Author(s)
* **Muhammad Bilal** – [GitHub Profile](https://github.com/mbilalcyber)

---

## New Concepts Used
* **Data Types & Table Constraints:** Selecting optimal numeric (`TINYINT`, `SMALLINT`, `INT`, `DECIMAL`), string (`VARCHAR`), and temporal (`DATE`, `TIMESTAMP`) types along with `UNSIGNED`, `AUTO_INCREMENT`, `PRIMARY KEY`, `NOT NULL`, `UNIQUE`, and `DEFAULT CURRENT_TIMESTAMP`[cite: 1].
* **Inline Views (Derived Tables):** Using a subquery inside the `FROM` clause with an alias (`AS sub`) and referencing its columns with `sub.*` in the outer `SELECT` statement[cite: 1].
* **String Functions:** `LEFT()`, `CONCAT()`, and `LOWER()` to parse and format text values[cite: 1].
* **Date & Time Functions:** `QUARTER()`, `WEEK()`, `TIME_FORMAT()`, `DATE_ADD()` with `INTERVAL`, and `DAYOFWEEK()`[cite: 1].
* **Conditional Logic:** Using a `CASE ... WHEN ... THEN ... ELSE ... END` expression to apply custom business rules based on the day of the week[cite: 1].
* **Multi-Table Joins & Null Filtering:** Chaining `INNER JOIN` clauses across three tables (`rental`, `inventory`, `film`) and filtering unreturned records with `IS NULL`[cite: 1].

---

## Console Output Testing

### Query 1.A – Customer UserID Generation
![Query 1A Output](Assets/1.png)

### Query 1.B – Customer Email Generation (Inline View)
![Query 1B Output](Assets/2.png)

### Query 2 – Rental Quarter, Week, and Formatted Time
![Query 2 Output](Assets/3.png)

### Query 3.A – Unreturned Rentals & Original Due Date DOW
![Query 3A Output](Assets/4.png)

### Query 3.B – Adjusted Weekend Due Dates (`CASE` Statement)
![Query 3B Output](Assets/5.png)



Table,Column,Type,PK,NN,UQ,UN,AI,Default
country,id,smallint,X,X,,X,X,
,name,varchar(255),,X,,,,
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
store,id,smallint,X,X,,X,X,
,name,varchar(255),,X,,,,
,address_line1,varchar(255),,X,,,,
,address_line2,varchar(255),,,,,,
,city,varchar(255),,X,,,,
,state,varchar(255),,X,,,,
,zip,varchar(255),,X,,,,
,country_id,smallint,,X,,X,,
,phone_number,varchar(255),,X,,,,
,email,varchar(255),,X,,,,
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
employee,id,int,X,X,,X,X,
,first_name,varchar(255),,X,,,,
,last_name,varchar(255),,X,,,,
,middle_initial,varchar(255),,,,,,
,address_line1,varchar(255),,X,,,,
,address_line2,varchar(255),,,,,,
,city,varchar(255),,X,,,,
,state,varchar(255),,X,,,,
,zip,varchar(255),,X,,,,
,country,smallint,,X,,X,,
,phone_number,varchar(255),,X,,,,
,email,varchar(255),,X,,,,
,start_date,date,,X,,,,CURRENT_DATE
,end_date,date,,,,,,
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
category,id,smallint,X,X,,X,X,
,description,varchar(255),,X,,,,
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
gender,id,smallint,X,X,,X,X,
,description,varchar(255),,X,,,,
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
color,id,smallint,X,X,,X,X,
,description,varchar(255),,X,,,,
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
size,id,smallint,X,X,,X,X,
,description,varchar(255),,X,,,,
,country_id,smallint,,X,,X,,
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
item,id,int,X,X,,X,X,
,code,varchar(255),,X,X,,,
,description,varchar(255),,X,,,,
,color_id,smallint,,,,X,,
,category_id,smallint,,X,,X,,
,size_id,smallint,,X,,X,,
,gender_id,smallint,,X,,X,,
,price,"decimal(10,2)",,X,,X,,
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
customer,id,int,X,X,,X,X,
,first_name,varchar(255),,X,,,,
,last_name,varchar(255),,X,,,,
,middle_initial,varchar(255),,,,,,
,address_line1,varchar(255),,X,,,,
,address_line2,varchar(255),,,,,,
,city,varchar(255),,X,,,,
,state,varchar(255),,X,,,,
,zip,varchar(255),,X,,,,
,country_id,smallint,,X,,X,,
,phone_number,varchar(255),,X,,,,
,email,varchar(255),,X,,,,
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
transaction,id,int,X,X,,X,X,
,store_id,smallint,,X,,X,,
,salesperson_id,int,,X,,X,,
,cashier_id,int,,X,,X,,
,customer_id,int,,X,,X,,
,register,tinyint,,,,X,,
,trans_datetime,datetime,,X,,,,CURRENT_TIMESTAMP
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
transaction_item,id,int,X,X,,X,X,
,transaction_id,int,,X,,X,,
,item_id,int,,X,,X,,
,price,"decimal(10,2)",,X,,X,,
,qty,smallint,,X,,X,,
,discount,"decimal(10,2)",,X,,X,,0
,update_userid,int,,X,,X,,
,update_timestamp,timestamp,,X,,,,CURRENT_TIMESTAMP
