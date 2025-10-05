CREATE TABLE MUSTERI (
ID INT IDENTITY(1,1) PRIMARY KEY,
Ad VARCHAR (20) NOT NULL,
Soyad VARCHAR (20) NOT NULL,
Email VARCHAR (50) UNIQUE,
Sehir VARCHAR (20),
Kayit_Tarihi DATETIME DEFAULT GETDATE()
)

CREATE TABLE URUN (
ID INT IDENTITY(1,1) PRIMARY KEY,
Ad VARCHAR(50),
Fiyat DECIMAL (18,2),
Stok SMALLINT CHECK (stok>0),
Kategori_ID INT,
Satici_Id INT
)

CREATE TABLE KATEGORI(
ID INT IDENTITY(1,1) PRIMARY KEY,
Ad VARCHAR(50)
)


CREATE TABLE SATICI(
ID INT IDENTITY(1,1) PRIMARY KEY,
Ad VARCHAR (50),
Adres VARCHAR (70)
)


CREATE TABLE SIPARIS(
ID INT IDENTITY(1,1) PRIMARY KEY,
Musteri_Id INT NOT NULL,
Tarih DATETIME DEFAULT GETDATE(),
Toplam_Tutar DECIMAL(18,2) NOT NULL,
Odeme_Turu VARCHAR(20) NOT NULL
)


CREATE TABLE SIPARIS_DETAY(
ID INT IDENTITY(1,1) PRIMARY KEY,
Siparis_ID INT NOT NULL,
Urun_Id INT NOT NULL,
Adet INT NOT NULL,
Fiyat DECIMAL(18,2) NOT NULL
)

--------------------------------------------------------------------------------------------------------
ALTER TABLE SIPARIS
ADD FOREIGN KEY (Musteri_Id) REFERENCES MUSTERI(ID);

ALTER TABLE SIPARIS_DETAY
ADD FOREIGN KEY (Siparis_Id) REFERENCES SIPARIS(ID);

ALTER TABLE SIPARIS_DETAY
ADD FOREIGN KEY (Urun_Id) REFERENCES URUN(ID);

ALTER TABLE URUN
ADD FOREIGN KEY (Kategori_Id) REFERENCES KATEGORI(ID);

ALTER TABLE URUN
ADD FOREIGN KEY (Satici_Id) REFERENCES SATICI(ID);


-----------------------------------------------------------------

--Müþteri verileri ekleme
INSERT INTO MUSTERI(Ad,Soyad,Email,Sehir, Kayit_Tarihi) VALUES
('Ahmet', 'Yýlmaz', 'ahmet.yilmaz@email.com', 'Ýstanbul', '2023-01-15'),
('Ayþe', 'Demir', 'ayse.demir@email.com', 'Ankara', '2023-02-20'),
('Mehmet', 'Kaya', 'mehmet.kaya@email.com', 'Ýzmir', '2023-03-10'),
('Zeynep', 'Þahin', 'zeynep.sahin@email.com', 'Bursa', '2023-04-05'),
('Can', 'Öz', 'can.oz@email.com', 'Antalya', '2023-05-12'),
('Elif', 'Çelik', 'elif.celik@email.com', 'Ýstanbul', '2023-06-18'),
('Burak', 'Arslan', 'burak.arslan@email.com', 'Ankara', '2023-07-22'),
('Seda', 'Yýldýz', 'seda.yildiz@email.com', 'Ýzmir', '2023-08-30'),
('Cem', 'Koç', 'cem.koc@email.com', 'Adana', '2023-09-14'),
('Deniz', 'Aksoy', 'deniz.aksoy@email.com', 'Eskiþehir', '2023-10-25'),
('Eren', 'Tekin', 'eren.tekin@email.com', 'Konya', '2023-11-08'),
('Gizem', 'Öztürk', 'gizem.ozturk@email.com', 'Samsun', '2023-12-01'),
('Hakan', 'Bulut', 'hakan.bulut@email.com', 'Trabzon', '2024-01-10'),
('Irmak', 'Erdem', 'irmak.erdem@email.com', 'Diyarbakýr', '2024-02-15'),
('Kaan', 'Þen', 'kaan.sen@email.com', 'Gaziantep', '2024-03-20'),
('Lale', 'Kurt', 'lale.kurt@email.com', 'Kayseri', '2024-04-05'),
('Murat', 'Güneþ', 'murat.gunes@email.com', 'Malatya', '2024-05-12'),
('Nazlý', 'Çetin', 'nazli.cetin@email.com', 'Manisa', '2024-06-18'),
('Onur', 'Akar', 'onur.akar@email.com', 'Mersin', '2024-07-22'),
('Pýnar', 'Solmaz', 'pinar.solmaz@email.com', 'Van', '2024-08-30');
----------------------------------------------------------------------------------------------------

--Kategori ekleme
INSERT INTO KATEGORI (Ad) VALUES
('Elektronik'),
('Giyim'),
('Ev Eþyalarý'),
('Kitap'),
('Spor');
-----------------------------------------------------------------------------------------------------

