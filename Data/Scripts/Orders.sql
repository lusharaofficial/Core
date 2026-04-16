-- Orders table creation script
-- Version: 1.0
-- Date: 2025-08-08

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Orders]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Orders] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [User_ID] INT NOT NULL,
        [Product_ID] INT NOT NULL,
        [Shipping_ID] VARCHAR(50) NULL,
        [Quantity] INT NOT NULL DEFAULT 1,
        [Order_Date] DATETIME NOT NULL DEFAULT GETDATE(),
        [Total_Amount] DECIMAL(10,2) NOT NULL DEFAULT 0.00,
        [Status] VARCHAR(20) NOT NULL DEFAULT 'Pending',
        [Payment_Status] VARCHAR(20) NOT NULL DEFAULT 'Pending',
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,
        CONSTRAINT [FK_Orders_Users] FOREIGN KEY ([User_ID]) 
            REFERENCES [dbo].[Users]([ID]),
        CONSTRAINT [FK_Orders_Products] FOREIGN KEY ([Product_ID]) 
            REFERENCES [dbo].[Products]([ID]),
        CONSTRAINT [CHK_Orders_Active] CHECK ([Active] IN (0, 1)),
        CONSTRAINT [CHK_Orders_Quantity] CHECK ([Quantity] > 0),
        CONSTRAINT [CHK_Orders_Total_Amount] CHECK ([Total_Amount] >= 0),
        CONSTRAINT [CHK_Orders_Status] CHECK (
            [Status] IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')
        ),
        CONSTRAINT [CHK_Orders_Payment_Status] CHECK (
            [Payment_Status] IN ('Pending', 'Paid', 'Failed', 'Refunded')
        ),
        -- Ensure Shipping_ID is provided when status is Shipped
        CONSTRAINT [CHK_Orders_Shipping] CHECK (
            NOT ([Status] = 'Shipped' AND [Shipping_ID] IS NULL)
        )
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_Orders_User_ID] ON [dbo].[Orders]([User_ID]);
    CREATE INDEX [IX_Orders_Product_ID] ON [dbo].[Orders]([Product_ID]);
    CREATE INDEX [IX_Orders_Shipping_ID] ON [dbo].[Orders]([Shipping_ID]) WHERE [Shipping_ID] IS NOT NULL;
    CREATE INDEX [IX_Orders_Order_Date] ON [dbo].[Orders]([Order_Date] DESC);
    CREATE INDEX [IX_Orders_Status] ON [dbo].[Orders]([Status]) 
        INCLUDE ([Order_Date], [Total_Amount], [User_ID], [Shipping_ID]);
    CREATE INDEX [IX_Orders_Payment_Status] ON [dbo].[Orders]([Payment_Status]) 
        INCLUDE ([Total_Amount], [User_ID]);
    -- Composite index for user's orders by date
    CREATE INDEX [IX_Orders_User_Date] ON [dbo].[Orders]([User_ID], [Order_Date] DESC) 
        INCLUDE ([Status], [Total_Amount]);
END
GO

-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores order information',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Users table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'User_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Products table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'Product_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Shipping tracking ID, required when order status is Shipped',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'Shipping_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Quantity of products ordered',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'Quantity';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Date and time when the order was placed',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'Order_Date';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Total order amount',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'Total_Amount';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Current order status',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'Status';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Payment status of the order',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'Payment_Status';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Orders',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO
