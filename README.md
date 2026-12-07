# F1-Operations-Analytics
A data analytics project focused on Formula 1 operations, production performance, cost control and financial analysis.

## 1. Project Overview

F1 Operations Analytics is an independent data analytics project designed to explore production operations, cost control, and operational performance within a simulated Formula One manufacturing environment.

The project follows an end-to-end data analytics workflow, from relational database design and data management to financial analysis, data modeling, KPI development, and interactive dashboard reporting.

Using a structured dataset, the project examines how operational and financial information can be transformed into meaningful insights to support monitoring, performance evaluation, and data-driven decision-making.

All data used in this project are simulated and created exclusively for educational and portfolio purposes.

## 2. Project Objectives

The main objective of this project is to develop an integrated data analytics solution for monitoring production operations and evaluating financial and operational performance in a simulated Formula One manufacturing environment.

Specific objectives include:

- Design and implement a relational database to organize production, inventory, purchasing, quality, and cost-related information.
- Establish data integrity through primary keys, foreign keys, constraints, and relationship validation.
- Use SQL queries to retrieve, validate, and analyze operational and financial data.
- Integrate SQL Server with Excel to develop a structured data model using Power Query and Power Pivot.
- Develop financial and operational KPIs using DAX.
- Build interactive Power BI dashboards to monitor budgets, production performance, quality, machine downtime, and material usage.
- Identify relevant findings and propose data-driven recommendations to support operational and financial decision-making.

- ## 3. Project Scope

The project focuses on four operational departments within a simulated Formula One manufacturing environment:

- Composite Laminating
- Rapid Prototyping
- Machining
- Fitting and Assembly

The analytical scope covers the following areas:

- Production orders and manufacturing operations.
- Components, materials, and material usage.
- Inventory transactions and stock movements.
- Suppliers and purchasing activities.
- Quality inspections and production outcomes.
- Machine downtime and operational availability.
- Production costs and departmental budgets.

The database consists of 15 interconnected tables designed to represent the main operational and financial processes included in the project.

The dataset was intentionally developed with a limited number of records and illustrative financial values. This controlled scope made it possible to validate database relationships, data integrity, analytical calculations, and reporting consistency while developing the solution.

The project covers data organization, analysis, visualization, and recommendations. It does not represent a complete enterprise resource planning (ERP) implementation.

## 4. Tools & Technologies

The project was developed using a combination of database management, data integration, analytical modeling, and business intelligence tools.

**Microsoft SQL Server 2025 Developer:** Used to design and manage the relational database, including table structures, data insertion, primary and foreign keys, and data validation.

**SQL Server Management Studio (SSMS) 22:** Used as the primary interface for database development, relationship management, and SQL queries.

**Microsoft Excel:** Used to connect to SQL Server, organize data, and develop the analytical data model.

**Power Query:** Used for data connection, extraction, and transformation.

**Power Pivot:** Used to manage tables and relationships within the Excel data model.

**Data Analysis Expressions (DAX):** Used to create financial and operational measures for performance evaluation.

**Microsoft Power BI:** Used to develop interactive dashboards and visualize financial and operational KPIs.

**GitHub and Markdown:** Used to document, organize, and publish the project as part of a professional portfolio.

## 5. Database Architecture

The project uses a relational database developed in Microsoft SQL Server, consisting of 15 interconnected tables.

The database was designed to organize operational and financial information across different areas of the simulated manufacturing environment.

The main entities include:

- Departments
- Components
- Materials
- Suppliers
- Machines
- Production Orders
- Production Operations
- Material Usage
- Inventory Transactions
- Purchase Orders
- Purchase Order Lines
- Quality Inspections
- Machine Downtime
- Production Costs
- Department Budgets

The database structure uses primary keys and foreign keys to establish relationships between entities and maintain referential integrity.

A total of 18 foreign key relationships were implemented to connect the main operational and financial processes.

The database was subsequently integrated into Microsoft Excel and Power BI, where the data model was organized to support analytical reporting and KPI development.

## 6. Data Analysis & KPIs

The analytical component of the project focuses on evaluating financial and operational performance through SQL queries, data modeling, and DAX measures.

Financial analysis includes:

- Total Production Cost
- Total Labor Cost
- Total Machine Cost
- Total Overhead Cost
- Total Department Budget
- Budget Variance
- Total Material Usage Cost

Operational analysis includes:

- Production Completion Rate
- Quality Pass Rate
- Total Machine Downtime Hours
- Production performance by department
- Material usage by category
- Production order status

The KPIs were developed to provide a consolidated view of financial resource allocation, production progress, quality performance, and operational efficiency.

The analytical model also incorporates a calendar table and department and date filters to support time-based and departmental analysis.

## 7. Power BI Dashboard

An interactive dashboard was developed in Microsoft Power BI to provide an overview of financial and operational performance across the four departments.

The dashboard includes seven visualizations covering the following areas:

- Department Budget versus Production Cost.
- Production Completion by Department.
- Quality Performance by Department.
- Machine Downtime by Machine.
- Material Usage Cost by Material.
- Production Cost Breakdown.
- Production Orders Overview.

The report also includes KPI cards displaying key financial and operational indicators, as well as department and date slicers that allow users to explore the information interactively.

The dashboard is organized into two main views:

**Operations Dashboard:** Focuses on production performance, quality, machine downtime, material usage, and production orders.

**KPI Overview:** Presents consolidated financial and operational indicators, together with a departmental budget summary.

The Power BI report is available in both interactive PBIX format and static PDF format.

## 8. Project Screenshots

The following screenshots provide visual evidence of the project’s dashboard, analytical results, database structure, and data models.

### KPI Overview
![KPI Overview](Images/KPI%20Overview.jpeg)
### Operations Dashboard
![Operations Dashboard](Images/Operations%20Dashboard.jpeg)
### Operational Analysis
![Operational Analysis](Images/Operational%20Analysis.jpeg)
### SQL Database Structure
![SQL Database Structure](Images/SQL%20Database%20Structure.jpeg)
### Excel Data Model
![Excel Data Model](Images/Excel%20Data%20Model.jpeg)
### Power BI Data Model
![Power BI Data Model](Images/PowerBI%20Data%20Model.jpeg)
## 9. Key Findings

The analysis of the simulated dataset produced the following financial and operational results:

**Financial Performance**

- Total Department Budget: £79,000.00
- Total Production Cost: £4,650.00
- Total Labor Cost: £2,950.00
- Total Machine Cost: £1,130.00
- Total Overhead Cost: £570.00
- Budget to Production Cost Difference: £74,350.00
- Total Material Usage Cost: £4,680.00

**Operational Performance**

- Production Completion Rate: 68.63%
- Quality Pass Rate: 91.43%
- Total Machine Downtime: 15 hours.

**Departmental Performance**

- Composite Laminating achieved a production completion rate of 91.43%.
- Rapid Prototyping achieved a production completion rate of 66.67%.
- Machining achieved a production completion rate of 54.55%.
- Fitting and Assembly had no production orders recorded in the dataset.

**Main Observations**

The results show differences in production completion across departments. Composite Laminating achieved the highest completion rate among departments with recorded production orders.

Machining presented the lowest completion rate among departments with production activity, indicating an area that deserves further investigation.

The overall quality pass rate was 91.43%, while recorded machine downtime reached 15 hours.

The financial analysis identified a £74,350 difference between the allocated departmental budget and recorded production cost. This highlights the importance of monitoring budget allocation, production expenditure, and operational performance together.

These findings are based on the simulated dataset and should be interpreted within the scope and limitations of the project.

## 10. Recommendations

Based on the financial and operational analysis, the following recommendations are proposed:

**1. Review Production Performance**

Investigate the differences in production completion rates across departments, particularly in Machining, to identify potential operational bottlenecks and opportunities for improvement.

**2. Monitor Quality Performance**

Continue monitoring quality inspection results and investigate the causes of rejected components to identify opportunities to reduce production failures and improve quality control.

**3. Analyze Machine Downtime**

Review machine downtime records to identify recurring interruptions and evaluate opportunities to improve equipment availability and maintenance planning.

**4. Strengthen Budget Monitoring**

Establish regular comparisons between allocated departmental budgets and recorded production costs to improve financial visibility and support resource allocation decisions.

**5. Improve Data Collection**

Expand the dataset with additional production records, historical information, and more detailed operational variables to support more comprehensive analysis.

**6. Integrate Financial and Operational Analysis**

Continue developing integrated reporting practices that connect production performance, material usage, quality, and financial indicators to support more informed decision-making.

These recommendations represent analytical proposals based on the simulated dataset and have not been implemented or tested in a real manufacturing environment.

## 11. Project Structure

The repository is organized into directories that separate the project’s database scripts, Excel data model, Power BI dashboard, technical documentation, analytical reports, and visual evidence.

The repository structure consists of:

- SQL: Database setup, table creation, data insertion, relationship definitions, data validation, and analytical queries.
- Excel: Workbook containing the integrated data model and table relationships.
- PowerBI: Interactive dashboard (.pbix) and PDF export.
- Documentation: Technical documentation describing the project’s database, data model, and analytical methodology.
- Reports: Operations analysis report presenting the project’s results, key findings, and recommendations.
- Images: Screenshots of the dashboard, analytical results, database structure, and data models.

This organization keeps the project files structured and makes the development process, analytical workflow, and final deliverables easy to navigate.

## 12. Limitations

This project was developed using a simulated dataset created exclusively for educational and portfolio purposes. Therefore, the results should not be interpreted as actual Formula One team performance or industry benchmarks.

The main limitations include:

- **Simulated Data:** All operational and financial records are illustrative and do not represent information from real Formula One teams or manufacturing organizations.
- **Limited Dataset Size:** The database contains a controlled number of records, which limits the depth of historical analysis and the identification of long-term operational trends.
- **Illustrative Financial Values:** Budgets, production costs, and other financial figures were created for analytical demonstration and do not reflect actual industry costs.
- **Operational Coverage:** The project represents selected manufacturing and operational processes rather than the complete complexity of a real motorsport organization.
- **Analytical Scope:** The findings and recommendations are based on the available dataset and would require additional information and validation before being applied in a real operational environment.

Despite these limitations, the project demonstrates an end-to-end analytical workflow involving relational database design, data integration, financial and operational analysis, KPI development, and interactive reporting.
