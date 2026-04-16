-- User_Order table creation script
-- Version: 1.0
-- Date: 2025-08-08

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[User_Order]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[User_Order] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [User_ID] INT NOT NULL,
        [Order_ID] INT NOT NULL,  -- Will be foreign key once Orders table is created
        [Discount_Code] VARCHAR(50) NULL,
        [Discount_Amount] DECIMAL(10,2) NULL DEFAULT 0.00,
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,
        CONSTRAINT [FK_User_Order_Users] FOREIGN KEY ([User_ID]) 
            REFERENCES [dbo].[Users]([ID]),
        CONSTRAINT [FK_User_Order_Orders] FOREIGN KEY ([Order_ID]) 
            REFERENCES [dbo].[Orders]([ID]),
        CONSTRAINT [CHK_User_Order_Active] CHECK ([Active] IN (0, 1))
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_User_Order_User_ID] ON [dbo].[User_Order]([User_ID]);
    CREATE INDEX [IX_User_Order_Order_ID] ON [dbo].[User_Order]([Order_ID]);
END
GO

-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Links users with their orders',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Order';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Order',
    @level2type = N'COLUMN', @level2name = 'ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Users table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Order',
    @level2type = N'COLUMN', @level2name = 'User_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Will be foreign key reference to Orders table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Order',
    @level2type = N'COLUMN', @level2name = 'Order_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Order',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Order',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Order',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Discount code applied to the order',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Order',
    @level2type = N'COLUMN', @level2name = 'Discount_Code';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Amount of discount applied to the order',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Order',
    @level2type = N'COLUMN', @level2name = 'Discount_Amount';
GO

-- Note: After Orders table is created, run the following to add the foreign key constraint:
/*
ALTER TABLE [dbo].[User_Order]
ADD CONSTRAINT [FK_User_Order_Orders] FOREIGN KEY ([Order_ID])
REFERENCES [dbo].[Orders]([ID]);
*/
