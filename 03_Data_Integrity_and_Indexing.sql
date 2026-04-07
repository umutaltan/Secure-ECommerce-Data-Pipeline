USE Secure_ECommerce_Project;
GO

-- 1. Önce order_id sütununu "boş bırakılamaz" (NOT NULL) yapıyoruz.
-- Bu, birincil anahtar (Primary Key) oluşturmak için zorunluluktur.
ALTER TABLE Cleaned_Orders
ALTER COLUMN order_id NVARCHAR(50) NOT NULL;
GO

-- 2. order_id sütununu Primary Key olarak atıyoruz.
-- Bu işlem otomatik olarak bir 'Clustered Index' oluşturur ve sorguları hızlandırır.
ALTER TABLE Cleaned_Orders
ADD CONSTRAINT PK_CleanedOrders PRIMARY KEY (order_id);
GO
