USE [F1 Operations Analytics];
GO

-- =============================================
-- F1 OPERATIONS ANALYTICS
-- FOREIGN KEY RELATIONSHIP VALIDATION
-- =============================================

-- Display all foreign key relationships
SELECT
    fk.name AS ForeignKeyName,
    tp.name AS ParentTable,
    cp.name AS ParentColumn,
    tr.name AS ReferencedTable,
    cr.name AS ReferencedColumn
FROM sys.foreign_keys AS fk
INNER JOIN sys.foreign_key_columns AS fkc
    ON fk.object_id = fkc.constraint_object_id
INNER JOIN sys.tables AS tp
    ON fkc.parent_object_id = tp.object_id
INNER JOIN sys.columns AS cp
    ON fkc.parent_object_id = cp.object_id
    AND fkc.parent_column_id = cp.column_id
INNER JOIN sys.tables AS tr
    ON fkc.referenced_object_id = tr.object_id
INNER JOIN sys.columns AS cr
    ON fkc.referenced_object_id = cr.object_id
    AND fkc.referenced_column_id = cr.column_id
ORDER BY
    tp.name,
    fk.name;
GO

-- Count total foreign key relationships
SELECT
    COUNT(*) AS TotalForeignKeys
FROM sys.foreign_keys;
GO

-- Check for foreign keys that are disabled
SELECT
    name AS ForeignKeyName,
    OBJECT_NAME(parent_object_id) AS ParentTable,
    is_disabled AS IsDisabled
FROM sys.foreign_keys
WHERE is_disabled = 1;
GO
