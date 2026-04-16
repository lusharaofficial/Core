-- Product_Details table creation script
-- Version: 1.0
-- Date: 2025-08-08

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Product_Details]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Product_Details] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [Product_ID] INT NOT NULL,
        [Colour] VARCHAR(50) NULL,
        [Size] VARCHAR(20) NULL,
        [Cost_Price] DECIMAL(10,2) NOT NULL,
        [Selling_Price] DECIMAL(10,2) NOT NULL,
        [HSN_Number] VARCHAR(20) NULL,
        [Anti_Tarnish] BIT NOT NULL DEFAULT 0,
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,
        CONSTRAINT [FK_Product_Details_Products] FOREIGN KEY ([Product_ID]) 
            REFERENCES [dbo].[Products]([ID]),
        CONSTRAINT [CHK_Product_Details_Active] CHECK ([Active] IN (0, 1)),
        CONSTRAINT [CHK_Product_Details_Anti_Tarnish] CHECK ([Anti_Tarnish] IN (0, 1)),
        CONSTRAINT [CHK_Product_Details_Cost_Price] CHECK ([Cost_Price] >= 0),
        CONSTRAINT [CHK_Product_Details_Selling_Price] CHECK ([Selling_Price] >= 0),
        CONSTRAINT [CHK_Product_Details_Price_Logic] CHECK ([Selling_Price] >= [Cost_Price])
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_Product_Details_Product_ID] ON [dbo].[Product_Details]([Product_ID]);
    CREATE INDEX [IX_Product_Details_HSN_Number] ON [dbo].[Product_Details]([HSN_Number]);
    CREATE INDEX [IX_Product_Details_Colour_Size] ON [dbo].[Product_Details]([Colour], [Size]);
END
GO

-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores detailed product information including pricing and specifications',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Products table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'Product_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Color of the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'Colour';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Size of the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'Size';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Purchase/manufacturing cost of the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'Cost_Price';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Retail selling price of the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'Selling_Price';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Harmonized System Nomenclature number for the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'HSN_Number';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Whether the product has anti-tarnish treatment (0=no, 1=yes)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'Anti_Tarnish';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Details',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO
