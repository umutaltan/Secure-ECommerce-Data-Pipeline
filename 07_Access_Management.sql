USE master;
GO

-- 1. SQL Server Authentication ile yeni bir giriş (Login) oluşturma
CREATE LOGIN ECommerce_Analyst WITH PASSWORD = 'Analyst_Pass_123!';
GO

USE Secure_ECommerce_Project;
GO

-- 2. Bu login için veritabanı seviyesinde bir kullanıcı (User) oluşturma
CREATE USER ECommerce_Analyst FOR LOGIN ECommerce_Analyst;
GO

-- 3. Kullanıcıya sadece veri okuma (SELECT) yetkisi atama
ALTER ROLE db_datareader ADD MEMBER ECommerce_Analyst;
GO
