# SQL Query Catalog
## F1 Operations Analytics

## 1. Overview

### 1.1 Purpose

This document provides a technical catalog of the SQL scripts developed for the F1 Operations Analytics project.

It describes the organization, purpose, and functionality of the SQL scripts used to create and configure the database, insert data, establish and validate database relationships, perform data quality checks, and analyze operational and financial performance.

The SQL implementation supports the analysis of production activities, departmental budgets, production costs, inventory, material usage, machine downtime, and quality performance.

### 1.2 Database Information

| Property | Description |
|---|---|
| Database Name | F1 Operations Analytics |
| Database Management System | Microsoft SQL Server |
| Database Currency | GBP (£) |
| Reporting Period | 12 months |
| Number of Base Tables | 15 |
| Number of Foreign Key Relationships | 18 |
| Main Analytical Focus | Financial and Operational Performance |

### 1.3 SQL Script Organization

The SQL scripts are organized into the following folders:

| Folder | Purpose |
|---|---|
| Database Setup | Contains the script used to configure the project database. |
| Tables Creation | Contains the individual scripts used to create the 15 database tables and define their structures. |
| Data Insertions | Contains the INSERT statements used to populate the database with sample operational and financial records. |
| Relationships | Contains queries used to inspect and validate foreign key relationships. |
| Data Validation | Contains queries designed to identify missing, invalid, inconsistent, or incorrect data. |
| Analytical Queries | Contains SQL queries developed to analyze production, costs, quality, inventory, and operational efficiency. |

## 2. Database Setup and Structure

### 2.1 Database Setup

The Database Setup script establishes the database environment used by the F1 Operations Analytics project.

It identifies the project database:

`F1 Operations Analytics`

The script provides the database context required for subsequent table creation, data insertion, relationship management, validation, and analytical operations.

### 2.2 Table Creation

The Tables Creation folder contains the individual SQL scripts responsible for defining the database structure.

The project consists of 15 base tables organized around the following operational and financial areas:

| Table | Purpose |
|---|---|
| Departments | Stores department identification and descriptive information. |
| Department Budgets | Stores budget allocations assigned to departments. |
| Components | Stores information about components used in production. |
| Production Orders | Records production orders and their planned and completed quantities. |
| Production Costs | Stores labor, machine, overhead, and total production costs. |
| Machines | Stores machine information and departmental assignments. |
| Machine Downtime | Records machine downtime events and their duration. |
| Quality Inspections | Stores inspection results and quality performance information. |
| Materials | Stores information about materials used in operations. |
| Suppliers | Stores supplier information. |
| Purchase Orders | Records purchase orders issued to suppliers. |
| Purchase Order Lines | Stores the individual lines associated with purchase orders. |
| Inventory Transactions | Records inventory movements and related transaction information. |
| Material Usage | Records material consumption associated with production activities. |
| Production Operations | Stores operational activities, dates, statuses, and actual working hours. |

Each table is designed to store a specific category of information while supporting the relationships required for integrated analysis.

### 2.3 Data Insertion

The Data Insertions script populates the database with sample records for the 15 base tables.

A total of 76 records are inserted across the database.

The INSERT statements use the following SQL elements:

- `INSERT INTO`: specifies the destination table.
- `VALUES`: provides the records to be inserted.
- `CAST`: converts values into the required data types, including dates and decimal values.
- `NULL`: represents unavailable or not-yet-recorded values.
- `GO`: separates SQL batches.

The inserted records provide the sample dataset used for testing database relationships, validating data quality, and developing analytical queries.

### 2.4 Database Relationships

The database uses primary key and foreign key relationships to connect operational and financial information across the 15 tables.

A total of 18 foreign key relationships are defined in the database.

These relationships support data integration between departments, production orders, production costs, machines, materials, suppliers, inventory transactions, and other operational entities.

The Relationships folder contains SQL queries used to inspect the defined foreign key relationships and verify their status.

The relationship inspection script includes three main operations:

1. **Display All Foreign Key Relationships:** retrieves the foreign key name, parent table, parent column, referenced table, and referenced column.
2. **Count Total Foreign Keys:** calculates the total number of foreign key constraints registered in the database.
3. **Check for Disabled Foreign Keys:** identifies foreign key constraints that have been disabled.

These queries support database integrity checks and help confirm that the defined relationships remain available for data analysis.

## 3. Data Validation Queries

### 3.1 Purpose

The Data Validation script contains SQL queries designed to evaluate the consistency, completeness, and accuracy of the information stored in the database.

These queries help identify missing values, invalid quantities, negative costs, inconsistent calculations, incorrect statuses, and potential integrity issues.

The validation process is organized into nine main groups containing 17 individual SELECT queries.

### 3.2 Validation Categories

#### 3.2.1 Row Count by Table

This query retrieves the number of records stored in each database table.

It uses SQL Server system catalog views and partition statistics to identify the tables and calculate their row counts.

**Main elements used:**
- `sys.tables`
- `sys.schemas`
- `sys.dm_db_partition_stats`
- `COUNT` and `SUM`
- `GROUP BY`

**Purpose:** Verify that the expected tables contain records and provide an overview of the database population.

#### 3.2.2 Foreign Key Validation

This query inspects foreign key constraints to identify relationships that are disabled or not trusted by SQL Server.

**Main system catalog:**
- `sys.foreign_keys`

**Purpose:** Check the operational status of foreign key constraints and identify potential referential integrity issues.

#### 3.2.3 Check Constraint Validation

This query examines CHECK constraints to identify constraints that are disabled or not trusted.

**Main system catalog:**
- `sys.check_constraints`

**Purpose:** Verify the status of database rules designed to restrict invalid values.

#### 3.2.4 Production Order Validation

Two queries evaluate production order records.

The validation checks include:

- Missing or negative planned quantities.
- Missing or negative completed quantities.
- Completed quantities greater than planned quantities.
- Missing or invalid order statuses.
- Status values outside the accepted categories: Completed, In Progress, and Pending.

**Purpose:** Ensure that production order quantities and statuses are logically consistent.

#### 3.2.5 Production Operations Validation

Two queries examine production operation records.

The validation checks include:

- Missing or negative actual working hours.
- Missing start dates.
- End dates earlier than start dates.
- Missing operation statuses.

**Purpose:** Identify incomplete or inconsistent operational records.

#### 3.2.6 Production Costs Validation

Two queries evaluate the financial information recorded in Production Costs.

The validation checks include:

- Missing or negative labor costs.
- Missing or negative machine costs.
- Missing or negative overhead costs.
- Missing or negative total production costs.
- Differences between total production cost and the sum of its cost components.

The calculation consistency check uses an absolute difference tolerance greater than 0.01.

**Purpose:** Verify the accuracy and consistency of departmental production cost records.

#### 3.2.7 Quality Inspections Validation

Three queries examine quality inspection records.

The validation checks include:

- Missing or negative quantities inspected, passed, or failed.
- Differences between the inspected quantity and the sum of passed and failed quantities.
- Missing inspection statuses.

**Purpose:** Ensure that quality inspection quantities and status information are complete and consistent.

#### 3.2.8 Material Usage Validation

Three queries evaluate material consumption and its associated costs.

The validation checks include:

- Missing or negative quantities used.
- Missing or negative unit costs.
- Missing or negative total material costs.
- Differences between total material cost and the calculated quantity used multiplied by unit cost.
- Missing usage dates.

The financial consistency check uses an absolute difference tolerance greater than 0.01.

**Purpose:** Verify the accuracy of material consumption records and their associated financial values.

#### 3.2.9 Inventory Transactions Validation

Three queries inspect inventory transaction records.

The validation checks include:

- Missing or negative transaction quantities.
- Missing or negative unit costs.
- Missing transaction dates.
- Missing or blank transaction types.

The script uses `LTRIM` and `RTRIM` to identify transaction type values containing only whitespace.

**Purpose:** Identify incomplete or invalid inventory transaction information.

### 3.3 Data Validation Techniques

The validation process uses SQL conditions and system catalog information to identify potential data quality problems.

The main SQL elements include:

| SQL Element | Application |
|---|---|
| `SELECT` | Retrieves records for inspection. |
| `FROM` | Identifies the source table or system catalog. |
| `WHERE` | Filters records that meet validation conditions. |
| `IS NULL` | Identifies missing values. |
| `OR` | Combines multiple validation conditions. |
| `ABS` | Calculates absolute differences between values. |
| `LTRIM` and `RTRIM` | Remove leading and trailing spaces when checking text fields. |
| `GROUP BY` | Organizes records for aggregated validation results. |
| System Catalog Views | Provide information about database objects and constraints. |

### 3.4 Validation Approach

The validation queries are designed to identify potential issues without modifying the underlying records.

They use SELECT statements to inspect the database and return records that meet specific validation conditions.

When a validation query returns no records, it indicates that no rows matching the specified condition were found at the time of execution.

This approach supports the review of data quality before using the information in financial and operational analysis.

## 4. Analytical Queries

### 4.1 Purpose

The Analytical Queries folder contains five SQL queries developed to evaluate the financial and operational performance of the F1 Operations Analytics database.

These queries transform the stored records into summarized information that supports departmental performance analysis, budget monitoring, production tracking, quality assessment, inventory analysis, and operational efficiency evaluation.

### 4.2 Production Performance Analysis

**Objective:**

Evaluate production performance across departments by comparing planned production quantities with completed quantities.

**Source Tables:**
- Departments
- Production Orders

**Main Operations:**

- Count production orders by department.
- Calculate total planned quantities.
- Calculate total completed quantities.
- Determine remaining production quantities.
- Calculate production completion rates.

**Main SQL Techniques:**
- `LEFT JOIN`
- `COUNT`
- `SUM`
- `GROUP BY`
- `ORDER BY`
- `CAST`
- `NULLIF`

**Output:**

A departmental summary showing production activity, completed quantities, remaining quantities, and production completion percentages.

### 4.3 Cost & Budget Analysis

**Objective:**

Compare departmental budget allocations against production costs to evaluate budget utilization and remaining financial resources.

