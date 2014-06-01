/*
 * Loan Credit Processing System
 * Project #25 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, Functions
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'LoanDB')
BEGIN
    ALTER DATABASE LoanDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE LoanDB;
END
GO

CREATE DATABASE LoanDB
ON PRIMARY
(
    NAME = 'LoanDB_Data',
    FILENAME = 'C:\SQLData\LoanDB_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'LoanDB_Log',
    FILENAME = 'C:\SQLData\LoanDB_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE LoanDB SET RECOVERY SIMPLE;
ALTER DATABASE LoanDB SET AUTO_UPDATE_STATISTICS ON;
GO

USE LoanDB;
GO

PRINT 'Database LoanDB created successfully';
PRINT 'Project: Loan Credit Processing System';
PRINT 'Description: Loans, repayments, and delinquency tracking';
GO
