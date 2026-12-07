CREATE TABLE [dbo].[Departments] (
    [Department ID]          NCHAR (10)     NOT NULL,
    [Department Name]        NVARCHAR (50)  NOT NULL,
    [Department Description] NVARCHAR (MAX) NULL,
    [Is Active]              BIT            NOT NULL,
    CONSTRAINT [PK_Departments] PRIMARY KEY CLUSTERED ([Department ID] ASC)
);


GO