--Satýcý ekleme
INSERT INTO SATICI (Ad, Adres) VALUES
('Teknosa', 'Ýstanbul, Maðaza '),
('LC Waikiki', 'Ankara, AVM '),
('Arçelik', 'Ýzmir, Fabrika Cad.'),
('D&R', 'Bursa, Kitapçýlar Sok.'),
('Decathlon', 'Antalya, Spor Plaza');
----------------------------------------------------------------------------------------------------

--Ürün ekleme
INSERT INTO URUN (Ad, Fiyat, Stok, Kategori_ID, Satici_Id) VALUES
('iPhone 14', 25999.99, 50, 1, 1),
('Samsung TV', 12499.50, 30, 1, 1),
('Kot Pantolon', 299.99, 100, 2, 2),
('Tiþört', 149.99, 200, 2, 2),
('Buzdolabý', 8999.00, 15, 3, 3),
('Çamaþýr Makinesý', 7499.00, 20, 3, 3),
('Roman Kitabý', 49.99, 150, 4, 4),
('Bilim Kurgu', 39.99, 80, 4, 4),
('Futbol Topu', 199.99, 60, 5, 5),
('Spor Ayakkabý', 599.99, 75, 5, 5),
('AirPods', 4299.00, 40, 1, 1),
('Tablet', 6799.00, 25, 1, 1),
('Kazak', 399.99, 90, 2, 2),
('Etek', 249.99, 110, 2, 2),
('Mikrodalga', 1299.00, 35, 3, 3),
('Fýrýn', 1899.00, 18, 3, 3),
('Tarih Kitabý', 59.99, 70, 4, 4),
('Þiir Kitabý', 29.99, 120, 4, 4),
('Basketbol Topu', 299.99, 45, 5, 5),
('Yoga Matý', 199.99, 85, 5, 5);

------------------------------------------------------------------------------------------------

---- SIPARIS tablosuna veri ekleme
INSERT INTO SIPARIS (Musteri_Id, Tarih, Toplam_Tutar, Odeme_Turu) VALUES
(1, '2024-01-15', 26499.98, 'Kredi Kartý'),
(2, '2024-01-16', 449.98, 'Nakit'),
(3, '2024-01-17', 16498.50, 'Banka Havalesi'),
(4, '2024-01-18', 99.98, 'Kredi Kartý'),
(5, '2024-01-19', 799.98, 'Nakit'),
(6, '2024-01-20', 12999.99, 'Kredi Kartý'),
(7, '2024-01-21', 299.99, 'Nakit'),
(8, '2024-01-22', 1899.00, 'Banka Havalesi'),
(9, '2024-01-23', 119.98, 'Kredi Kartý'),
(10, '2024-01-24', 499.98, 'Nakit');

------------------------------------------------------------------------------------------------------

-- SIPARIS_DETAY tablosuna veri ekleme
INSERT INTO SIPARIS_DETAY (Siparis_ID, Urun_Id, Adet, Fiyat) VALUES
(1, 1, 1, 25999.99),   -- Sipariþ 1: iPhone
(1, 11, 1, 499.99),    -- Sipariþ 1: Kulaklýk
(2, 3, 1, 299.99),     -- Sipariþ 2: Kot Pantolon
(2, 4, 1, 149.99),     -- Sipariþ 2: Tiþört
(3, 2, 1, 12499.50),   -- Sipariþ 3: Samsung TV
(3, 15, 3, 399.50),    -- Sipariþ 3: Mikrodalga (3 adet)
(4, 7, 2, 49.99),      -- Sipariþ 4: Roman Kitabý (2 adet)
(5, 9, 1, 199.99),     -- Sipariþ 5: Futbol Topu
(5, 10, 1, 599.99),    -- Sipariþ 5: Spor Ayakkabý
(6, 1, 1, 12999.99),   -- Sipariþ 6: iPhone
(7, 13, 1, 299.99),    -- Sipariþ 7: Kazak
(8, 15, 1, 399.50),    -- Sipariþ 8: Mikrodalga
(8, 16, 1, 1499.50),   -- Sipariþ 8: Fýrýn
(9, 18, 4, 29.99),     -- Sipariþ 9: Þiir Kitabý (4 adet)
(10, 19, 1, 299.99),   -- Sipariþ 10: Basketbol Topu
(10, 20, 1, 199.99);   -- Sipariþ 10: Yoga Matý
-----------------------------------------------------------

--STOK AZALTMA (OTOMATÝK)
CREATE TRIGGER trg_StokAzalt
ON SIPARIS_DETAY
AFTER INSERT
AS
BEGIN
    UPDATE U
    SET Stok = U.Stok - I.Adet
    FROM URUN U
    INNER JOIN inserted I ON U.ID = I.Urun_Id;
END;

---------------------------------------------------------------------------------------------------------

