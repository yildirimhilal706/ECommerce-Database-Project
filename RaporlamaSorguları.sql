-- En çok sipariþ veren 5 müþteri
SELECT TOP 5
m.ID,m.Ad,m.Soyad, COUNT (*) AS siparis_sayisi
FROM SIPARIS s
INNER JOIN MUSTERI m ON m.ID = s.ID
GROUP BY m.ID,m.Ad,m.Soyad
ORDER BY siparis_sayisi DESC, m.Ad;
--------------------------------------------------------------------
--EN ÇOK SATILAN ÜRÜNLER
SELECT TOP 5
    u.ID,
    u.Ad,
    SUM(sd.Adet) AS Toplam_Satis_Adeti,
    COUNT(sd.Siparis_ID) AS Toplam_Siparis_Sayisi
FROM URUN u
JOIN SIPARIS_DETAY sd ON u.ID = sd.Urun_Id
GROUP BY u.ID, u.Ad
ORDER BY Toplam_Satis_Adeti DESC;
-------------------------------------------------
--En yüksek cirosu olan satýcýlar
SELECT TOP 5
    s.Ad AS Satici_Adi,
    s.Adres,
    SUM(sd.Adet * sd.Fiyat) AS Toplam_Ciro,
    COUNT(DISTINCT sd.Siparis_ID) AS Siparis_Sayisi,
    COUNT(DISTINCT sd.Urun_Id) AS Urun_Cesit_Sayisi
FROM SATICI s
JOIN URUN u ON s.ID = u.Satici_Id
JOIN SIPARIS_DETAY sd ON u.ID = sd.Urun_Id
GROUP BY s.Ad, s.Adres
ORDER BY Toplam_Ciro DESC;
--------------------------------------------------------------
-- Þehirlere göre müþteri sayýsý
SELECT 
    Sehir,
    COUNT(*) AS Musteri_Sayisi
FROM MUSTERI
GROUP BY Sehir
ORDER BY Musteri_Sayisi DESC;
---------------------------------------------------------
--Kategori bazlý toplam satýþlar.
SELECT 
    k.Ad AS Kategori_Adi,
    SUM(sd.Adet * sd.Fiyat) AS Toplam_Ciro
FROM KATEGORI k
JOIN URUN u ON k.ID = u.Kategori_ID
JOIN SIPARIS_DETAY sd ON u.ID = sd.Urun_Id
GROUP BY k.Ad
ORDER BY Toplam_Ciro DESC;
---------------------------------------------------------
--Aylara göre sipariþ sayýsý
SELECT 
    YEAR(Tarih) AS Yil,
    DATENAME(MONTH, Tarih) AS Ay_Adi,
    COUNT(*) AS Siparis_Sayisi,
    SUM(Toplam_Tutar) AS Toplam_Ciro,
    AVG(Toplam_Tutar) AS Ortalama_Siparis_Tutari
FROM SIPARIS
GROUP BY YEAR(Tarih), DATENAME(MONTH, Tarih), MONTH(Tarih)
ORDER BY Yil DESC, MONTH(Tarih) DESC;
---------------------------------------------------------------------
--Hiç sipariþ vermemiþ müþteriler
SELECT 
    s.ID AS Siparis_No,
    s.Tarih,
    m.Ad + ' ' + m.Soyad AS Musteri_Adi,
    m.Email,
    m.Sehir,
    u.Ad AS Urun_Adi,
    sd.Adet,
    sd.Fiyat AS Birim_Fiyat,
    (sd.Adet * sd.Fiyat) AS Toplam_Tutar,
    k.Ad AS Kategori,
    sat.Ad AS Satici_Adi,
    s.Odeme_Turu
FROM SIPARIS s
JOIN MUSTERI m ON s.Musteri_Id = m.ID
JOIN SIPARIS_DETAY sd ON s.ID = sd.Siparis_ID
JOIN URUN u ON sd.Urun_Id = u.ID
JOIN KATEGORI k ON u.Kategori_ID = k.ID
JOIN SATICI sat ON u.Satici_Id = sat.ID
ORDER BY s.Tarih DESC;
------------------------------------------------------------
--HÝÇ SATILMAMIÞ ÜRÜNLER
SELECT 
    u.ID,
    u.Ad AS Urun_Adi,
    u.Fiyat,
    u.Stok,
    k.Ad AS Kategori,
    sat.Ad AS Satici
FROM URUN u
JOIN KATEGORI k ON u.Kategori_ID = k.ID
JOIN SATICI sat ON u.Satici_Id = sat.ID
LEFT JOIN SIPARIS_DETAY sd ON u.ID = sd.Urun_Id
WHERE sd.Urun_Id IS NULL;
----------------------------------------------------------------
-- En çok kazanç saðlayan ilk 3 kategori
SELECT TOP 3
    k.Ad AS Kategori_Adi,
    SUM(sd.Adet * sd.Fiyat) AS Toplam_Kazanc,
    COUNT(DISTINCT sd.Siparis_ID) AS Siparis_Sayisi,
    SUM(sd.Adet) AS Toplam_Satis_Adeti
FROM KATEGORI k
JOIN URUN u ON k.ID = u.Kategori_ID
JOIN SIPARIS_DETAY sd ON u.ID = sd.Urun_Id
GROUP BY k.Ad
ORDER BY Toplam_Kazanc DESC;
-------------------------------------------------------------
--Ortalama sipariþ tutarýný geçen sipariþleri bul
SELECT 
    s.ID AS Siparis_No,
    m.Ad + ' ' + m.Soyad AS Musteri_Adi,
    s.Tarih,
    s.Toplam_Tutar,
    (SELECT AVG(Toplam_Tutar) FROM SIPARIS) AS Ortalama_Siparis_Tutari
FROM SIPARIS s
JOIN MUSTERI m ON s.Musteri_Id = m.ID
WHERE s.Toplam_Tutar > (SELECT AVG(Toplam_Tutar) FROM SIPARIS)
ORDER BY s.Toplam_Tutar DESC;
-------------------------------------------------------------------------------------
-- En az bir kez elektronik ürün satýn alan müþteriler
SELECT DISTINCT
    m.ID,
    m.Ad,
    m.Soyad,
    m.Email,
    m.Sehir,
    COUNT(DISTINCT s.ID) AS Elektronik_Siparis_Sayisi
FROM MUSTERI m
JOIN SIPARIS s ON m.ID = s.Musteri_Id
JOIN SIPARIS_DETAY sd ON s.ID = sd.Siparis_ID
JOIN URUN u ON sd.Urun_Id = u.ID
JOIN KATEGORI k ON u.Kategori_ID = k.ID
WHERE k.Ad = 'Elektronik'
GROUP BY m.ID, m.Ad, m.Soyad, m.Email, m.Sehir
ORDER BY Elektronik_Siparis_Sayisi DESC;