/* =====================================================================
   MSSQL (SQL Server) - T-SQL ÖZET DOSYASI
   ---------------------------------------------------------------------
   Nasıl kullanılır?
   1) SSMS'i aç, sunucuya bağlan.
   2) File > Open > File... ile bu dosyayı aç (veya Ctrl+O).
   3) Önce "BÖLÜM 0: HAZIRLIK" kısmını seçip F5'e bas.
   4) Sonra her örneği tek tek seçip F5 ile çalıştır.
      Seçili kısım varsa sadece o kısım çalışır.
   Not: Dosyanın tamamı da F5 ile hatasız çalışır.
   ===================================================================== */


/* =====================================================================
   BÖLÜM 0: HAZIRLIK - VERİTABANI VE ÖRNEK TABLOLAR
   ===================================================================== */

USE master;
GO

-- Veritabanı yoksa oluşturur.
-- COLLATE Turkish_CI_AS: Türkçe sıralama ve karşılaştırma kuralları kullanılır.
-- CI = büyük/küçük harf duyarsız, AS = aksan duyarlı (ç ile c farklı)
IF DB_ID('MagazaDB') IS NULL
    CREATE DATABASE MagazaDB COLLATE Turkish_CI_AS;
GO

USE MagazaDB;   -- Bundan sonraki komutlar MagazaDB içinde çalışır
GO

-- Dosya tekrar çalıştırılabilsin diye eski nesneleri siler
DROP TRIGGER   IF EXISTS trg_SiparisStokDus;
DROP VIEW      IF EXISTS v_UrunKategori;
DROP PROCEDURE IF EXISTS KategoriUrunleri, UrunEkle, FiyatArtir;
DROP FUNCTION  IF EXISTS dbo.KdvliFiyat, dbo.KategoriyeGoreUrunler;
DROP TABLE     IF EXISTS siparisler, urunler, kategoriler, personel, kargo,
                         tablo, tablo2, deneme, altertablo, checktablo, notlar, ogrenciler;
GO


-- ---------------- Tablolar ----------------

CREATE TABLE kategoriler (
    id  INT IDENTITY(1,1) PRIMARY KEY,     -- 1'den başlar, 1'er artar
    ad  NVARCHAR(30) NOT NULL
);

CREATE TABLE urunler (
    id           INT IDENTITY(1,1) PRIMARY KEY,
    ad           NVARCHAR(40) NOT NULL,
    kategori_id  INT NULL REFERENCES kategoriler(id),   -- Foreign Key
    fiyat        DECIMAL(8,2) NOT NULL,
    stok         INT NOT NULL DEFAULT 0,
    CONSTRAINT ck_urunler_stok CHECK (stok >= 0)        -- stok eksi olamaz
);

CREATE TABLE personel (
    id            INT IDENTITY(1,1) PRIMARY KEY,
    ad            NVARCHAR(30) NOT NULL,
    soyad         NVARCHAR(30) NOT NULL,
    unvan         NVARCHAR(10),
    dogum_tarihi  DATE,
    maas          DECIMAL(10,2)
);

CREATE TABLE kargo (
    id         INT IDENTITY(1,1) PRIMARY KEY,
    firma_adi  NVARCHAR(40) NOT NULL,
    telefon    NVARCHAR(20)
);

CREATE TABLE siparisler (
    id           INT IDENTITY(1,1) PRIMARY KEY,
    personel_id  INT NOT NULL REFERENCES personel(id),
    urun_id      INT NOT NULL REFERENCES urunler(id),
    adet         INT NOT NULL,
    tarih        DATE NOT NULL
);
GO


-- ---------------- Veriler ----------------
-- N'...' : Türkçe karakterli metinlerin başına N konur (NVARCHAR için).

INSERT INTO kategoriler (ad) VALUES
    (N'İçecek'), (N'Atıştırmalık'), (N'Süt Ürünleri'), (N'Temizlik'), (N'Kahvaltılık'),
    (N'Dondurulmuş'), (N'Konserve'), (N'Baharat'), (N'Kırtasiye');

INSERT INTO urunler (ad, kategori_id, fiyat, stok) VALUES
    (N'Çay',        1,  45.00, 100), (N'Ayran',   1,  15.00, 200),
    (N'Cips',       2,  30.00, 150), (N'Bisküvi', 2,  20.00, 300),
    (N'Süt',        3,  35.00,  80), (N'Peynir',  3, 180.00,  40),
    (N'Deterjan',   4, 250.00,  25), (N'Bal',     5, 400.00,  15),
    (N'Zeytin',     5, 150.00,  60), (N'Pizza',   6, 120.00,  30),
    (N'Ton Balığı', 7,  90.00,  50), (N'Kekik',   8,  20.00,   0),
    (N'Defter',  NULL,  40.00,  70);          -- kategorisi yok

INSERT INTO personel (ad, soyad, unvan, dogum_tarihi, maas) VALUES
    (N'Ahmet',  N'Yılmaz', N'Bay',   '1960-03-12', 45000),
    (N'Ayşe',   N'Demir',  N'Bayan', '1985-07-25', 38000),
    (N'Mehmet', N'Kaya',   N'Bay',   '1990-01-05', 32000),
    (N'Zeynep', N'Çelik',  N'Bayan', '1958-11-30', 52000),
    (N'Burak',  N'Aydın',  N'Bay',   '1995-06-18', 28000),
    (N'Elif',   N'Şahin',  N'Bayan', '1988-09-02', 35000),
    (N'Kerem',  N'Arslan', N'Bay',   '1970-04-22', 41000),
    (N'Ebru',   N'Koç',    N'Bayan', '1992-12-14', 30000);

INSERT INTO kargo (firma_adi, telefon) VALUES
    (N'Hızlı Kargo', '0212 111 11 11'),
    (N'Deniz Kargo', '0216 222 22 22');

INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES
    (1,  1, 10, '2025-01-05'), (2,  3,  5, '2025-01-12'), (1,  6,  2, '2025-01-20'),
    (3,  8,  1, '2025-02-03'), (2,  7,  3, '2025-02-14'), (4,  5, 12, '2025-02-20'),
    (1, 10,  4, '2025-03-02'), (5,  2, 20, '2025-03-15'), (3,  9,  2, '2025-03-28'),
    (2,  1,  6, '2025-04-04'), (6, 11,  8, '2025-04-18'), (1,  8,  2, '2025-05-09'),
    (4,  6,  3, '2025-05-21'), (3,  4, 15, '2025-06-01'), (2, 12, 10, '2025-06-11');
GO


/* =====================================================================
   BÖLÜM 1: SEÇME (SELECT)
   ===================================================================== */

-- select ile from arası: getirilecek sütunlar. * : tüm sütunlar
SELECT * FROM urunler;

-- sadece istenen sütunlar
SELECT ad, fiyat FROM urunler;

-- AS: sütuna takma ad verir
SELECT ad AS urun_adi, fiyat AS birim_fiyat FROM urunler;

-- hesaplanmış sütun
SELECT ad, fiyat, fiyat * 1.20 AS kdvli_fiyat FROM urunler;

-- metin birleştirme: + veya CONCAT
SELECT ad + ' ' + soyad AS ad_soyad FROM personel;
SELECT CONCAT(ad, ' ', soyad) AS ad_soyad FROM personel;   -- NULL'u boş kabul eder

-- DISTINCT: tekrar edenleri teke indirir
SELECT DISTINCT unvan FROM personel;


/* =====================================================================
   BÖLÜM 2: FİLTRELEME (WHERE)
   ===================================================================== */

-- where: şartı sağlayan satırları getirir (if gibi çalışır)
SELECT * FROM personel WHERE id = 1;
SELECT * FROM urunler  WHERE fiyat > 100;
SELECT * FROM urunler  WHERE fiyat <> 20;               -- eşit değil (!= de olur)

-- AND: iki şart da doğru olmalı. OR: biri doğru olsa yeter
SELECT * FROM urunler WHERE fiyat > 30 AND stok > 50;
SELECT * FROM urunler WHERE kategori_id = 1 OR kategori_id = 2;

-- BETWEEN: arasındakiler (uçlar dahil)
SELECT * FROM personel WHERE id BETWEEN 2 AND 5;
SELECT * FROM personel WHERE id NOT BETWEEN 2 AND 5;

-- IN: listedeki değerlerden biri (çok OR yazmak yerine)
SELECT * FROM urunler WHERE kategori_id IN (1, 2, 3) ORDER BY kategori_id;

-- LIKE: metin içinde arama
--   %  : herhangi sayıda karakter
--   _  : tam olarak bir karakter
--   [] : köşeli parantezdeki harflerden biri (sadece MSSQL)
SELECT * FROM personel WHERE ad LIKE 'A%';        -- A ile başlayanlar
SELECT * FROM personel WHERE ad LIKE '%e%';       -- içinde e geçenler
SELECT * FROM personel WHERE ad NOT LIKE '%e%';   -- içinde e geçmeyenler
SELECT * FROM personel WHERE ad LIKE '_e%';       -- 2. harfi e olanlar
SELECT * FROM personel WHERE ad LIKE '[AE]%';     -- A veya E ile başlayanlar

-- IS NULL / IS NOT NULL: boşluk kontrolü (= NULL çalışmaz!)
SELECT * FROM urunler WHERE kategori_id IS NULL;
SELECT * FROM urunler WHERE kategori_id IS NOT NULL;


/* =====================================================================
   BÖLÜM 3: SIRALAMA VE SINIRLAMA
   ===================================================================== */

-- ORDER BY: sıralar. ASC: küçükten büyüğe (varsayılan), DESC: büyükten küçüğe
SELECT * FROM urunler ORDER BY fiyat ASC;
SELECT * FROM urunler ORDER BY fiyat DESC;
SELECT * FROM urunler ORDER BY kategori_id ASC, fiyat DESC;   -- önce kategori, sonra fiyat

-- TOP: ilk n satır
SELECT TOP 3 ad, fiyat FROM urunler ORDER BY fiyat DESC;      -- en pahalı 3 ürün

-- TOP PERCENT: satırların yüzdesi
SELECT TOP 50 PERCENT ad FROM kategoriler;

-- WITH TIES: son satırla aynı değere sahip olanlar da gelir (ORDER BY zorunlu)
SELECT TOP 2 WITH TIES ad, fiyat FROM urunler ORDER BY fiyat;  -- 3 satır gelir (20.00 iki tane)

