-- Delivery_Address table creation script
-- Version: 1.0
-- Date: 2025-08-08

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Delivery_Address]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Delivery_Address] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [User_ID] INT NOT NULL,
        [Name] VARCHAR(100) NOT NULL,
        [Address_Line1] VARCHAR(100) NOT NULL,
        [Address_Line2] VARCHAR(100) NULL,
        [City] VARCHAR(50) NOT NULL,
        [State] VARCHAR(50) NOT NULL,
        [Country] VARCHAR(50) NOT NULL,
        [Postal_Code] VARCHAR(10) NOT NULL,
        [Mobile] VARCHAR(12) NOT NULL,
        [Alternative_Mobile] VARCHAR(12) NULL,
        [Is_Default] BIT NOT NULL DEFAULT 0,
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,
        CONSTRAINT [FK_Delivery_Address_Users] FOREIGN KEY ([User_ID]) 
            REFERENCES [dbo].[Users]([ID]),
        CONSTRAINT [CHK_Delivery_Address_Active] CHECK ([Active] IN (0, 1)),
        CONSTRAINT [CHK_Delivery_Address_Is_Default] CHECK ([Is_Default] IN (0, 1))
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_Delivery_Address_User_ID] ON [dbo].[Delivery_Address]([User_ID]);
    CREATE INDEX [IX_Delivery_Address_Postal_Code] ON [dbo].[Delivery_Address]([Postal_Code]);
    CREATE INDEX [IX_Delivery_Address_City_State] ON [dbo].[Delivery_Address]([City], [State]);
    CREATE INDEX [IX_Delivery_Address_Mobile] ON [dbo].[Delivery_Address]([Mobile]);
    CREATE INDEX [IX_Delivery_Address_Name] ON [dbo].[Delivery_Address]([Name]);
END
GO

-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores delivery addresses for users',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Users table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'User_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Primary address line',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Address_Line1';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Secondary address line',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Address_Line2';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'City name',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'City';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'State or province name',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'State';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Country name',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Country';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Postal or ZIP code',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Postal_Code';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Name of the person at delivery address',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Name';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Primary mobile number for delivery contact',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Mobile';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Secondary mobile number for delivery contact',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Alternative_Mobile';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Whether this is the default delivery address for the user',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Is_Default';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Delivery_Address',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO
