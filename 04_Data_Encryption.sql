-- Anahtar Oluşturma:
USE Secure_ECommerce_Project;
GO

-- 1. Master Key oluşturuyoruz (Bu anahtar diğer anahtarları korur)
CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'Master_Strong_Pass_123!';
GO

-- 2. Sertifika oluşturuyoruz
CREATE CERTIFICATE ECommerceCert WITH SUBJECT = 'Customer Data Protection';
GO

-- 3. AES_256 algoritmasıyla Simetrik Anahtar oluşturuyoruz
CREATE SYMMETRIC KEY CustomerKey
WITH ALGORITHM = AES_256
ENCRYPTION BY CERTIFICATE ECommerceCert;
GO

-- Veriyi Şifreleme:
-- 4. Şifreli veriyi tutacak kolon ekleme (VARBINARY tipi şarttır)
ALTER TABLE Cleaned_Orders 
ADD encrypted_customer_id VARBINARY(MAX);
GO

-- 5. Anahtarı açma ve veriyi şifreleyerek güncelleme
OPEN SYMMETRIC KEY CustomerKey DECRYPTION BY CERTIFICATE ECommerceCert;

UPDATE Cleaned_Orders
SET encrypted_customer_id = EncryptByKey(Key_GUID('CustomerKey'), customer_id);

CLOSE SYMMETRIC KEY CustomerKey;
GO