-- OFFSET - FETCH: baştan n satır atla, sonraki m satırı getir (ORDER BY zorunlu)
-- Sayfalama için kullanılır
SELECT id, ad FROM kategoriler ORDER BY id OFFSET 5 ROWS FETCH NEXT 3 ROWS ONLY;


/* =====================================================================
   BÖLÜM 4: TOPLAMA FONKSİYONLARI VE GRUPLAMA
   ===================================================================== */

SELECT COUNT(*)           AS urun_sayisi   FROM urunler;   -- satır sayısı
SELECT COUNT(kategori_id) AS kategorili    FROM urunler;   -- NULL olmayanları sayar
SELECT SUM(stok)          AS toplam_stok   FROM urunler;
SELECT AVG(fiyat)         AS ortalama      FROM urunler;
SELECT MIN(fiyat) AS en_ucuz, MAX(fiyat) AS en_pahali FROM urunler;

-- GROUP BY: aynı değerleri gruplar, her grup için hesap yapar
SELECT unvan, COUNT(*) AS kisi_sayisi FROM personel GROUP BY unvan;

SELECT kategori_id, COUNT(*) AS urun_sayisi, AVG(fiyat) AS ort_fiyat
FROM urunler
GROUP BY kategori_id;

-- WHERE: gruplamadan ÖNCE satırları süzer
-- HAVING: gruplamadan SONRA grupları süzer
SELECT kategori_id, COUNT(*) AS adet
FROM urunler
WHERE fiyat > 20
GROUP BY kategori_id
HAVING COUNT(*) > 1;

-- Koşullu sayma
SELECT COUNT(CASE WHEN unvan = N'Bay'   THEN 1 END) AS bay,
       COUNT(CASE WHEN unvan = N'Bayan' THEN 1 END) AS bayan
FROM personel;

-- STRING_AGG: grup içindeki metinleri yan yana birleştirir
SELECT kategori_id, STRING_AGG(ad, ', ') AS urunler
FROM urunler
GROUP BY kategori_id;


/* =====================================================================
   BÖLÜM 5: JOIN (TABLO BİRLEŞTİRME)
   ===================================================================== */

-- INNER JOIN (kısaca JOIN): sadece eşleşenler. Kategorisi olmayan Defter gelmez.
SELECT u.ad AS urun, k.ad AS kategori
FROM urunler u
INNER JOIN kategoriler k ON u.kategori_id = k.id;

-- LEFT JOIN: soldaki tablonun tamamı. Defter gelir, kategorisi NULL olur.
SELECT u.ad AS urun, k.ad AS kategori
FROM urunler u
LEFT JOIN kategoriler k ON u.kategori_id = k.id;

-- RIGHT JOIN: sağdaki tablonun tamamı. Ürünü olmayan Kırtasiye gelir.
SELECT u.ad AS urun, k.ad AS kategori
FROM urunler u
RIGHT JOIN kategoriler k ON u.kategori_id = k.id;

-- FULL OUTER JOIN: iki tablonun tamamı
SELECT u.ad AS urun, k.ad AS kategori
FROM urunler u
FULL OUTER JOIN kategoriler k ON u.kategori_id = k.id;

-- Üç tablo birleştirme: hangi personel hangi ürünü kaç adet sattı?
SELECT p.ad + ' ' + p.soyad AS personel, u.ad AS urun, s.adet, s.tarih
FROM siparisler s
JOIN personel p ON s.personel_id = p.id
JOIN urunler  u ON s.urun_id     = u.id
ORDER BY s.tarih;

-- Hiç satış yapmayan personel (LEFT JOIN + IS NULL)
SELECT p.ad, p.soyad
FROM personel p
LEFT JOIN siparisler s ON s.personel_id = p.id
WHERE s.id IS NULL;


/* =====================================================================
   BÖLÜM 6: ALT SORGU (SUBQUERY)
   ===================================================================== */

-- Fiyatı ortalamanın üzerinde olan ürünler
SELECT ad, fiyat FROM urunler
WHERE fiyat > (SELECT AVG(fiyat) FROM urunler);

-- Hiç satılmamış ürünler (NOT IN)
SELECT ad FROM urunler
WHERE id NOT IN (SELECT urun_id FROM siparisler);

-- EXISTS: alt sorgu en az bir satır döndürüyorsa doğru kabul edilir
SELECT k.ad FROM kategoriler k
WHERE EXISTS (SELECT 1 FROM urunler u WHERE u.kategori_id = k.id);


/* =====================================================================
   BÖLÜM 7: UNION, INTERSECT, EXCEPT
   ===================================================================== */

CREATE TABLE deneme (
    a NVARCHAR(20),
    b NVARCHAR(20),
    c NVARCHAR(20),
    d NVARCHAR(20)
);
INSERT INTO deneme (a, b, c, d) VALUES ('aa', 'aa', 'aa', 'cc');

-- UNION: alt alta ekler, tekrar edenleri teke indirir
SELECT a FROM deneme UNION
SELECT d FROM deneme;

-- UNION ALL: tekilleştirmeden alt alta ekler
SELECT a FROM deneme UNION ALL
SELECT b FROM deneme;

-- Kural: iki sorgudaki sütun sayısı ve tipleri uyumlu olmalı
SELECT ad FROM personel UNION SELECT firma_adi FROM kargo;

-- INTERSECT: iki sorguda da olanlar, EXCEPT: ilkinde olup ikincide olmayanlar
SELECT kategori_id FROM urunler INTERSECT SELECT id FROM kategoriler;
SELECT id FROM kategoriler EXCEPT SELECT kategori_id FROM urunler;   -- ürünü olmayan kategori


/* =====================================================================
   BÖLÜM 8: TABLO OLUŞTURMA VE SİLME
   ===================================================================== */

-- IDENTITY(1,1): eşsiz ve otomatik bir bir artar
CREATE TABLE tablo (
    id INT IDENTITY(1,1) PRIMARY KEY,
    a  NVARCHAR(15),
    b  NVARCHAR(15),
    c  NVARCHAR(15),
    d  NVARCHAR(15)
);

CREATE TABLE tablo2 (
    id INT IDENTITY(1,1) PRIMARY KEY,
    a  NVARCHAR(15)
);

-- DROP: tabloyu yapısıyla birlikte tamamen siler
DROP TABLE tablo2;   -- Şebnem FERAH - HOŞÇAKAL


/* =====================================================================
   BÖLÜM 9: INSERT / UPDATE / DELETE / TRUNCATE
   ===================================================================== */

-- INSERT: tabloya satır ekler
INSERT INTO tablo (a, b, c, d) VALUES (N'vaz', N'geçtim', N'dün', N'yadan');

-- Birden çok satır tek seferde
INSERT INTO tablo (a, b) VALUES (N'bir', N'iki'), (N'üç', N'dört');

-- Sütun adları yazılmazsa, tüm sütunlara sırayla değer verilmelidir (IDENTITY hariç)
INSERT INTO kargo VALUES (N'Selamünaleyküm', '000000');

-- Eklenen satırın id'sini öğrenme
INSERT INTO tablo (a) VALUES (N'yeni');
SELECT SCOPE_IDENTITY() AS son_id;

-- OUTPUT: eklenen satırı hemen geri döndürür
INSERT INTO tablo (a) OUTPUT inserted.id, inserted.a VALUES (N'output ile');

-- SELECT ile ekleme: başka bir sorgunun sonucunu tabloya ekler
INSERT INTO tablo (a, b) SELECT ad, soyad FROM personel WHERE unvan = N'Bayan';

SELECT * FROM tablo;

-- UPDATE: satırları günceller. DİKKAT: WHERE yazmazsan TÜM satırlar değişir!
UPDATE kargo   SET telefon = '111111' WHERE telefon = '000000';
UPDATE urunler SET fiyat = fiyat + 5 WHERE id = 1;           -- sayıya ekleme
UPDATE urunler SET fiyat += 5, stok -= 1 WHERE id = 2;       -- kısa yazım
UPDATE urunler SET fiyat = fiyat * 1.10 WHERE kategori_id = 3; -- %10 zam

-- DELETE: satırları siler. DİKKAT: WHERE yazmazsan TÜM satırlar silinir!
DELETE FROM tablo WHERE a = N'yeni';
DELETE FROM tablo;                -- hepsini siler, id kaldığı yerden devam eder

-- TRUNCATE: tüm satırları hızlıca siler, id 1'den başlar. WHERE kullanılamaz.
TRUNCATE TABLE tablo;
INSERT INTO tablo (a) VALUES (N'ilk');
SELECT * FROM tablo;              -- id = 1


/* =====================================================================
   BÖLÜM 10: ALTER TABLE (TABLO YAPISINI DEĞİŞTİRME)
   ===================================================================== */

CREATE TABLE altertablo (
    id INT IDENTITY(1,1) PRIMARY KEY,
    a  NVARCHAR(4),
    b  NVARCHAR(15),
    c  NVARCHAR(20)
);

ALTER TABLE altertablo ADD d NVARCHAR(10);              -- sütun ekler
ALTER TABLE altertablo ALTER COLUMN a NVARCHAR(10);     -- veri tipini değiştirir
EXEC sp_rename 'altertablo.d', 'e', 'COLUMN';           -- sütun adını değiştirir
ALTER TABLE altertablo DROP COLUMN e;                   -- sütunu siler
GO

INSERT INTO altertablo (a, b, c) VALUES (N'veysel', N'ilos', N'kus');
SELECT * FROM altertablo;


/* =====================================================================
   BÖLÜM 11: KISITLAR (CONSTRAINT)
   ===================================================================== */
/*
   PRIMARY KEY : her satırda farklı ve boş olamaz
   FOREIGN KEY : başka tablodaki id'ye bağlar
   UNIQUE      : aynı değer iki kez yazılamaz
   CHECK       : şarta uymayan değer yazılamaz
   DEFAULT     : değer yazılmazsa varsayılan kullanılır
   NOT NULL    : boş bırakılamaz
*/

-- CHECK: tablo oluştururken
CREATE TABLE checktablo (
    a INT CONSTRAINT chk_sutuna CHECK (a > 20)
);
INSERT INTO checktablo (a) VALUES (21);
-- INSERT INTO checktablo (a) VALUES (15);   -- HATA: 20'den küçük

-- Sonradan kural ekleme / kaldırma
ALTER TABLE checktablo ADD CONSTRAINT uq_sutuna UNIQUE (a);
ALTER TABLE checktablo DROP CONSTRAINT uq_sutuna;

-- Yeni sütunu kurallarıyla birlikte ekleme ve birden çok kuralı kaldırma
ALTER TABLE checktablo ADD c INT CONSTRAINT chk_sutunc CHECK (c > 10)
                                  CONSTRAINT uq_sutunc UNIQUE;
ALTER TABLE checktablo DROP CONSTRAINT uq_sutunc, chk_sutunc;

-- Hepsi bir arada: öğrenci - not örneği
CREATE TABLE ogrenciler (
    id      INT IDENTITY(1,1) PRIMARY KEY,
    no      INT NOT NULL UNIQUE,
    ad      NVARCHAR(30) NOT NULL,
    sinif   TINYINT CHECK (sinif BETWEEN 9 AND 12),
    kayit   DATE DEFAULT GETDATE()
);

CREATE TABLE notlar (
    id          INT IDENTITY(1,1) PRIMARY KEY,
    ogrenci_id  INT NOT NULL,
    puan        TINYINT CHECK (puan <= 100),
    CONSTRAINT fk_notlar_ogrenci FOREIGN KEY (ogrenci_id)
        REFERENCES ogrenciler(id) ON DELETE CASCADE   -- öğrenci silinirse notları da silinir
);

INSERT INTO ogrenciler (no, ad, sinif) VALUES (101, N'Ali', 10), (102, N'Can', 11);
INSERT INTO notlar (ogrenci_id, puan) VALUES (1, 85), (1, 90), (2, 70);
SELECT * FROM ogrenciler;          -- kayit sütunu bugünün tarihiyle doldu
DELETE FROM ogrenciler WHERE id = 1;
SELECT * FROM notlar;              -- Ali'nin notları da silindi


/* =====================================================================
   BÖLÜM 12: CASE - IIF
   ===================================================================== */
/* Temel yapı
   CASE
       WHEN şart1 THEN sonuç1
       WHEN şart2 THEN sonuç2
       ELSE sonuç3
   END
*/
SELECT ad, fiyat,
    CASE
        WHEN fiyat < 50  THEN N'Ucuz'
        WHEN fiyat < 200 THEN N'Orta'
        ELSE N'Pahalı'
    END AS fiyat_grubu
FROM urunler;

-- IIF(şart, doğruysa, yanlışsa): tek şartlı kısa CASE
SELECT ad, stok, IIF(stok = 0, N'Tükendi', N'Var') AS durum FROM urunler;


/* =====================================================================
   BÖLÜM 13: NULL İŞLEMLERİ
   ===================================================================== */

-- ISNULL(değer, yerine): değer NULL ise ikinciyi döndürür
SELECT ad, ISNULL(kategori_id, 0) AS kategori FROM urunler;

-- COALESCE: listedeki ilk NULL olmayan değeri döndürür. Hepsi NULL ise NULL.
SELECT COALESCE(NULL, NULL, N'üçüncü', N'dördüncü') AS ilk_dolu;

SELECT u.ad, COALESCE(k.ad, N'Kategorisiz') AS kategori
FROM urunler u
LEFT JOIN kategoriler k ON u.kategori_id = k.id;

-- NULLIF(a, b): a = b ise NULL döndürür. Sıfıra bölme hatasını önler.
SELECT ad, fiyat / NULLIF(stok, 0) AS oran FROM urunler;


/* =====================================================================
   BÖLÜM 14: TÜR DÖNÜŞÜMÜ
   ===================================================================== */

-- CAST(ifade AS tip)
SELECT CAST(25.99 AS INT) + 4 AS sonuc;          -- 29 (ondalık KESİLİR: 25 + 4)
SELECT CAST('42' AS INT) + 8 AS sonuc;           -- 50
SELECT CAST(GETDATE() AS DATE) AS bugun;         -- sadece tarih kısmı

-- CONVERT(tip, ifade, stil): tarih biçimlendirmede kullanışlı
SELECT CONVERT(VARCHAR, GETDATE(), 104) AS tarih;   -- gg.aa.yyyy  ör: 15.03.2025
SELECT CONVERT(VARCHAR, GETDATE(), 103) AS tarih;   -- gg/aa/yyyy  ör: 15/03/2025
SELECT CONVERT(VARCHAR, GETDATE(), 120) AS tarih;   -- yyyy-aa-gg ss:dd:sn  ör: 2025-03-15 14:30:00
SELECT CONVERT(VARCHAR, CAST(1250.50 AS MONEY), 1) AS para;   -- 1,250.50

-- TRY_CAST: dönüşemezse hata vermez, NULL döndürür
SELECT TRY_CAST('abc' AS INT) AS sonuc;

-- FORMAT: Türkçe biçimlendirme
SELECT FORMAT(GETDATE(), 'dd MMMM yyyy dddd', 'tr-TR') AS tarih;  -- ör: 15 Mart 2025 Cumartesi
SELECT FORMAT(1250.5, 'N2', 'tr-TR') AS para;                    -- 1.250,50
SELECT FORMAT(1250.5, 'C', 'tr-TR')  AS para;                    -- ₺1.250,50


/* =====================================================================
   BÖLÜM 15: TARİH FONKSİYONLARI
   ===================================================================== */

SELECT GETDATE();                                  -- şu anki tarih ve saat
SELECT YEAR(GETDATE()), MONTH(GETDATE()), DAY(GETDATE());
SELECT DATEPART(WEEKDAY, GETDATE());               -- haftanın günü (sayı)
SELECT DATENAME(MONTH, GETDATE());                 -- ayın adı
SELECT DATEADD(DAY, 30, GETDATE());                -- 30 gün sonrası
SELECT DATEADD(MONTH, -1, GETDATE());              -- 1 ay öncesi
SELECT DATEDIFF(DAY, '2025-01-01', '2025-12-31');  -- iki tarih arası gün: 364
SELECT EOMONTH(GETDATE());                         -- ayın son günü

-- Yaşı 60'tan büyük olan veya unvanı Bay olan personel
-- (DATEDIFF yıl farkını verir, yaklaşık yaştır)
SELECT ad, soyad, DATEDIFF(YEAR, dogum_tarihi, GETDATE()) AS yas
FROM personel
WHERE unvan = N'Bay' OR DATEDIFF(YEAR, dogum_tarihi, GETDATE()) > 60;

-- 2025 Mart ayındaki siparişler
SELECT * FROM siparisler WHERE tarih >= '2025-03-01' AND tarih < '2025-04-01';

-- Aylara göre satış adedi
SELECT MONTH(tarih) AS ay, SUM(adet) AS toplam_adet
FROM siparisler
GROUP BY MONTH(tarih)
ORDER BY ay;


/* =====================================================================
   BÖLÜM 16: METİN FONKSİYONLARI
   ===================================================================== */

SELECT UPPER(ad), LOWER(soyad), LEN(soyad) FROM personel;
SELECT LEFT('Denizcilik', 5);                   -- Deniz
SELECT RIGHT('Denizcilik', 4);                  -- ilik
SELECT SUBSTRING('Denizcilik', 1, 5);           -- Deniz (1. karakterden 5 tane)
SELECT TRIM('   boşluk   ');                    -- baş ve sondaki boşlukları siler
SELECT REPLACE('deneme', 'e', 'a');             -- danama
SELECT CHARINDEX('z', 'Deniz');                 -- 5 (z kaçıncı karakter?)
SELECT REVERSE('kitap');                        -- patik
SELECT REPLICATE('*', 5);                       -- *****
SELECT ad, LEFT(soyad, 1) + '.' AS kisaltma FROM personel;   -- Ahmet Y.


/* =====================================================================
   BÖLÜM 17: MATEMATİK FONKSİYONLARI
   ===================================================================== */

SELECT ROUND(123.456, 2);     -- 123.460
SELECT CEILING(4.1);          -- 5 (yukarı yuvarlar)
SELECT FLOOR(4.9);            -- 4 (aşağı yuvarlar)
SELECT ABS(-7);               -- 7 (mutlak değer)
SELECT POWER(2, 10);          -- 1024
SELECT SQRT(144);             -- 12
SELECT 17 % 5;                -- 2 (bölümden kalan)
SELECT 7 / 2, 7 / 2.0;        -- 3 ve 3.5 (tam sayı bölmesi dikkat!)


/* =====================================================================
   BÖLÜM 18: PENCERE FONKSİYONLARI (OVER)
   ===================================================================== */

-- ROW_NUMBER: sıra numarası verir
SELECT ROW_NUMBER() OVER (ORDER BY fiyat DESC) AS sira, ad, fiyat FROM urunler;

-- RANK: eşit değerlere aynı sırayı verir. PARTITION BY: her grup için ayrı sıralar
SELECT kategori_id, ad, fiyat,
       RANK() OVER (PARTITION BY kategori_id ORDER BY fiyat DESC) AS kategori_sirasi
FROM urunler
WHERE kategori_id IS NOT NULL;

-- Satırları gruplamadan toplam yanına yazma
SELECT ad, fiyat,
       SUM(fiyat) OVER () AS genel_toplam,
       CAST(fiyat * 100 / SUM(fiyat) OVER () AS DECIMAL(5,2)) AS yuzde
FROM urunler;


/* =====================================================================
   BÖLÜM 19: CTE (WITH)
   ===================================================================== */

-- WITH ile sorguya isim verip sonra tablo gibi kullanırız
WITH personel_ciro AS (
    SELECT s.personel_id, SUM(s.adet * u.fiyat) AS ciro
    FROM siparisler s
    JOIN urunler u ON u.id = s.urun_id
    GROUP BY s.personel_id
)
SELECT p.ad, p.soyad, pc.ciro
FROM personel_ciro pc
JOIN personel p ON p.id = pc.personel_id
WHERE pc.ciro > 1000;


/* =====================================================================
   BÖLÜM 20: VIEW (SANAL TABLO)
   ===================================================================== */
GO
-- CREATE VIEW, kendi komut grubunda (GO arasında) tek başına olmalıdır
CREATE OR ALTER VIEW v_UrunKategori AS
SELECT u.id, u.ad AS urun, COALESCE(k.ad, N'-') AS kategori, u.fiyat, u.stok
FROM urunler u
LEFT JOIN kategoriler k ON u.kategori_id = k.id;
GO

SELECT * FROM v_UrunKategori WHERE fiyat > 100;   -- tablo gibi kullanılır


/* =====================================================================
   BÖLÜM 21: INDEX
   ===================================================================== */

-- Aramayı hızlandırır. Sık aranan sütunlara konur.
CREATE INDEX ix_personel_soyad ON personel (soyad);
CREATE UNIQUE INDEX ux_kargo_firma ON kargo (firma_adi);   -- aynı firma iki kez yazılamaz
DROP INDEX ix_personel_soyad ON personel;


