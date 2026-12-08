# Data Dictionary

## 1. Introduction

This document describes the database structure of the F1 Operations Analytics project.

It provides a technical reference for the database tables, columns, data types, primary keys, foreign keys, and the purpose of each field.

The Data Dictionary supports the understanding of the project's data architecture and provides a reference for database maintenance and analytical development.

## 2. Database Overview

- **Database Name:** F1 Operations Analytics
- **Database Management System:** Microsoft SQL Server
- **Currency:** GBP
- **Project Scope:** Formula 1 operations analytics
- **Number of Base Tables:** 15

## 3. Database Structure

The database contains 15 base tables covering the following operational areas:

- Components and departments
- Department budgets
- Machines and machine downtime
- Materials and inventory transactions
- Production orders and operations
- Production costs and material usage
- Purchase orders and suppliers
- Quality inspections

## 4. Table Definitions

### 4.1 Components

**Description:** Stores information about the components involved in production, including their categories, descriptions, and standard production times.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Component ID | NCHAR(10) | PK, NOT NULL | Unique component identifier. |
| Component Name | NVARCHAR(50) | NOT NULL | Name of the component. |
| Component Category | NVARCHAR(50) | NOT NULL | Classification of the component. |
| Component Description | NVARCHAR(MAX) | NULL | Additional component details. |
| Standard Production Time | REAL | NOT NULL | Standard time required for production. |
| Is Active | BIT | NOT NULL | Indicates whether the component is active. |

### 4.2 Department Budgets

**Description:** Stores budget allocations assigned to departments for specific periods.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Department Budget ID | NCHAR(10) | PK, NOT NULL | Unique budget record identifier. |
| Department ID | NCHAR(10) | FK, NOT NULL | Identifies the associated department. |
| Budget Period | DATE | NOT NULL | Date associated with the budget period. |
| Budget Amount | MONEY | NOT NULL | Allocated budget amount. |
| Budget Notes | NVARCHAR(MAX) | NULL | Additional budget information. |

### 4.3 Departments

**Description:** Stores information about the organizational departments involved in production operations.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Department ID | NCHAR(10) | PK, NOT NULL | Unique department identifier. |
| Department Name | NVARCHAR(50) | NOT NULL | Name of the department. |
| Department Description | NVARCHAR(MAX) | NULL | Description of departmental activities. |
| Is Active | BIT | NOT NULL | Indicates whether the department is active. |

### 4.4 Inventory Transactions

**Description:** Records inventory movements and material-related transactions.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Transaction ID | NCHAR(10) | PK, NOT NULL | Unique transaction identifier. |
| Material ID | NCHAR(10) | FK, NOT NULL | Identifies the associated material. |
| Transaction Type | NVARCHAR(50) | NOT NULL | Type of inventory transaction. |
| Transaction Date | DATE | NOT NULL | Date of the transaction. |
| Quantity | DECIMAL(10,2) | NOT NULL | Quantity involved in the transaction. |
| Unit Cost | MONEY | NOT NULL | Cost per unit. |
| Reference Number | NVARCHAR(50) | NULL | External or internal reference number. |
| Transaction Description | NVARCHAR(MAX) | NULL | Additional transaction details. |

### 4.5 Machine Downtime

**Description:** Records machine downtime events, including their duration, causes, and maintenance information.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Downtime ID | NCHAR(10) | PK, NOT NULL | Unique downtime record identifier. |
| Machine ID | NCHAR(10) | FK, NOT NULL | Identifies the affected machine. |
| Department ID | NCHAR(10) | FK, NOT NULL | Identifies the associated department. |
| Downtime Start | DATETIME | NOT NULL | Start date and time of downtime. |
| Downtime End | DATETIME | NULL | End date and time of downtime. |
| Downtime Duration | NUMERIC(17,6) | COMPUTED, NULL | Automatically calculated downtime duration. |
| Downtime Reason | NVARCHAR(100) | NOT NULL | Reason for the downtime event. |
| Maintenance Type | NVARCHAR(50) | NOT NULL | Type of maintenance associated with the event. |
| Downtime Description | NVARCHAR(MAX) | NULL | Additional downtime information. |

### 4.6 Machines

