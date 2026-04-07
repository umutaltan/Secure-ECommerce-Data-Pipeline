-- Denetim Nesnesini Oluşturma:
USE master;
GO

-- 1. Önce yapıyı oluşturuyoruz
CREATE SERVER AUDIT ECommerce_Audit
TO FILE (FILEPATH = 'C:\SQLAudit\');
GO

-- 2. Sonra aktif hale getiriyoruz
ALTER SERVER AUDIT ECommerce_Audit WITH (STATE = ON);
GO

-- Veritabanı Seviyesinde İzleme:
USE Secure_ECommerce_Project;
GO

-- 1. İzleme kuralını oluşturuyoruz
CREATE DATABASE AUDIT SPECIFICATION ECommerce_Table_Audit
FOR SERVER AUDIT ECommerce_Audit
ADD (SELECT, UPDATE ON Cleaned_Orders BY public);
GO

-- 2. Kuralı aktif hale getiriyoruz
ALTER DATABASE AUDIT SPECIFICATION ECommerce_Table_Audit WITH (STATE = ON);
GO
