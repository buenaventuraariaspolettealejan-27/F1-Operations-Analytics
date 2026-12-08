# Database Relationships

## 1. Overview

The F1 Operations Analytics project uses a relational database developed in Microsoft SQL Server and an analytical data model implemented in Power BI.

The SQL Server database contains 15 tables and 18 foreign key relationships. These relationships establish connections between the main operational entities and maintain referential integrity.

The Power BI data model builds upon the SQL Server relational structure and incorporates additional analytical relationships to support reporting, filtering, and date-based analysis.

This document describes the database relationships and the additional configurations implemented in Power BI, avoiding unnecessary duplication of relationships shared by both environments.

---

## 2. SQL Server Database Relationships

The SQL Server database contains 18 foreign key relationships connecting its operational tables.

### 2.1 Foreign Key Relationships

The following table describes the foreign key relationships established in SQL Server.

| No. | Referencing Table | Foreign Key Column | Referenced Table | Referenced Key |
|:---:|---|---|---|---|
| 1 | Department Budgets | Department ID | Departments | Department ID |
| 2 | Inventory Transactions | Material ID | Materials | Material ID |
| 3 | Machine Downtime | Department ID | Departments | Department ID |
| 4 | Machine Downtime | Machine ID | Machines | Machine ID |
| 5 | Machines | Department ID | Departments | Department ID |
| 6 | Material Usage | Material ID | Materials | Material ID |
| 7 | Material Usage | Production Order ID | Production Orders | Production Order ID |
| 8 | Production Costs | Department ID | Departments | Department ID |
| 9 | Production Costs | Production Order ID | Production Orders | Production Order ID |
| 10 | Production Operations | Machine ID | Machines | Machine ID |
| 11 | Production Operations | Production Order ID | Production Orders | Production Order ID |
| 12 | Production Orders | Component ID | Components | Component ID |
| 13 | Production Orders | Department ID | Departments | Department ID |
| 14 | Purchase Order Lines | Material ID | Materials | Material ID |
| 15 | Purchase Order Lines | Purchase Order ID | Purchase Orders | Purchase Order ID |
| 16 | Purchase Orders | Supplier ID | Suppliers | Supplier ID |
| 17 | Quality Inspections | Component ID | Components | Component ID |
| 18 | Quality Inspections | Production Order ID | Production Orders | Production Order ID |

### 2.2 Relationship Structure

The foreign key relationships organize the database into interconnected operational areas:

- **Department Management:** Departments are connected to department budgets, machines, machine downtime, production costs, and production orders.
- **Production Management:** Production orders are connected to material usage, production costs, production operations, and quality inspections.
- **Inventory Management:** Materials are connected to inventory transactions, material usage, and purchase order lines.
- **Purchasing Management:** Purchase orders are connected to suppliers and purchase order lines.
- **Component Management:** Components are connected to production orders and quality inspections.

These connections allow operational information to be integrated and retrieved across the database.

---
## 3. Power BI Data Model Relationships

The Power BI data model incorporates the 18 relationships corresponding to the SQL Server foreign keys.

These shared relationships are not repeated individually in this section because they have already been documented in Section 2.

The relationships are configured in Power BI as follows:

| Relationship Configuration | Number |
|---|:---:|
| Active relationships | 14 |
| Inactive relationships | 4 |
| **Total shared relationships** | **18** |

### 3.1 Inactive Shared Relationships

Four relationships corresponding to SQL Server foreign keys are configured as inactive in Power BI:

| From Table | To Table | Status |
|---|---|---|
| Machine Downtime | Departments | Inactive |
| Production Costs | Departments | Inactive |
| Production Operations | Machines | Inactive |
| Quality Inspections | Components | Inactive |

The remaining 14 shared relationships are configured as active.

---

## 4. Additional Power BI Relationships

In addition to the relationships inherited from the SQL Server structure, eight additional relationships were configured in Power BI.

These relationships support analytical requirements that are not represented by the original SQL Server foreign key constraints.

### 4.1 Unit Cost Relationships

Two additional relationships connect cost-related fields between operational tables.

| No. | From Table | Column | To Table | Column | Status |
|:---:|---|---|---|---|---|
| 1 | Inventory Transactions | Unit Cost | Purchase Order Lines | Unit Cost | Inactive |
| 2 | Material Usage | Unit Cost | Purchase Order Lines | Unit Cost | Inactive |

These relationships provide additional connections between unit cost information in the analytical model.

Both relationships are configured as inactive.

### 4.2 Calendar Relationships

A separate Calendar table was incorporated into Power BI to support date-based analysis.

Six additional relationships connect the Calendar table to operational date fields.

| No. | From Table | Date Column | To Table | Status |
|:---:|---|---|---|---|
| 1 | Machine Downtime | Downtime Start Date (date-only field) | Calendar | Active |
| 2 | Material Usage | Usage Date | Calendar | Inactive |
| 3 | Production Costs | Cost Date | Calendar | Inactive |
| 4 | Production Operations | Start Date | Calendar | Inactive |
| 5 | Production Orders | Order Date | Calendar | Active |
| 6 | Quality Inspections | Inspection Date | Calendar | Inactive |

The active relationship between Machine Downtime and Calendar uses a date-only field derived from the downtime start date.

The relationship between Production Orders and Calendar uses the Order Date field.

The remaining date relationships are configured as inactive and can be activated selectively in specific analytical calculations when required.

---
## 5. Active and Inactive Relationships in Power BI

Power BI supports active and inactive relationships to control how filters propagate between connected tables.

An **active relationship** automatically propagates filters between tables according to the model configuration.

An **inactive relationship** remains available in the data model but does not automatically propagate filters. It can be activated within specific DAX calculations when required.

The F1 Operations Analytics model uses both configurations to manage multiple relationship paths and support different analytical requirements.

### 5.1 Relationship Summary

The complete Power BI data model contains 26 relationships.

| Relationship Category | Active | Inactive | Total |
|---|:---:|:---:|:---:|
| Shared SQL Server relationships | 14 | 4 | 18 |
| Additional Unit Cost relationships | 0 | 2 | 2 |
| Additional Calendar relationships | 2 | 4 | 6 |
| **Total** | **16** | **10** | **26** |

---

## 6. SQL Server and Power BI Relationship Differences

SQL Server and Power BI use relationships for different purposes.

SQL Server establishes the relational structure of the database through primary keys and foreign keys, maintaining referential integrity between operational tables.

Power BI uses relationships to organize data for analytical purposes, enabling filtering, calculations, and reporting.

Consequently, the Power BI model includes additional analytical relationships that do not exist as foreign key constraints in SQL Server.

The eight additional Power BI relationships consist of:

- Two relationships connecting Unit Cost fields.
- Six relationships connecting operational date fields to the Calendar table.

These additional configurations extend the analytical capabilities of the model without modifying the original SQL Server database structure.

---

## 7. Conclusion

The F1 Operations Analytics project uses a relational database containing 15 tables and 18 foreign key relationships.

The Power BI data model builds upon this database structure and incorporates eight additional analytical relationships, including unit cost connections and date-based relationships through the Calendar table.

The resulting model contains 26 relationships, with 16 active and 10 inactive configurations.

Together, these structures support the integration and analysis of financial, production, inventory, maintenance, purchasing, and quality-related information.
