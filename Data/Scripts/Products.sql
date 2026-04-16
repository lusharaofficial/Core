-- Products table creation script
-- Version: 1.1
-- Date: 2026-04-16

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (
    SELECT * 
    FROM sys.objects 
    WHERE object_id = OBJECT_ID(N'[dbo].[Products]') 
    AND type IN (N'U')
)
BEGIN
    CREATE TABLE [dbo].[Products] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [Collection_ID] INT NOT NULL,
        [Name] VARCHAR(100) NOT NULL,
        [Price] DECIMAL(10,2) NOT NULL,
        [Stocked_On] DATETIME NOT NULL DEFAULT GETDATE(),
        [Inventory] INT NOT NULL DEFAULT 0,
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,

        CONSTRAINT [FK_Products_Collections]
            FOREIGN KEY ([Collection_ID])
            REFERENCES [dbo].[Collections]([ID]),

        CONSTRAINT [CHK_Products_Active] CHECK ([Active] IN (0, 1)),
        CONSTRAINT [CHK_Products_Price] CHECK ([Price] >= 0),
        CONSTRAINT [CHK_Products_Inventory] CHECK ([Inventory] >= 0)
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_Products_Name] 
        ON [dbo].[Products]([Name]);

    CREATE INDEX [IX_Products_Price] 
        ON [dbo].[Products]([Price]);

    CREATE INDEX [IX_Products_Stocked_On] 
        ON [dbo].[Products]([Stocked_On]);

    CREATE INDEX [IX_Products_Collection_ID] 
        ON [dbo].[Products]([Collection_ID]);
END
GO


-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores product information including pricing and inventory',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Products';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Products',
    @level2type = N'COLUMN', @level2name = 'ID';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Collections table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Products',
    @level2type = N'COLUMN', @level2name = 'Collection_ID';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Name of the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Products',
    @level2type = N'COLUMN', @level2name = 'Name';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Current price of the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Products',
    @level2type = N'COLUMN', @level2name = 'Price';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Date when the product was added to inventory',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Products',
    @level2type = N'COLUMN', @level2name = 'Stocked_On';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Current quantity in stock',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Products',
    @level2type = N'COLUMN', @level2name = 'Inventory';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Products',
    @level2type = N'COLUMN', @level2name = 'Active';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Products',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Products',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO