-- Product_Images table creation script
-- Version: 1.0
-- Date: 2025-08-08

USE Lushara;
GO

-- Check if table exists before creating
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Product_Images]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Product_Images] (
        [ID] INT IDENTITY(1,1) PRIMARY KEY,
        [Product_ID] INT NOT NULL,
        [Image_1] VARCHAR(255) NULL,  -- URL or path to image
        [Image_2] VARCHAR(255) NULL,
        [Image_3] VARCHAR(255) NULL,
        [Image_4] VARCHAR(255) NULL,
        [Image_5] VARCHAR(255) NULL,
        [Image_6] VARCHAR(255) NULL,
        [Active] BIT NOT NULL DEFAULT 1,
        [Change_Date_Time] DATETIME NOT NULL DEFAULT GETDATE(),
        [Change_UID] VARCHAR(50) NOT NULL,
        CONSTRAINT [FK_Product_Images_Products] FOREIGN KEY ([Product_ID]) 
            REFERENCES [dbo].[Products]([ID]),
        CONSTRAINT [CHK_Product_Images_Active] CHECK ([Active] IN (0, 1)),
        -- Ensure at least one image is provided
        CONSTRAINT [CHK_Product_Images_NotEmpty] CHECK (
            [Image_1] IS NOT NULL OR 
            [Image_2] IS NOT NULL OR 
            [Image_3] IS NOT NULL OR 
            [Image_4] IS NOT NULL OR 
            [Image_5] IS NOT NULL OR 
            [Image_6] IS NOT NULL
        ),
        -- Ensure no duplicate image paths
        CONSTRAINT [CHK_Product_Images_NoDuplicates] CHECK (
            [Image_1] <> [Image_2] AND
            [Image_1] <> [Image_3] AND
            [Image_1] <> [Image_4] AND
            [Image_1] <> [Image_5] AND
            [Image_1] <> [Image_6] AND
            ([Image_2] <> [Image_3] OR [Image_2] IS NULL OR [Image_3] IS NULL) AND
            ([Image_2] <> [Image_4] OR [Image_2] IS NULL OR [Image_4] IS NULL) AND
            ([Image_2] <> [Image_5] OR [Image_2] IS NULL OR [Image_5] IS NULL) AND
            ([Image_2] <> [Image_6] OR [Image_2] IS NULL OR [Image_6] IS NULL) AND
            ([Image_3] <> [Image_4] OR [Image_3] IS NULL OR [Image_4] IS NULL) AND
            ([Image_3] <> [Image_5] OR [Image_3] IS NULL OR [Image_5] IS NULL) AND
            ([Image_3] <> [Image_6] OR [Image_3] IS NULL OR [Image_6] IS NULL) AND
            ([Image_4] <> [Image_5] OR [Image_4] IS NULL OR [Image_5] IS NULL) AND
            ([Image_4] <> [Image_6] OR [Image_4] IS NULL OR [Image_6] IS NULL) AND
            ([Image_5] <> [Image_6] OR [Image_5] IS NULL OR [Image_6] IS NULL)
        )
    );

    -- Add index for better performance
    CREATE INDEX [IX_Product_Images_Product_ID] ON [dbo].[Product_Images]([Product_ID]);
    -- Create a unique constraint on Product_ID to ensure one set of images per product
    CREATE UNIQUE INDEX [UQ_Product_Images_Product_ID] ON [dbo].[Product_Images]([Product_ID]) WHERE [Active] = 1;
END
GO

-- Add comments to the table and columns for better documentation
EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Stores product images (up to 6 per product)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Auto-incrementing unique identifier',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Foreign key reference to Products table',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'Product_ID';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Primary image URL/path for the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'Image_1';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Second image URL/path for the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'Image_2';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Third image URL/path for the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'Image_3';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Fourth image URL/path for the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'Image_4';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Fifth image URL/path for the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'Image_5';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Sixth image URL/path for the product',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'Image_6';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Record status (0=inactive, 1=active)',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'Active';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Last modification timestamp',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'Change_Date_Time';
GO

EXEC sp_addextendedproperty 
    @name = N'MS_Description',
    @value = N'Username who made the last change',
    @level0type = N'SCHEMA', @level0name = 'dbo',
    @level1type = N'TABLE',  @level1name = 'Product_Images',
    @level2type = N'COLUMN', @level2name = 'Change_UID';
GO
