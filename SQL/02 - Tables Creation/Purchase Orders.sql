CREATE TABLE [dbo].[Purchase Orders] (
    [Purchase Order ID]      NCHAR (10)    NOT NULL,
    [Supplier ID]            NCHAR (10)    NOT NULL,
    [Order Date]             DATE          NOT NULL,
    [Expected Delivery Date] DATE          NOT NULL,
    [Actual Delivery Date]   DATE          NULL,
    [Purchase Order Status]  NVARCHAR (50) NOT NULL,
    [Total Order Cost]       MONEY         NOT NULL,
    CONSTRAINT [PK_Purchase Orders] PRIMARY KEY CLUSTERED ([Purchase Order ID] ASC),
    CONSTRAINT [FK_Purchase Orders_Suppliers] FOREIGN KEY ([Supplier ID]) REFERENCES [dbo].[Suppliers] ([Supplier ID])
);


GO

