# 📊 data transformer - sql project

## 📌 objective

the "data transformer" project is designed to enhance practical knowledge of advanced sql concepts. it helps students understand and apply joins, subqueries, string functions, date functions, window functions, and case expressions.

by completing this project, students gain hands-on experience in transforming and analyzing structured data for real-world scenarios.

---

## 🧩 project overview

this project simulates a **corporate data analysis system** with three main modules:

* customer information management
* sales transaction processing
* employee performance tracking

---

## 🗂️ database structure

### 1. customers table

stores customer details.

**fields:**

* customerid (primary key)
* firstname
* lastname
* email
* registrationdate

---

### 2. orders table

stores customer order details.

**fields:**

* orderid (primary key)
* customerid (foreign key)
* orderdate
* totalamount

---

### 3. employees table

stores employee information.

**fields:**

* employeeid (primary key)
* firstname
* lastname
* department
* hiredate
* salary

---

## ⚙️ features implemented

### 🔗 joins

* inner join
* left join
* right join
* full outer join (using union in mysql)

### 📊 subqueries

* customers with above-average orders
* employees with above-average salary

### 📅 date functions

* extract year and month
* calculate date difference
* format date

### 🔤 string functions

* concatenate names
* replace values
* uppercase & lowercase
* trim spaces

### 📈 window functions

* running total
* ranking orders

### 🧠 case expressions

* discount calculation
* salary categorization

---

## 🛠️ tools used

* mysql workbench
* sql (structured query language)

---

## 🎯 learning outcomes

after completing this project, you will be able to:

* write complex sql queries
* use different types of joins
* apply subqueries effectively
* perform data transformation using functions
* analyze structured data
* use window functions and case statements

---

## 🚀 conclusion

this project provides a strong foundation in sql and prepares students for real-world database tasks such as reporting, analytics, and backend development.

---



name: Nilay


---

