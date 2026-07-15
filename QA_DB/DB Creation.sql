/*****************************************************************************************
 Project     : Sales Order Management System
 Database    : SalesOrderDB
 File        : 01_Create_Database.sql
 Author      : Neeraj Kumar
 Description : Creates the SalesOrder database
******************************************************************************************/

USE master;
GO

-- Drop database if it already exists (Development Only)

IF EXISTS (SELECT * FROM sys.databases WHERE name = 'SalesOrderDB_QA')
BEGIN
    ALTER DATABASE SalesOrderDB_QA SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SalesOrderDB_QA;
END
GO

-- Create Database

CREATE DATABASE SalesOrderDB_QA;
GO

USE SalesOrderDB_QA;
GO

PRINT 'SalesOrderDB_QA created successfully.';
GO