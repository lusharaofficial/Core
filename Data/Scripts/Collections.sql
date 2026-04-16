-- Collections table creation script
-- Version: 1.1
-- Date: 2026-04-16

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (
    SELECT * 
    FROM sys.objects 
    WHERE object_id = OBJECT_ID(N'[dbo].[Collections]') 
    AND type IN (N'U')
)
BEGIN
    CREATE TABLE [dbo].[Collections] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [Collection_Name] VARCHAR(100) NOT NULL,
        [Category_ID] INT NOT NULL,
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,

        CONSTRAINT [FK_Collections_Categories] 
            FOREIGN KEY ([Category_ID]) 
            REFERENCES [dbo].[Categories]([ID]),

        CONSTRAINT [CHK_Collections_Active] 
            CHECK ([Active] IN (0,1)),

        -- Ensure unique collection name per category
        CONSTRAINT [UQ_Collections_Name_Category] 
            UNIQUE ([Collection_Name], [Category_ID])
    );

    -- Add indexes for better performance
    CREATE INDEX [IX_Collections_Collection_Name] 
        ON [dbo].[Collections]([Collection_Name]);

    CREATE INDEX [IX_Collections_Category_ID] 
        ON [dbo].[Collections]([Category_ID]);

    -- Composite index for common queries
    CREATE INDEX [IX_Collections_Name_Category] 
        ON [dbo].[Collections]([Collection_Name], [Category_ID]);
END
GO


-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores product collections information',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Collections';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Collections',
    @level2type = N'COLUMN', @level2name = 'ID';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Name of the collection',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Collections',
    @level2type = N'COLUMN', @level2name = 'Collection_Name';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Categories table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Collections',
    @level2type = N'COLUMN', @level2name = 'Category_ID';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Collections',
    @level2type = N'COLUMN', @level2name = 'Active';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Collections',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO


EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Collections',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO