USE [F1 Operations Analytics];
GO

-- =============================================
-- F1 OPERATIONS ANALYTICS
-- DATA VALIDATION
-- =============================================

-- 1. ROW COUNT BY TABLE

SELECT
    s.name AS SchemaName,
    t.name AS TableName,
    SUM(ps.row_count) AS TotalRecords
FROM sys.tables AS t
INNER JOIN sys.schemas AS s
    ON t.schema_id = s.schema_id
INNER JOIN sys.dm_db_partition_stats AS ps
    ON t.object_id = ps.object_id
WHERE ps.index_id IN (0, 1)
GROUP BY
    s.name,
    t.name
ORDER BY
    t.name;
GO

-- 2. FOREIGN KEY VALIDATION

SELECT
    name AS ForeignKeyName,
    OBJECT_NAME(parent_object_id) AS ParentTable,
    is_disabled AS IsDisabled,
    is_not_trusted AS IsNotTrusted
FROM sys.foreign_keys
WHERE is_disabled = 1
   OR is_not_trusted = 1;
GO

-- 3. CHECK CONSTRAINT VALIDATION

SELECT
    name AS ConstraintName,
    OBJECT_NAME(parent_object_id) AS TableName,
    is_disabled AS IsDisabled,
    is_not_trusted AS IsNotTrusted
FROM sys.check_constraints
WHERE is_disabled = 1
   OR is_not_trusted = 1;
GO
-- =============================================
-- 4. PRODUCTION ORDER VALIDATION
-- =============================================

-- Check production quantities

SELECT
    [Production Order ID],
    [Planned Quantity],
    [Completed Quantity],
    [Order Status]
FROM [dbo].[Production Orders]
WHERE [Planned Quantity] IS NULL
   OR [Completed Quantity] IS NULL
   OR [Planned Quantity] < 0
   OR [Completed Quantity] < 0
   OR [Completed Quantity] > [Planned Quantity];
GO

-- Check production order status

SELECT
    [Production Order ID],
    [Order Status]
FROM [dbo].[Production Orders]
WHERE [Order Status] IS NULL
   OR [Order Status] NOT IN
      ('Completed', 'In Progress', 'Pending');
GO
-- =============================================
-- 5. PRODUCTION OPERATIONS VALIDATION
-- =============================================

-- Check actual production hours

SELECT
    [Operation ID],
    [Actual Hours]
FROM [dbo].[Production Operations]
WHERE [Actual Hours] IS NULL
   OR [Actual Hours] < 0;
GO

-- Check operation dates

SELECT
    [Operation ID],
    [Start Date],
    [End Date]
FROM [dbo].[Production Operations]
WHERE [Start Date] IS NULL
   OR ([End Date] IS NOT NULL AND [End Date] < [Start Date]);
GO

-- Check operation status

SELECT
    [Operation ID],
    [Operation Status]
FROM [dbo].[Production Operations]
WHERE [Operation Status] IS NULL;
GO
-- =============================================
-- 6. PRODUCTION COSTS VALIDATION
-- =============================================

-- Check for missing or negative cost values

SELECT
    [Production Cost ID],
    [Labor Cost],
    [Machine Cost],
    [Overhead Cost],
    [Total Production Cost]
FROM [dbo].[Production Costs]
WHERE [Labor Cost] IS NULL
   OR [Machine Cost] IS NULL
   OR [Overhead Cost] IS NULL
   OR [Total Production Cost] IS NULL
   OR [Labor Cost] < 0
   OR [Machine Cost] < 0
   OR [Overhead Cost] < 0
   OR [Total Production Cost] < 0;
GO

-- Check total production cost calculation

SELECT
    [Production Cost ID],
    [Total Production Cost],
    ([Labor Cost] + [Machine Cost] + [Overhead Cost])
        AS [Calculated Total]
FROM [dbo].[Production Costs]
WHERE ABS(
    [Total Production Cost] -
    ([Labor Cost] + [Machine Cost] + [Overhead Cost])
) > 0.01;
GO
-- =============================================
-- 7. QUALITY INSPECTIONS VALIDATION
-- =============================================

-- Check inspection quantities

SELECT
    [Inspection ID],
    [Quantity Inspected],
    [Quantity Passed],
    [Quantity Failed]
FROM [dbo].[Quality Inspections]
WHERE [Quantity Inspected] IS NULL
   OR [Quantity Passed] IS NULL
   OR [Quantity Failed] IS NULL
   OR [Quantity Inspected] < 0
   OR [Quantity Passed] < 0
   OR [Quantity Failed] < 0;
GO

-- Check inspection quantity consistency

SELECT
    [Inspection ID],
    [Quantity Inspected],
    [Quantity Passed],
    [Quantity Failed]
FROM [dbo].[Quality Inspections]
WHERE [Quantity Inspected] <>
      ([Quantity Passed] + [Quantity Failed]);
GO

-- Check inspection status

SELECT
    [Inspection ID],
    [Inspection Status]
FROM [dbo].[Quality Inspections]
WHERE [Inspection Status] IS NULL;
GO
-- =============================================
-- 8. MATERIAL USAGE VALIDATION
-- =============================================

-- Check for missing or negative values

SELECT
    [Material Usage ID],
    [Quantity Used],
    [Unit Cost],
    [Total Material Cost]
FROM [dbo].[Material Usage]
WHERE [Quantity Used] IS NULL
   OR [Unit Cost] IS NULL
   OR [Total Material Cost] IS NULL
   OR [Quantity Used] < 0
   OR [Unit Cost] < 0
   OR [Total Material Cost] < 0;
GO

-- Check total material cost calculation

SELECT
    [Material Usage ID],
    [Quantity Used],
    [Unit Cost],
    [Total Material Cost],
    ([Quantity Used] * [Unit Cost]) AS [Calculated Total]
FROM [dbo].[Material Usage]
WHERE ABS(
    [Total Material Cost] -
    ([Quantity Used] * [Unit Cost])
) > 0.01;
GO

-- Check usage dates

SELECT
    [Material Usage ID],
    [Usage Date]
FROM [dbo].[Material Usage]
WHERE [Usage Date] IS NULL;
GO
-- =============================================
-- 9. INVENTORY TRANSACTIONS VALIDATION
-- =============================================

-- Check missing or negative quantities and costs

SELECT
    [Transaction ID],
    [Quantity],
    [Unit Cost]
FROM [dbo].[Inventory Transactions]
WHERE [Quantity] IS NULL
   OR [Unit Cost] IS NULL
   OR [Quantity] < 0
   OR [Unit Cost] < 0;
GO

-- Check missing transaction dates

SELECT
    [Transaction ID],
    [Transaction Date]
FROM [dbo].[Inventory Transactions]
WHERE [Transaction Date] IS NULL;
GO

-- Check missing transaction types

SELECT
    [Transaction ID],
    [Transaction Type]
FROM [dbo].[Inventory Transactions]
WHERE [Transaction Type] IS NULL
   OR LTRIM(RTRIM([Transaction Type])) = '';
GO