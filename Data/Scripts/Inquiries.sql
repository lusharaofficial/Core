-- Inquiries table creation script
-- Version: 1.0
-- Date: 2025-08-08

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Inquiries]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Inquiries] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [Subject] VARCHAR(200) NOT NULL,
        [Description] NVARCHAR(MAX) NOT NULL,
        [Cust_Name] VARCHAR(100) NOT NULL,
        [Cust_Mobile] VARCHAR(12) NOT NULL,
        [Cust_Mail] VARCHAR(100) NOT NULL,
        [Contacted] BIT NOT NULL DEFAULT 0,
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,
        CONSTRAINT [CHK_Inquiries_Active] CHECK ([Active] IN (0, 1)),
        CONSTRAINT [CHK_Inquiries_Contacted] CHECK ([Contacted] IN (0, 1)),
        CONSTRAINT [CHK_Inquiries_Mobile] CHECK (LEN([Cust_Mobile]) <= 12),
        CONSTRAINT [CHK_Inquiries_Email] CHECK (
            [Cust_Mail] LIKE '%_@_%.__%' -- Basic email format validation
        )
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_Inquiries_Cust_Name] ON [dbo].[Inquiries]([Cust_Name]);
    CREATE INDEX [IX_Inquiries_Cust_Mobile] ON [dbo].[Inquiries]([Cust_Mobile]);
    CREATE INDEX [IX_Inquiries_Cust_Mail] ON [dbo].[Inquiries]([Cust_Mail]);
    CREATE INDEX [IX_Inquiries_Contacted] ON [dbo].[Inquiries]([Contacted]) INCLUDE ([Cust_Name], [Cust_Mobile], [Cust_Mail]);
    CREATE INDEX [IX_Inquiries_Change_Date_Time] ON [dbo].[Inquiries]([Change_Date_Time] DESC);
END
GO

-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores customer inquiries and contact information',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries',
    @level2type = N'COLUMN', @level2name = 'ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Subject of the inquiry',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries',
    @level2type = N'COLUMN', @level2name = 'Subject';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Detailed description of the inquiry',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries',
    @level2type = N'COLUMN', @level2name = 'Description';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Customer name',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries',
    @level2type = N'COLUMN', @level2name = 'Cust_Name';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Customer mobile number (max 12 digits)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries',
    @level2type = N'COLUMN', @level2name = 'Cust_Mobile';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Customer email address',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries',
    @level2type = N'COLUMN', @level2name = 'Cust_Mail';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Whether customer has been contacted (0=no, 1=yes)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries',
    @level2type = N'COLUMN', @level2name = 'Contacted';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Inquiries',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO
