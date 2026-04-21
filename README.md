Youtube: https://youtu.be/oJ6klHBptoo

# Secure E-Commerce Data Pipeline & SQL Security

[cite_start]Bu proje, Kaggle üzerindeki "Brazilian E-Commerce Public Dataset by Olist" verisetini kullanarak uçtan uca güvenli bir veri işleme hattı oluşturmayı amaçlar. [cite: 1]

## 🛠 Kullanılan Teknolojiler
* **Veritabanı:** Microsoft SQL Server (T-SQL)
* **Güvenlik:** AES_256 Encryption, Stored Procedures, Server Auditing
* **ETL:** Data Cleaning, Type Transformation, Data Integrity

## 🚀 Proje Aşamaları
1. [cite_start]**ETL & Cleaning:** `TRY_CAST` ile hatalı verilerin ayıklanması ve veri tiplerinin standardizasyonu. [cite: 23, 31]
2. [cite_start]**Data Integrity:** Primary Key ve Clustered Index yapılandırması. [cite: 43, 45]
3. [cite_start]**Encryption:** Hassas müşteri verilerinin simetrik anahtarlar ile şifrelenmesi. [cite: 48, 60]
4. [cite_start]**Cyber Defense:** SQL Injection saldırılarına karşı parametreli sorgu (Stored Procedure) kullanımı. [cite: 78, 83]
5. [cite_start]**Auditing:** Veritabanı üzerindeki tüm hareketlerin sistem seviyesinde loglanması. [cite: 98, 103]
6. [cite_start]**Access Management:** 'En Az Ayrıcalık Prensibi' (PoLP) uyarınca yetkilendirme yönetimi. [cite: 122, 135]

## 📂 Dosya Yapısı
* [cite_start]`01_Database_Setup.sql`: Veritabanı kurulumu. [cite: 6]
* [cite_start]`02_Data_Cleaning_and_ETL.sql`: Temizleme ve yükleme süreçleri. [cite: 15]
* [cite_start]`03_Data_Encryption.sql`: Şifreleme hiyerarşisi. [cite: 47]
* [cite_start]`04_SQL_Injection_Defense.sql`: Güvenlik katmanları ve testleri. [cite: 76]
* [cite_start]`05_Server_Audit_Logging.sql`: Denetim yapılandırması. [cite: 97]
* [cite_start]`06_Access_Management.sql`: Kullanıcı ve rol yönetimi. [cite: 120]
