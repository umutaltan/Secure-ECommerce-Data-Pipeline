USE Secure_ECommerce_Project;
GO

-- Temizlenmiş veriler için yeni bir tablo (Staging Table) oluşturuyoruz
SELECT 
    order_id,
    customer_id,
    order_status,
    -- TRY_CAST: Eğer metin tarih formatına uygunsa çevirir, değilse hata vermek yerine NULL yapar.
    TRY_CAST(order_purchase_timestamp AS DATETIME) AS purchase_date,
    TRY_CAST(order_approved_at AS DATETIME) AS approval_date,
    TRY_CAST(order_delivered_customer_date AS DATETIME) AS delivery_date
INTO Cleaned_Orders
FROM Raw_Orders_Static
WHERE order_id IS NOT NULL; -- Anahtarı boş olan geçersiz satırları eliyoruz.
GO
