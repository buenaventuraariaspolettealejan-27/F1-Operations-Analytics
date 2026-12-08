# DAX Measures Documentation

## 1. Overview

This document describes the DAX (Data Analysis Expressions) measures developed for the F1 Operations Analytics project.

These measures are implemented in Power BI to calculate financial and operational performance indicators.

They support the analysis of production costs, departmental budgets, material consumption, production progress, quality performance, and machine downtime.

## 2. Purpose of DAX Measures

The DAX measures provide dynamic calculations that respond to report filters and user selections.

They are designed to:

- Monitor production-related expenses.
- Compare allocated budgets against actual production costs.
- Analyze material usage costs.
- Evaluate production completion.
- Measure quality inspection performance.
- Monitor machine downtime.
- Support department-level financial and operational analysis.

---

## 3. Financial Measures

Financial measures are used to monitor expenses, analyze cost distribution, and evaluate budget performance.

### 3.1 Budget Measures

#### 3.1.1 Budget Variance GBP

**Source Table:** Department Budgets

**Related Tables:** Departments, Production Costs

**Unit:** GBP (£)

**DAX Formula:**

    Budget Variance GBP =
    [Total Budget GBP] -
    CALCULATE(
        [Total Production Cost GBP],
        USERELATIONSHIP(
            Departments[Department ID],
            'Production Costs'[Department ID]
        )
    )

**Description:**

Calculates the difference between the allocated departmental budget and the actual production cost.

The CALCULATE function modifies the evaluation context, while USERELATIONSHIP activates the existing relationship between Departments and Production Costs for the calculation.

A positive result indicates that the allocated budget exceeds the production cost.

#### 3.1.2 Total Budget GBP

**Source Table:** Department Budgets

**Source Column:** Budget Amount

**Unit:** GBP (£)

**DAX Formula:**

    Total Budget GBP =
    SUM('Department Budgets'[Budget Amount])

**Description:**

Calculates the total budget allocated to the departments by summing the values in the Budget Amount column.

---
### 3.2 Production Cost Measures

These measures analyze production expenses and provide a breakdown of the main cost components.

#### 3.2.1 Production Cost by Department GBP

**Source Table:** Production Costs

**Related Tables:** Departments

**Unit:** GBP (£)

**DAX Formula:**

    Production Cost by Department GBP =
    CALCULATE(
        [Total Production Cost GBP],
        USERELATIONSHIP(
            Departments[Department ID],
            'Production Costs'[Department ID]
        )
    )

**Description:**

Calculates the total production cost associated with each department.

The CALCULATE function modifies the filter context, while USERELATIONSHIP activates the existing relationship between Departments and Production Costs for this calculation.

#### 3.2.2 Total Labor Cost GBP

**Source Table:** Production Costs

**Source Column:** Labor Cost

**Unit:** GBP (£)

**DAX Formula:**

    Total Labor Cost GBP =
    SUM('Production Costs'[Labor Cost])

**Description:**

Calculates the total labor cost by summing the values recorded in the Labor Cost column.

#### 3.2.3 Total Machine Cost GBP

**Source Table:** Production Costs

**Source Column:** Machine Cost

**Unit:** GBP (£)

**DAX Formula:**

    Total Machine Cost GBP =
    SUM('Production Costs'[Machine Cost])

**Description:**

Calculates the total machine-related cost by summing the values recorded in the Machine Cost column.

#### 3.2.4 Total Overhead Cost GBP

**Source Table:** Production Costs

**Source Column:** Overhead Cost

**Unit:** GBP (£)

**DAX Formula:**

    Total Overhead Cost GBP =
    SUM('Production Costs'[Overhead Cost])

**Description:**

Calculates the total overhead expenses by summing the values recorded in the Overhead Cost column.

#### 3.2.5 Total Production Cost GBP

**Source Table:** Production Costs

**Source Column:** Total Production Cost

**Unit:** GBP (£)

**DAX Formula:**

    Total Production Cost GBP =
    SUM('Production Costs'[Total Production Cost])

**Description:**

Calculates the overall production cost by summing the values recorded in the Total Production Cost column.

---

### 3.3 Material Usage Cost Measure

This measure evaluates the expenses associated with materials consumed during production.

#### 3.3.1 Total Material Usage Cost GBP

**Source Table:** Material Usage

**Source Column:** Total Material Cost

**Unit:** GBP (£)

**DAX Formula:**

    Total Material Usage Cost GBP =
    SUM('Material Usage'[Total Material Cost])

**Description:**

Calculates the total cost of materials used in production by summing the values recorded in the Total Material Cost column.

---
## 4. Operational Measures

Operational measures evaluate production performance, machine availability, and quality inspection results.

### 4.1 Machine Downtime Measure

This measure monitors the total duration of machine downtime.

#### 4.1.1 Total Downtime Hours

**Source Table:** Machine Downtime

**Source Column:** Downtime Duration

**Unit:** Hours

**DAX Formula:**

    Total Downtime Hours =
    SUM('Machine Downtime'[Downtime Duration])

**Description:**

Calculates the total machine downtime by summing the values recorded in the Downtime Duration column.

This measure helps monitor machine availability and identify the impact of downtime on production operations.

### 4.2 Production Performance Measure

This measure evaluates the progress of production orders by comparing completed quantities against planned quantities.

#### 4.2.1 Production Completion Rate

**Source Table:** Production Orders

**Source Columns:** Completed Quantity, Planned Quantity

**Unit:** Percentage (%)

**DAX Formula:**

    Production Completion Rate =
    DIVIDE(
        SUM('Production Orders'[Completed Quantity]),
        SUM('Production Orders'[Planned Quantity]),
        0
    )

**Description:**

Calculates the production completion rate by dividing the total completed quantity by the total planned quantity.

The DIVIDE function performs the division safely and returns 0 when the denominator is zero.

The result indicates the proportion of planned production that has been completed.

### 4.3 Quality Performance Measure

This measure evaluates the percentage of inspected items that meet the required quality standards.

#### 4.3.1 Quality Pass Rate

**Source Table:** Quality Inspections

**Source Columns:** Quality Passed, Quality Inspected

**Unit:** Percentage (%)

**DAX Formula:**

    Quality Pass Rate =
    DIVIDE(
        SUM('Quality Inspections'[Quality Passed]),
        SUM('Quality Inspections'[Quality Inspected]),
        0
    )

**Description:**

Calculates the quality pass rate by dividing the total number of items that passed inspection by the total number of inspected items.

The DIVIDE function returns 0 when the denominator is zero.

The result indicates the proportion of inspected items that meet the established quality requirements.

---

## 5. DAX Measures Summary

The following table summarizes the 11 DAX measures implemented in the F1 Operations Analytics project.

| No. | Measure Name | Source Table | Unit |
|---|---|---|---|
| 1 | Budget Variance GBP | Department Budgets | GBP (£) |
| 2 | Total Budget GBP | Department Budgets | GBP (£) |
| 3 | Total Downtime Hours | Machine Downtime | Hours |
| 4 | Total Material Usage Cost GBP | Material Usage | GBP (£) |
| 5 | Production Cost by Department GBP | Production Costs | GBP (£) |
| 6 | Total Labor Cost GBP | Production Costs | GBP (£) |
| 7 | Total Machine Cost GBP | Production Costs | GBP (£) |
| 8 | Total Overhead Cost GBP | Production Costs | GBP (£) |
| 9 | Total Production Cost GBP | Production Costs | GBP (£) |
| 10 | Production Completion Rate | Production Orders | Percentage (%) |
| 11 | Quality Pass Rate | Quality Inspections | Percentage (%) |

---

## 6. Formatting and Units

The measures use the following formatting conventions in Power BI:

| Measure Category | Display Format |
|---|---|
| Financial Measures | GBP (£), with two decimal places |
| Production Completion Rate | Percentage (%) |
| Quality Pass Rate | Percentage (%) |
| Total Downtime Hours | Hours |

Financial measures are formatted in British pounds sterling (GBP) to maintain consistency throughout the project.

Percentage measures are displayed as percentages to make production and quality performance easier to interpret.

Downtime is expressed in hours to support the analysis of machine availability.

---

## 7. Conclusion

The DAX measures developed for F1 Operations Analytics provide a consistent framework for evaluating financial and operational performance.

They allow users to monitor departmental budgets, analyze production expenses, evaluate material usage, measure production progress, assess quality results, and track machine downtime.

Together, these measures support the Power BI dashboard and provide relevant indicators for identifying performance trends and supporting data-driven decisions.
