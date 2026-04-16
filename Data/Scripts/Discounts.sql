-- Discounts table creation script
-- Version: 1.0
-- Date: 2025-08-08

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Discounts]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Discounts] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [Code] VARCHAR(50) NOT NULL,
        [Start_Date] DATE NOT NULL,
        [End_Date] DATE NOT NULL,
        [Orders_Placed] INT NOT NULL DEFAULT 0,
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,
        CONSTRAINT [UQ_Discounts_Code] UNIQUE ([Code]),
        CONSTRAINT [CHK_Discounts_Active] CHECK ([Active] IN (0, 1)),
        CONSTRAINT [CHK_Discounts_Dates] CHECK ([End_Date] >= [Start_Date]),
        CONSTRAINT [CHK_Discounts_Orders_Placed] CHECK ([Orders_Placed] >= 0)
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_Discounts_Code] ON [dbo].[Discounts]([Code]);
    CREATE INDEX [IX_Discounts_Date_Range] ON [dbo].[Discounts]([Start_Date], [End_Date]) 
        INCLUDE ([Code], [Active], [Orders_Placed]);
    CREATE INDEX [IX_Discounts_Active_Dates] ON [dbo].[Discounts]([Active], [Start_Date], [End_Date]) 
        INCLUDE ([Code]);
END
GO

-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores discount codes and their usage information',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Discounts';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Discounts',
    @level2type = N'COLUMN', @level2name = 'ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Unique discount code',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Discounts',
    @level2type = N'COLUMN', @level2name = 'Code';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Date when discount becomes valid',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Discounts',
    @level2type = N'COLUMN', @level2name = 'Start_Date';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Date when discount expires',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Discounts',
    @level2type = N'COLUMN', @level2name = 'End_Date';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Number of orders placed using this discount code',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Discounts',
    @level2type = N'COLUMN', @level2name = 'Orders_Placed';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Discounts',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Discounts',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Discounts',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO

-- Helper view to identify active and valid discounts
CREATE OR ALTER VIEW [dbo].[ValidDiscounts]
AS
SELECT 
    [ID],
    [Code],
    [Start_Date],
    [End_Date],
    [Orders_Placed]
FROM [dbo].[Discounts]
WHERE 
    [Active] = 1 
    AND GETDATE() BETWEEN [Start_Date] AND [End_Date];
GO
