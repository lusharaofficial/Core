-- Script versioning information
-- Version: 1.0
-- Date: 2025-08-08
-- Description: Initial database schema creation

-- Database creation (if not exists)
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'Lushara')
BEGIN
    CREATE DATABASE Lushara;
END
GO

USE Lushara;
GO

-- Master script to execute all table creation scripts in order
-- This file will be updated as new table scripts are added

-- Instructions:
-- 1. Place all table creation scripts in the Scripts folder
-- 2. Name convention: TableName.sql (e.g., Products.sql, Categories.sql)
-- 3. Add new scripts to this file in proper order considering dependencies
-- 4. Each table script should check if table exists before creating

-- Execution order will be:
-- 1. Users.sql (as other tables will reference Users)
-- 2. User_Details.sql (contains FK to Users)
-- 3. Categories.sql (as Products will have FK to Categories)
-- 4. Products.sql (needed for Order_Details, Product_Details, and Collections)
-- 5. Categories.sql (needed for Collections)
-- 6. Product_Details.sql (contains FK to Products)
-- 7. Product_Images.sql (contains FK to Products)
-- 8. Collections.sql (contains FKs to Categories and Products)
-- 9. Delivery_Address.sql (needed for Order_Details)
-- 6. Orders.sql (needed for User_Order and Order_Details)
-- 7. User_Order.sql (contains FKs to Users and Orders)
-- 8. Order_Details.sql (contains FKs to Orders, Products, and Delivery_Address)
-- 9. CustomerInquiries.sql
-- Add more as needed...

-- Note: Individual table scripts will be created when you provide the table structures
