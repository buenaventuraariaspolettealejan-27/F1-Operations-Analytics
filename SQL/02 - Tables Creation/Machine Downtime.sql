CREATE TABLE [dbo].[Machine Downtime] (
    [Downtime ID]          NCHAR (10)     NOT NULL,
    [Machine ID]           NCHAR (10)     NOT NULL,
    [Department ID]        NCHAR (10)     NOT NULL,
    [Downtime Start]       DATETIME       NOT NULL,
    [Downtime End]         DATETIME       NULL,
    [Downtime Duration]    AS             (case when [Downtime End] IS NULL then NULL else datediff(minute,[Downtime Start],[Downtime End])/(60.0) end),
    [Downtime Reason]      NVARCHAR (100) NOT NULL,
    [Maintenance Type]     NVARCHAR (50)  NOT NULL,
    [Downtime Description] NVARCHAR (MAX) NULL,
    CONSTRAINT [PK_Machine Downtime] PRIMARY KEY CLUSTERED ([Downtime ID] ASC),
    CONSTRAINT [FK_Machine Downtime_Departments] FOREIGN KEY ([Department ID]) REFERENCES [dbo].[Departments] ([Department ID]),
    CONSTRAINT [FK_Machine Downtime_Machines] FOREIGN KEY ([Machine ID]) REFERENCES [dbo].[Machines] ([Machine ID])
);


GO