**Source Tables:**
- Departments
- Department Budgets
- Production Costs

**Main Operations:**

- Aggregate departmental budgets.
- Calculate total labor costs.
- Calculate total machine costs.
- Calculate total overhead costs.
- Calculate total production costs.
- Determine remaining budget.
- Calculate budget utilization rates.

**Main SQL Techniques:**
- Common Table Expressions (CTEs).
- `WITH`
- `LEFT JOIN`
- `SUM`
- `GROUP BY`
- `COALESCE`
- `NULLIF`
- `CAST`
- `ORDER BY`

**Output:**

A departmental financial summary containing budget allocations, cost components, total production costs, remaining budgets, and budget utilization percentages.

The query uses two CTEs:

- `BudgetSummary`: summarizes budget amounts by department.
- `CostSummary`: summarizes production cost components by department.

These summarized results are combined with the Departments table to provide an integrated financial overview.

### 4.4 Quality Performance Analysis

**Objective:**

Evaluate departmental quality performance using production inspection records.

**Source Tables:**
- Departments
- Production Orders
- Quality Inspections

**Main Operations:**

- Count quality inspections.
- Calculate total quantities inspected.
- Calculate quantities passed.
- Calculate quantities failed.
- Determine quality pass rates.

**Main SQL Techniques:**
- `LEFT JOIN`
- `COUNT`
- `SUM`
- `GROUP BY`
- `ORDER BY`
- `CAST`
- `NULLIF`

**Output:**

A departmental quality performance summary showing inspection volumes, passed and failed quantities, and quality pass percentages.

### 4.5 Inventory & Material Usage Analysis

**Objective:**

Analyze material consumption and its associated costs across departments.

**Source Tables:**
- Departments
- Production Orders
- Material Usage

**Main Operations:**

- Count material usage records.
- Calculate total material quantities used.
- Calculate total material costs.
- Determine average unit costs.
- Compare material consumption costs across departments.

**Main SQL Techniques:**
- `LEFT JOIN`
- `COUNT`
- `SUM`
- `AVG`
- `GROUP BY`
- `ORDER BY`
- `CAST`

**Output:**

A departmental material usage summary showing consumption volumes, total material costs, and average unit costs.

### 4.6 Operational Efficiency Analysis

**Objective:**

Evaluate operational efficiency by comparing actual production operating hours with machine downtime.

**Source Tables:**
- Departments
- Production Operations
- Machines
- Machine Downtime

**Main Operations:**

- Calculate actual operating hours by department.
- Aggregate machine downtime hours.
- Calculate downtime rates.
- Compare operational downtime across departments.

**Main SQL Techniques:**
- Common Table Expressions (CTEs).
- `WITH`
- `INNER JOIN`
- `LEFT JOIN`
- `SUM`
- `GROUP BY`
- `COALESCE`
- `NULLIF`
- `CAST`
- `ORDER BY`

**Output:**

A departmental operational efficiency summary showing actual operating hours, machine downtime hours, and downtime percentages.

The query uses two CTEs:

- `OperationSummary`: aggregates actual production operation hours by department through machine assignments.
- `DowntimeSummary`: aggregates machine downtime duration by department.

The results are combined with the Departments table to provide a consolidated operational overview.

## 5. SQL Techniques and Functions Summary

The project uses a combination of SQL statements, aggregate functions, joins, conditional expressions, and Common Table Expressions to manage and analyze the database.

| SQL Technique | Purpose |
|---|---|
| `CREATE DATABASE` | Establishes the database environment. |
| `CREATE TABLE` | Defines database table structures. |
| `PRIMARY KEY` | Uniquely identifies records. |
| `FOREIGN KEY` | Establishes relationships between tables. |
| `INSERT INTO` | Adds records to database tables. |
| `SELECT` | Retrieves information from the database. |
| `INNER JOIN` | Combines records with matching values between tables. |
| `LEFT JOIN` | Retains all records from the left table, including those without matching records. |
| `GROUP BY` | Groups records for aggregate calculations. |
| `ORDER BY` | Sorts query results. |
| `SUM` | Calculates totals. |
| `COUNT` | Counts records. |
| `AVG` | Calculates averages. |
| `COALESCE` | Replaces NULL values with a specified alternative. |
| `NULLIF` | Prevents division by zero by returning NULL when values match. |
| `CAST` | Converts values into specified data types. |
| `ABS` | Returns the absolute value of a numeric expression. |
| `WITH` | Defines Common Table Expressions for organizing complex queries. |
| `WHERE` | Filters records according to specified conditions. |

## 6. Conclusion

The SQL implementation of F1 Operations Analytics provides the database structure, data management procedures, integrity checks, and analytical queries required to evaluate financial and operational performance.

The combination of database relationships, data validation procedures, and analytical queries supports the reliability and organization of the information used throughout the project.

The five analytical queries provide structured departmental insights into production performance, budget utilization, quality results, material consumption, and operational efficiency.

Together, these SQL components establish the foundation for the Excel data model and Power BI reporting environment, supporting an integrated approach to operational and financial analysis.
