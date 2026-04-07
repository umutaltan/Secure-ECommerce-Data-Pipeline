USE Secure_ECommerce_Project;
GO

-- 1. Güvenli Arama Fonksiyonu
CREATE PROCEDURE sp_GetSecureOrderDetails
    @SearchOrderID NVARCHAR(50) -- Dışarıdan gelen parametre
AS
BEGIN
    -- Parametreli sorgu sayesinde SQL motoru @SearchOrderID içindeki veriyi 
    -- asla bir komut olarak çalıştırmaz, sadece 'metin' olarak görür.
    SELECT order_id, order_status, purchase_date, delivery_date
    FROM Cleaned_Orders
    WHERE order_id = @SearchOrderID;
END;
GO
