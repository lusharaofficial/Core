-- Categories table creation script
-- Version: 1.0
-- Date: 2025-10-02

CREATE TABLE [dbo].[Categories] (
    [ID] INT IDENTITY(1,1) PRIMARY KEY,
    [Name] NVARCHAR(100) NOT NULL,
    [Description] NVARCHAR(500) NULL,
    [Active] BIT NOT NULL DEFAULT 1,
    [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
    [Change_UID] VARCHAR(50) NOT NULL
);
GO

CREATE INDEX [IX_Categories_Name] ON [dbo].[Categories]([Name]);
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Categories',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Categories',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Categories',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO
