CREATE TABLE [dbo].[Suppliers] (
    [Supplier ID]       NCHAR (10)    NOT NULL,
    [Supplier Name]     NVARCHAR (50) NOT NULL,
    [Supplier Country]  NVARCHAR (50) NOT NULL,
    [Supplier Category] NVARCHAR (50) NOT NULL,
    [Contact Email]     NVARCHAR (50) NULL,
    [Is Active]         BIT           NOT NULL,
    CONSTRAINT [PK_Suppliers] PRIMARY KEY CLUSTERED ([Supplier ID] ASC)
);


GO