**Description:** Stores information about production machinery, including acquisition costs and departmental assignments.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Machine ID | NCHAR(10) | PK, NOT NULL | Unique machine identifier. |
| Machine Name | NVARCHAR(50) | NOT NULL | Name of the machine. |
| Machine Type | NVARCHAR(50) | NOT NULL | Classification of the machine. |
| Department ID | NCHAR(10) | FK, NOT NULL | Identifies the assigned department. |
| Purchase Cost | MONEY | NOT NULL | Purchase cost of the machine. |
| Installation Date | DATE | NULL | Machine installation date. |
| Is Active | BIT | NULL | Indicates whether the machine is active. |

### 4.7 Material Usage

**Description:** Records the materials consumed during production orders and their associated costs.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Material Usage ID | NCHAR(10) | PK, NOT NULL | Unique material usage record identifier. |
| Production Order ID | NCHAR(10) | FK, NOT NULL | Identifies the associated production order. |
| Material ID | NCHAR(10) | FK, NOT NULL | Identifies the material used. |
| Quantity Used | DECIMAL(10,2) | NOT NULL | Quantity of material consumed. |
| Unit Cost | MONEY | NOT NULL | Cost per unit of material. |
| Total Material Cost | DECIMAL(30,6) | COMPUTED, NULL | Automatically calculated total material cost. |
| Usage Date | DATE | NOT NULL | Date of material consumption. |

### 4.8 Materials

**Description:** Stores information about materials used in production and inventory management.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Material ID | NCHAR(10) | PK, NOT NULL | Unique material identifier. |
| Material Name | NVARCHAR(50) | NOT NULL | Name of the material. |
| Material Category | NVARCHAR(50) | NOT NULL | Classification of the material. |
| Unit Of Measure | NVARCHAR(50) | NOT NULL | Measurement unit used for the material. |
| Unit Cost | MONEY | NOT NULL | Cost per unit of material. |
| Is Active | BIT | NOT NULL | Indicates whether the material is active. |

### 4.9 Production Costs

**Description:** Records production-related expenses, including labor, machine, and overhead costs.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Production Cost ID | NCHAR(10) | PK, NOT NULL | Unique production cost record identifier. |
| Production Order ID | NCHAR(10) | FK, NOT NULL | Identifies the associated production order. |
| Department ID | NCHAR(10) | FK, NOT NULL | Identifies the associated department. |
| Cost Date | DATE | NOT NULL | Date of the recorded production cost. |
| Labor Cost | MONEY | NOT NULL | Labor-related production cost. |
| Machine Cost | MONEY | NOT NULL | Machine-related production cost. |
| Overhead Cost | MONEY | NOT NULL | Allocated production overhead cost. |
| Total Production Cost | MONEY | COMPUTED, NULL | Automatically calculated total production cost. |
| Cost Description | NVARCHAR(MAX) | NULL | Additional cost information. |

### 4.10 Production Operations

**Description:** Stores information about individual production operations, including machine assignments, dates, hours, and operational status.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Operation ID | NCHAR(10) | PK, NOT NULL | Unique operation identifier. |
| Production Order ID | NCHAR(10) | FK, NOT NULL | Identifies the associated production order. |
| Machine ID | NCHAR(10) | FK, NOT NULL | Identifies the assigned machine. |
| Operation Name | NVARCHAR(50) | NOT NULL | Name of the production operation. |
| Start Date | DATE | NOT NULL | Operation start date. |
| End Date | DATE | NULL | Operation completion date. |
| Actual Hours | REAL | NOT NULL | Actual hours recorded for the operation. |
| Operation Status | NVARCHAR(50) | NOT NULL | Current status of the operation. |

### 4.11 Production Orders

**Description:** Stores production order information, including assigned components, departments, planned quantities, and completion status.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Production Order ID | NCHAR(10) | PK, NOT NULL | Unique production order identifier. |
| Component ID | NCHAR(10) | FK, NOT NULL | Identifies the component being produced. |
| Department ID | NCHAR(10) | FK, NOT NULL | Identifies the responsible department. |
| Order Date | DATE | NOT NULL | Date the production order was created. |
| Planned Quantity | INT | NOT NULL | Planned production quantity. |
| Completed Quantity | INT | NOT NULL | Quantity completed. |
| Order Status | NVARCHAR(50) | NOT NULL | Current production order status. |
| Due Date | DATE | NOT NULL | Scheduled production completion date. |

