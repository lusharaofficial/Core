-- Admin table creation script
-- Version: 1.0
-- Date: 2025-08-08

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Admin]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Admin] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [Username] VARCHAR(50) NOT NULL,
        [Password] VARCHAR(100) NOT NULL,
        [Access_Type] CHAR(3) NOT NULL,  -- 3 letters for access type
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,
        CONSTRAINT [UQ_Admin_Username] UNIQUE ([Username]),
        CONSTRAINT [CHK_Admin_Active] CHECK ([Active] IN (0, 1)),
        CONSTRAINT [CHK_Admin_Access_Type] CHECK (LEN([Access_Type]) = 3),
        -- Common access types: 'ADM' (Admin), 'MGR' (Manager), 'SUP' (Support), etc.
        CONSTRAINT [CHK_Admin_Access_Type_Valid] CHECK (
            [Access_Type] IN ('ADM', 'MGR', 'SUP', 'CSR', 'INV')
        )
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_Admin_Username] ON [dbo].[Admin]([Username]);
    CREATE INDEX [IX_Admin_Access_Type] ON [dbo].[Admin]([Access_Type]) INCLUDE ([Username], [Active]);
END
GO

-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores administrator account information',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Admin';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Admin',
    @level2type = N'COLUMN', @level2name = 'ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Unique username for admin login',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Admin',
    @level2type = N'COLUMN', @level2name = 'Username';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Admin password (stored as-is)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Admin',
    @level2type = N'COLUMN', @level2name = 'Password';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'3-letter access type code (ADM=Admin, MGR=Manager, SUP=Support, CSR=Customer Service, INV=Inventory)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Admin',
    @level2type = N'COLUMN', @level2name = 'Access_Type';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Admin',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Admin',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Admin',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO

-- Insert default admin user (optional)
/*
INSERT INTO [dbo].[Admin] (
    [Username], 
    [Password], 
    [Access_Type], 
    [Change_UID]
) VALUES (
    'admin',
    'admin123',  -- Change this password in production
    'ADM',
    'SYSTEM'
);
*/
