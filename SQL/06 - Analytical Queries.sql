USE [F1 Operations Analytics];
GO
-- 1. Production Performance Analysis
-- Compares planned and completed production quantities by department.

SELECT
    d.[Department ID],
    d.[Department Name],
    COUNT(po.[Production Order ID]) AS [Total Production Orders],
    SUM(po.[Planned Quantity]) AS [Total Planned Quantity],
    SUM(po.[Completed Quantity]) AS [Total Completed Quantity],
    SUM(po.[Planned Quantity]) - SUM(po.[Completed Quantity]) AS [Remaining Quantity],
    CAST(
        SUM(po.[Completed Quantity]) * 100.0 /
        NULLIF(SUM(po.[Planned Quantity]), 0)
        AS DECIMAL(10,2)
    ) AS [Production Completion Rate]
FROM [dbo].[Departments] AS d
LEFT JOIN [dbo].[Production Orders] AS po
    ON d.[Department ID] = po.[Department ID]
GROUP BY
    d.[Department ID],
    d.[Department Name]
ORDER BY
    [Production Completion Rate] DESC;
    -- 2. Cost & Budget Analysis
-- Compares department budgets against production costs.

WITH BudgetSummary AS (
    SELECT
        [Department ID],
        SUM([Budget Amount]) AS [Total Budget]
    FROM [dbo].[Department Budgets]
    GROUP BY [Department ID]
),
CostSummary AS (
    SELECT
        [Department ID],
        SUM([Labor Cost]) AS [Total Labor Cost],
        SUM([Machine Cost]) AS [Total Machine Cost],
        SUM([Overhead Cost]) AS [Total Overhead Cost],
        SUM([Total Production Cost]) AS [Total Production Cost]
    FROM [dbo].[Production Costs]
    GROUP BY [Department ID]
)
SELECT
    d.[Department ID],
    d.[Department Name],
    COALESCE(b.[Total Budget], 0) AS [Total Budget],
    COALESCE(c.[Total Labor Cost], 0) AS [Total Labor Cost],
    COALESCE(c.[Total Machine Cost], 0) AS [Total Machine Cost],
    COALESCE(c.[Total Overhead Cost], 0) AS [Total Overhead Cost],
    COALESCE(c.[Total Production Cost], 0) AS [Total Production Cost],
    COALESCE(b.[Total Budget], 0) -
        COALESCE(c.[Total Production Cost], 0) AS [Remaining Budget],
    CAST(
        COALESCE(c.[Total Production Cost], 0) * 100.0 /
        NULLIF(b.[Total Budget], 0)
        AS DECIMAL(10,2)
    ) AS [Budget Utilization Rate]
FROM [dbo].[Departments] AS d
LEFT JOIN BudgetSummary AS b
    ON d.[Department ID] = b.[Department ID]
LEFT JOIN CostSummary AS c
    ON d.[Department ID] = c.[Department ID]
ORDER BY [Budget Utilization Rate] DESC;
-- 3. Quality Performance Analysis
-- Evaluates inspection results by department.

SELECT
    d.[Department ID],
    d.[Department Name],
    COUNT(qi.[Inspection ID]) AS [Total Inspections],
    SUM(qi.[Quantity Inspected]) AS [Total Quantity Inspected],
    SUM(qi.[Quantity Passed]) AS [Total Quantity Passed],
    SUM(qi.[Quantity Failed]) AS [Total Quantity Failed],
    CAST(
        SUM(qi.[Quantity Passed]) * 100.0 /
        NULLIF(SUM(qi.[Quantity Inspected]), 0)
        AS DECIMAL(10,2)
    ) AS [Quality Pass Rate]
FROM [dbo].[Departments] AS d
LEFT JOIN [dbo].[Production Orders] AS po
    ON d.[Department ID] = po.[Department ID]
LEFT JOIN [dbo].[Quality Inspections] AS qi
    ON po.[Production Order ID] = qi.[Production Order ID]
GROUP BY
    d.[Department ID],
    d.[Department Name]
ORDER BY
    [Quality Pass Rate] DESC;
    -- 4. Inventory & Material Usage Analysis
-- Analyzes material consumption and costs by department.

SELECT
    d.[Department ID],
    d.[Department Name],
    COUNT(mu.[Material Usage ID]) AS [Total Usage Records],
    SUM(mu.[Quantity Used]) AS [Total Quantity Used],
    SUM(mu.[Total Material Cost]) AS [Total Material Cost],
    CAST(
        AVG(mu.[Unit Cost]) AS DECIMAL(10,2)
    ) AS [Average Unit Cost]
FROM [dbo].[Departments] AS d
LEFT JOIN [dbo].[Production Orders] AS po
    ON d.[Department ID] = po.[Department ID]
LEFT JOIN [dbo].[Material Usage] AS mu
    ON po.[Production Order ID] = mu.[Production Order ID]
GROUP BY
    d.[Department ID],
    d.[Department Name]
ORDER BY
    [Total Material Cost] DESC;
    -- 5. Operational Efficiency Analysis
-- Analyzes operating hours and machine downtime by department.

WITH OperationSummary AS (
    SELECT
        m.[Department ID],
        SUM(po.[Actual Hours]) AS [Total Operating Hours]
    FROM [dbo].[Production Operations] AS po
    INNER JOIN [dbo].[Machines] AS m
        ON po.[Machine ID] = m.[Machine ID]
    GROUP BY m.[Department ID]
),
DowntimeSummary AS (
    SELECT
        [Department ID],
        SUM([Downtime Duration]) AS [Total Downtime Hours]
    FROM [dbo].[Machine Downtime]
    GROUP BY [Department ID]
)
SELECT
    d.[Department ID],
    d.[Department Name],
    COALESCE(o.[Total Operating Hours], 0) AS [Total Operating Hours],
    COALESCE(dt.[Total Downtime Hours], 0) AS [Total Downtime Hours],
    CAST(
        COALESCE(dt.[Total Downtime Hours], 0) * 100.0 /
        NULLIF(
            COALESCE(o.[Total Operating Hours], 0) +
            COALESCE(dt.[Total Downtime Hours], 0),
            0
        )
        AS DECIMAL(10,2)
    ) AS [Downtime Rate]
FROM [dbo].[Departments] AS d
LEFT JOIN OperationSummary AS o
    ON d.[Department ID] = o.[Department ID]
LEFT JOIN DowntimeSummary AS dt
    ON d.[Department ID] = dt.[Department ID]
ORDER BY
    [Total Downtime Hours] DESC;