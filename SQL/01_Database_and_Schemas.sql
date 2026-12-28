
USE master;
GO

IF DB_ID('ElectricityDW') IS NULL
    CREATE DATABASE ElectricityDW;
GO

USE ElectricityDW;
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Bronze')
    EXEC('CREATE SCHEMA Bronze');

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Silver')
    EXEC('CREATE SCHEMA Silver');

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Gold')
    EXEC('CREATE SCHEMA Gold');
GO