/* =====================================================================
   BÖLÜM 22: DEĞİŞKENLER, IF, WHILE (T-SQL PROGRAMLAMA)
   ===================================================================== */

DECLARE @enPahali DECIMAL(8,2);
SELECT @enPahali = MAX(fiyat) FROM urunler;
PRINT N'En pahalı ürünün fiyatı: ' + CAST(@enPahali AS NVARCHAR(20));   -- Messages sekmesinde

DECLARE @stokSayisi INT = (SELECT COUNT(*) FROM urunler WHERE stok = 0);
IF @stokSayisi > 0
    PRINT N'Stoğu biten ürün var!';
ELSE
    PRINT N'Tüm ürünler stokta.';

DECLARE @sayac INT = 1;
WHILE @sayac <= 5
BEGIN
    PRINT @sayac;
    SET @sayac += 1;
END
GO


/* =====================================================================
   BÖLÜM 23: STORED PROCEDURE (SAKLI YORDAM)
   ===================================================================== */

-- Parametreli prosedür
CREATE OR ALTER PROCEDURE KategoriUrunleri
    @kategoriId INT
AS
BEGIN
    SELECT ad, fiyat, stok FROM urunler WHERE kategori_id = @kategoriId;
END
GO

EXEC KategoriUrunleri @kategoriId = 1;
EXEC KategoriUrunleri 3;
GO

-- Kayıt ekleyen prosedür (varsayılan değerli parametre)
CREATE OR ALTER PROCEDURE UrunEkle
    @ad NVARCHAR(40),
    @fiyat DECIMAL(8,2),
    @kategoriId INT = NULL,
    @stok INT = 0
AS
BEGIN
    INSERT INTO urunler (ad, kategori_id, fiyat, stok) VALUES (@ad, @kategoriId, @fiyat, @stok);
    SELECT SCOPE_IDENTITY() AS yeni_id;
END
GO

EXEC UrunEkle @ad = N'Kalem', @fiyat = 10, @kategoriId = 9, @stok = 500;
GO

-- Kategoriye zam yapan prosedür
CREATE OR ALTER PROCEDURE FiyatArtir
    @kategoriId INT,
    @yuzde DECIMAL(5,2)
AS
BEGIN
    UPDATE urunler SET fiyat = fiyat * (1 + @yuzde / 100) WHERE kategori_id = @kategoriId;
    PRINT CAST(@@ROWCOUNT AS NVARCHAR(10)) + N' ürün güncellendi.';
END
GO

EXEC FiyatArtir @kategoriId = 2, @yuzde = 10;
GO


/* =====================================================================
   BÖLÜM 24: FONKSİYON
   ===================================================================== */

-- Tek değer döndüren (scalar) fonksiyon
CREATE OR ALTER FUNCTION dbo.KdvliFiyat (@fiyat DECIMAL(10,2))
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @fiyat * 1.20;
END
GO

SELECT ad, fiyat, dbo.KdvliFiyat(fiyat) AS kdvli FROM urunler;   -- dbo. yazmak zorunlu
GO

-- Tablo döndüren fonksiyon
CREATE OR ALTER FUNCTION dbo.KategoriyeGoreUrunler (@kategoriId INT)
RETURNS TABLE
AS
RETURN (SELECT id, ad, fiyat FROM urunler WHERE kategori_id = @kategoriId);
GO

SELECT * FROM dbo.KategoriyeGoreUrunler(5);


/* =====================================================================
   BÖLÜM 25: TRANSACTION VE HATA YAKALAMA
   ===================================================================== */

-- Elle kontrol: ROLLBACK ile geri alma
BEGIN TRANSACTION;
    UPDATE urunler SET fiyat = 0;        -- tüm fiyatlar 0 oldu
    SELECT ad, fiyat FROM urunler;       -- 0 görünür
ROLLBACK;                                -- geri alındı
SELECT ad, fiyat FROM urunler;           -- eski fiyatlar geri geldi

-- TRY - CATCH: hata olursa otomatik geri al
BEGIN TRY
    BEGIN TRANSACTION;
        INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES (1, 8, 1000, GETDATE());
        UPDATE urunler SET stok = stok - 1000 WHERE id = 8;   -- stok eksiye düşer, CHECK hatası!
    COMMIT;
    PRINT N'Satış tamamlandı.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;
    PRINT N'Hata oluştu, işlem geri alındı: ' + ERROR_MESSAGE();
END CATCH;

SELECT COUNT(*) AS siparis_sayisi FROM siparisler;   -- sipariş de eklenmedi: 15
GO


/* =====================================================================
   BÖLÜM 26: TRIGGER (TETİKLEYİCİ)
   ===================================================================== */
-- inserted : eklenen / güncellenen satırların yeni hali
-- deleted  : silinen / güncellenen satırların eski hali

CREATE OR ALTER TRIGGER trg_SiparisStokDus
ON siparisler
AFTER INSERT
AS
BEGIN
    UPDATE u
    SET u.stok = u.stok - i.adet
    FROM urunler u
    JOIN inserted i ON u.id = i.urun_id;
END
GO

