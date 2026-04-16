-- User_Details table creation script
-- Version: 1.0
-- Date: 2025-08-08

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[User_Details]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[User_Details] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [User_ID] INT NOT NULL,
        [User_Mobile] VARCHAR(12) NOT NULL,
        [Mail_ID] VARCHAR(100) NOT NULL,
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,
        CONSTRAINT [FK_User_Details_Users] FOREIGN KEY ([User_ID]) 
            REFERENCES [dbo].[Users]([ID]),
        CONSTRAINT [CHK_User_Details_Active] CHECK ([Active] IN (0, 1)),
        CONSTRAINT [CHK_User_Details_Mobile] CHECK (LEN([User_Mobile]) <= 12),
        CONSTRAINT [UQ_User_Details_User_ID] UNIQUE ([User_ID])
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_User_Details_User_Mobile] ON [dbo].[User_Details]([User_Mobile]);
    CREATE INDEX [IX_User_Details_Mail_ID] ON [dbo].[User_Details]([Mail_ID]);
END
GO

-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores additional user details and contact information',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Details';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Details',
    @level2type = N'COLUMN', @level2name = 'ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Users table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Details',
    @level2type = N'COLUMN', @level2name = 'User_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'User phone number including country code (max 12 digits)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Details',
    @level2type = N'COLUMN', @level2name = 'User_Mobile';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'User email address',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Details',
    @level2type = N'COLUMN', @level2name = 'Mail_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Details',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Details',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'User_Details',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO
