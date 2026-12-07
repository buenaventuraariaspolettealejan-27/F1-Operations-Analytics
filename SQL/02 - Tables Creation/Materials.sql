CREATE TABLE [dbo].[Materials] (
    [Material ID]       NCHAR (10)    NOT NULL,
    [Material name]     NVARCHAR (50) NOT NULL,
    [Material Category] NVARCHAR (50) NOT NULL,
    [Unit Of Measure]   NVARCHAR (50) NOT NULL,
    [Unit Cost]         MONEY         NOT NULL,
    [Is Active]         BIT           NOT NULL,
    CONSTRAINT [PK_Materials] PRIMARY KEY CLUSTERED ([Material ID] ASC)
);


GO