SELECT ad, stok FROM urunler WHERE id = 1;     -- stok: 100
INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES (2, 1, 5, GETDATE());
SELECT ad, stok FROM urunler WHERE id = 1;     -- stok: 95 (trigger düşürdü)
GO


/* =====================================================================
   BÖLÜM 27: İLERİ ÖRNEK SORGULAR
   ===================================================================== */

-- 1) 2025 yılında 2'den fazla sipariş alan personel
SELECT p.ad, p.soyad, COUNT(*) AS siparis
FROM personel p
JOIN siparisler s ON p.id = s.personel_id
WHERE s.tarih BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY p.ad, p.soyad
HAVING COUNT(*) > 2;

-- 2) Personel cirosu, para biçiminde
SELECT p.ad, p.soyad,
       FORMAT(SUM(u.fiyat * s.adet), 'N2', 'tr-TR') AS ciro
FROM personel p
JOIN siparisler s ON p.id = s.personel_id
JOIN urunler  u ON u.id = s.urun_id
GROUP BY p.ad, p.soyad
ORDER BY SUM(u.fiyat * s.adet) DESC;

-- 3) Performans raporu (CASE + GROUP BY)
SELECT p.ad + ' ' + p.soyad AS ad_soyad,
       COUNT(*) AS siparis_sayisi,
       SUM(u.fiyat * s.adet) AS ciro,
       CASE
           WHEN SUM(u.fiyat * s.adet) < 500  THEN N'Gelişmeli'
           WHEN SUM(u.fiyat * s.adet) < 1500 THEN N'Normal'
           ELSE N'Süperstar'
       END AS performans
FROM personel p
JOIN siparisler s ON p.id = s.personel_id
JOIN urunler  u ON u.id = s.urun_id
GROUP BY p.ad, p.soyad
ORDER BY ciro DESC;

-- 4) Her kategorinin en pahalı ürünü
WITH sirali AS (
    SELECT k.ad AS kategori, u.ad AS urun, u.fiyat,
           ROW_NUMBER() OVER (PARTITION BY k.id ORDER BY u.fiyat DESC) AS sira
    FROM urunler u
    JOIN kategoriler k ON k.id = u.kategori_id
)
SELECT kategori, urun, fiyat FROM sirali WHERE sira = 1;


/* =====================================================================
   BÖLÜM 28: SİSTEM BİLGİSİ SORGULARI
   ===================================================================== */

SELECT @@VERSION;                         -- SQL Server sürümü
SELECT DB_NAME() AS aktif_veritabani;     -- hangi veritabanındayım?
SELECT name FROM sys.databases;           -- tüm veritabanları
SELECT name FROM sys.tables;              -- bu veritabanındaki tablolar
EXEC sp_help 'urunler';                   -- tablonun yapısı (Alt+F1 ile aynı)
SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'urunler';


/* =====================================================================
   BÖLÜM 29: KULLANICI, YETKİ VE YEDEKLEME (ELLE ÇALIŞTIRILIR)
   ---------------------------------------------------------------------
   Bu kısımdaki komutlar sunucu ayarlarını değiştirir ve dosya yazar.
   Bu yüzden yorum içindedir. Denemek için seçip Ctrl+K, Ctrl+U ile
   yorumu kaldır, sonra çalıştır.
   ===================================================================== */

-- 1) Sunucuya giriş hesabı (LOGIN) oluştur
-- CREATE LOGIN ogrenci WITH PASSWORD = 'Guclu.Sifre123';

-- 2) Bu hesaba veritabanında kullanıcı (USER) oluştur
-- USE MagazaDB;
-- CREATE USER ogrenci FOR LOGIN ogrenci;

-- 3) Yetki ver / geri al
-- GRANT SELECT ON dbo.urunler TO ogrenci;             -- sadece okuyabilir
-- GRANT INSERT, UPDATE ON dbo.urunler TO ogrenci;
-- REVOKE INSERT, UPDATE ON dbo.urunler FROM ogrenci;
-- ALTER ROLE db_datareader ADD MEMBER ogrenci;          -- tüm tabloları okuyabilir

-- 4) Silme
-- DROP USER ogrenci;
-- DROP LOGIN ogrenci;

-- 5) Yedek alma (.bak dosyası SQL Server'ın Backup klasörüne yazılır)
-- BACKUP DATABASE MagazaDB TO DISK = 'MagazaDB.bak' WITH INIT;

-- 6) Yedekten geri yükleme (önce başka veritabanına geç)
-- USE master;
-- RESTORE DATABASE MagazaDB FROM DISK = 'MagazaDB.bak' WITH REPLACE;


/* =====================================================================
   VERİ TİPLERİ ÖZETİ
   ---------------------------------------------------------------------
   INT            : tam sayı (-2 milyar ile +2 milyar arası)
   BIGINT         : çok büyük tam sayı
   TINYINT        : 0 - 255 arası küçük sayı
   DECIMAL(8,2)   : ondalıklı sayı (fiyat, not). 8 basamak, 2'si virgülden sonra
   MONEY          : para
   BIT            : 0 veya 1 (doğru / yanlış)
   NVARCHAR(n)    : en fazla n karakter Türkçe karakterli metin
   NVARCHAR(MAX)  : çok uzun metin
   VARCHAR(n)     : sadece İngilizce karakterler için metin
   DATE           : tarih
   DATETIME2      : tarih + saat
   ===================================================================== */
