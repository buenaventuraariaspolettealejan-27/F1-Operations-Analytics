CREATE TABLE [dbo].[Components] (
    [Component ID]             NCHAR (10)     NOT NULL,
    [Component Name]           NVARCHAR (50)  NOT NULL,
    [Component Category]       NVARCHAR (50)  NOT NULL,
    [Component Description]    NVARCHAR (MAX) NULL,
    [Standard Production Time] REAL           NOT NULL,
    [Is Active]                BIT            NOT NULL,
    CONSTRAINT [PK_Components] PRIMARY KEY CLUSTERED ([Component ID] ASC)
);


GO