### 4.12 Purchase Order Lines

**Description:** Stores individual material line items associated with purchase orders.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Purchase Order Line ID | NCHAR(10) | PK, NOT NULL | Unique purchase order line identifier. |
| Purchase Order ID | NCHAR(10) | FK, NOT NULL | Identifies the associated purchase order. |
| Material ID | NCHAR(10) | FK, NOT NULL | Identifies the purchased material. |
| Quantity Ordered | DECIMAL(10,2) | NOT NULL | Quantity ordered. |
| Unit Cost | MONEY | NOT NULL | Cost per unit. |
| Line Total | DECIMAL(30,6) | COMPUTED, NULL | Automatically calculated purchase line total. |

### 4.13 Purchase Orders

**Description:** Stores purchase order information, including supplier details, delivery dates, status, and total order cost.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Purchase Order ID | NCHAR(10) | PK, NOT NULL | Unique purchase order identifier. |
| Supplier ID | NCHAR(10) | FK, NOT NULL | Identifies the associated supplier. |
| Order Date | DATE | NOT NULL | Date the purchase order was created. |
| Expected Delivery Date | DATE | NOT NULL | Expected delivery date. |
| Actual Delivery Date | DATE | NULL | Actual delivery date. |
| Purchase Order Status | NVARCHAR(50) | NOT NULL | Current purchase order status. |
| Total Order Cost | MONEY | NOT NULL | Total cost recorded for the purchase order. |

### 4.14 Quality Inspections

**Description:** Records quality inspection activities and their results for production orders and components.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Inspection ID | NCHAR(10) | PK, NOT NULL | Unique inspection identifier. |
| Production Order ID | NCHAR(10) | FK, NOT NULL | Identifies the associated production order. |
| Component ID | NCHAR(10) | FK, NOT NULL | Identifies the inspected component. |
| Inspection Date | DATE | NOT NULL | Date of the inspection. |
| Quantity Inspected | INT | NOT NULL | Total quantity inspected. |
| Quantity Passed | INT | NOT NULL | Quantity that passed inspection. |
| Quantity Failed | INT | NOT NULL | Quantity that failed inspection. |
| Defect Description | NVARCHAR(MAX) | NULL | Description of identified defects. |
| Inspection Status | NVARCHAR(50) | NOT NULL | Current inspection status. |
| Inspection Name | NVARCHAR(100) | NOT NULL | Name or designation of the inspection. |

### 4.15 Suppliers

**Description:** Stores supplier information, including location, category, contact details, and activity status.

| Column Name | Data Type | Constraints | Description |
|---|---|---|---|
| Supplier ID | NCHAR(10) | PK, NOT NULL | Unique supplier identifier. |
| Supplier Name | NVARCHAR(50) | NOT NULL | Name of the supplier. |
| Supplier Country | NVARCHAR(50) | NOT NULL | Country where the supplier is located. |
| Supplier Category | NVARCHAR(50) | NOT NULL | Classification of the supplier. |
| Contact Email | NVARCHAR(100) | NULL | Supplier contact email address. |
| Is Active | BIT | NOT NULL | Indicates whether the supplier is active. |

## 5. Database Constraints and Special Fields

### Primary Keys (PK)

Primary keys uniquely identify records within each table.

### Foreign Keys (FK)

Foreign keys establish relationships between tables and support referential integrity.

### NULL and NOT NULL

- **NOT NULL:** The column requires a value.
- **NULL:** The column allows an empty or missing value.

### Computed Columns

The database includes the following computed columns:

- Machine Downtime: Downtime Duration.
- Material Usage: Total Material Cost.
- Production Costs: Total Production Cost.
- Purchase Order Lines: Line Total.

These columns contain calculated values rather than manually entered values.

## 6. Data Dictionary Summary

The F1 Operations Analytics database consists of 15 base tables designed to organize operational, production, inventory, purchasing, financial, and quality-related information.

The database structure provides the foundation for data integration, cost analysis, operational monitoring, and reporting through Excel and Power BI.

## 7. Documentation Scope

This document focuses on the database tables, column definitions, data types, and constraints.

Detailed database relationships, analytical measures, and SQL queries are documented separately in their respective technical documentation files.
