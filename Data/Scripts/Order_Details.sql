-- Order_Details table creation script
-- Version: 1.0
-- Date: 2025-08-08

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Order_Details]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Order_Details] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [Order_ID] INT NOT NULL,  -- Will be foreign key to Orders table
        [Product_ID] INT NOT NULL,  -- Will be foreign key to Products table
        [Delivery_Date] DATE NULL,
        [Del_Address_ID] INT NOT NULL,  -- Will be foreign key to Delivery_Address table
        [Ordered_On] DATETIME NOT NULL DEFAULT GETDATE(),
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,
        CONSTRAINT [FK_Order_Details_Orders] FOREIGN KEY ([Order_ID])
            REFERENCES [dbo].[Orders]([ID]),
        CONSTRAINT [FK_Order_Details_Products] FOREIGN KEY ([Product_ID])
            REFERENCES [dbo].[Products]([ID]),
        CONSTRAINT [FK_Order_Details_Delivery_Address] FOREIGN KEY ([Del_Address_ID])
            REFERENCES [dbo].[Delivery_Address]([ID]),
        CONSTRAINT [CHK_Order_Details_Active] CHECK ([Active] IN (0, 1))
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_Order_Details_Order_ID] ON [dbo].[Order_Details]([Order_ID]);
    CREATE INDEX [IX_Order_Details_Product_ID] ON [dbo].[Order_Details]([Product_ID]);
    CREATE INDEX [IX_Order_Details_Del_Address_ID] ON [dbo].[Order_Details]([Del_Address_ID]);
    CREATE INDEX [IX_Order_Details_Delivery_Date] ON [dbo].[Order_Details]([Delivery_Date]);
END
GO

-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores detailed information about each order including delivery information',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Order_Details';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Order_Details',
    @level2type = N'COLUMN', @level2name = 'ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Orders table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Order_Details',
    @level2type = N'COLUMN', @level2name = 'Order_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Products table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Order_Details',
    @level2type = N'COLUMN', @level2name = 'Product_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Expected delivery date for the order',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Order_Details',
    @level2type = N'COLUMN', @level2name = 'Delivery_Date';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Delivery_Address table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Order_Details',
    @level2type = N'COLUMN', @level2name = 'Del_Address_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Date and time when the order was placed',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Order_Details',
    @level2type = N'COLUMN', @level2name = 'Ordered_On';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Order_Details',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Order_Details',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Order_Details',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO

-- Note: After referenced tables are created, run the following to add foreign key constraints:
/*
-- Add foreign key to Orders table
ALTER TABLE [dbo].[Order_Details]
ADD CONSTRAINT [FK_Order_Details_Orders] FOREIGN KEY ([Order_ID])
REFERENCES [dbo].[Orders]([ID]);

-- Add foreign key to Products table
ALTER TABLE [dbo].[Order_Details]
ADD CONSTRAINT [FK_Order_Details_Products] FOREIGN KEY ([Product_ID])
REFERENCES [dbo].[Products]([ID]);

-- Add foreign key to Delivery_Address table
ALTER TABLE [dbo].[Order_Details]
ADD CONSTRAINT [FK_Order_Details_Delivery_Address] FOREIGN KEY ([Del_Address_ID])
REFERENCES [dbo].[Delivery_Address]([ID]);
*/
