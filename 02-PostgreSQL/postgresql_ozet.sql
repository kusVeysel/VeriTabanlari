/* =====================================================================
   POSTGRESQL - SQL ÖZET DOSYASI
   ---------------------------------------------------------------------
   Nasıl kullanılır?
   1) pgAdmin 4'ü aç. Databases'e sağ tık > Create > Database...
      Database: magazadb yaz, Save'e bas.
      (veya SQL ile:  CREATE DATABASE magazadb;  -- bunu tek başına çalıştır)
   2) magazadb'ye tıkla, Tools > Query Tool aç.
   3) File > Open (Ctrl+O) ile bu dosyayı aç.
   4) Önce "BÖLÜM 0: HAZIRLIK" kısmını seçip F5'e bas.
   5) Sonra her örneği tek tek seçip F5 ile çalıştır.
      Satırları seç + F5 = sadece seçili kısım çalışır.

   psql ile çalıştırmak için:  \c magazadb   sonra   \i postgresql_ozet.sql
   ===================================================================== */


/* =====================================================================
   BÖLÜM 0: HAZIRLIK - ÖRNEK TABLOLAR
   ===================================================================== */

-- Dosya tekrar çalıştırılabilsin diye eski nesneleri siler.
-- CASCADE: bu tablolara bağlı view, trigger, foreign key gibi nesneleri de siler.
DROP TABLE IF EXISTS siparisler, urunler, kategoriler, personel, kargo,
                     tablo, tablo2, deneme, altertablo, checktablo, notlar, ogrenciler CASCADE;


-- ---------------- Tablolar ----------------

CREATE TABLE kategoriler (
    id  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,   -- otomatik artan
    ad  VARCHAR(30) NOT NULL
);

CREATE TABLE urunler (
    id           INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ad           VARCHAR(40) NOT NULL,
    kategori_id  INT REFERENCES kategoriler(id),        -- Foreign Key
    fiyat        NUMERIC(8,2) NOT NULL,
    stok         INT NOT NULL DEFAULT 0,
    CONSTRAINT ck_urunler_stok CHECK (stok >= 0)        -- stok eksi olamaz
);

CREATE TABLE personel (
    id            INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ad            VARCHAR(30) NOT NULL,
    soyad         VARCHAR(30) NOT NULL,
    unvan         VARCHAR(10),
    dogum_tarihi  DATE,
    maas          NUMERIC(10,2)
);

CREATE TABLE kargo (
    id         INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    firma_adi  VARCHAR(40) NOT NULL,
    telefon    VARCHAR(20)
);

CREATE TABLE siparisler (
    id           INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    personel_id  INT NOT NULL REFERENCES personel(id),
    urun_id      INT NOT NULL REFERENCES urunler(id),
    adet         INT NOT NULL,
    tarih        DATE NOT NULL
);


-- ---------------- Veriler ----------------

INSERT INTO kategoriler (ad) VALUES
    ('İçecek'), ('Atıştırmalık'), ('Süt Ürünleri'), ('Temizlik'), ('Kahvaltılık'),
    ('Dondurulmuş'), ('Konserve'), ('Baharat'), ('Kırtasiye');

INSERT INTO urunler (ad, kategori_id, fiyat, stok) VALUES
    ('Çay',        1,  45.00, 100), ('Ayran',   1,  15.00, 200),
    ('Cips',       2,  30.00, 150), ('Bisküvi', 2,  20.00, 300),
    ('Süt',        3,  35.00,  80), ('Peynir',  3, 180.00,  40),
    ('Deterjan',   4, 250.00,  25), ('Bal',     5, 400.00,  15),
    ('Zeytin',     5, 150.00,  60), ('Pizza',   6, 120.00,  30),
    ('Ton Balığı', 7,  90.00,  50), ('Kekik',   8,  20.00,   0),
    ('Defter',  NULL,  40.00,  70);          -- kategorisi yok

INSERT INTO personel (ad, soyad, unvan, dogum_tarihi, maas) VALUES
    ('Ahmet',  'Yılmaz', 'Bay',   '1960-03-12', 45000),
    ('Ayşe',   'Demir',  'Bayan', '1985-07-25', 38000),
    ('Mehmet', 'Kaya',   'Bay',   '1990-01-05', 32000),
    ('Zeynep', 'Çelik',  'Bayan', '1958-11-30', 52000),
    ('Burak',  'Aydın',  'Bay',   '1995-06-18', 28000),
    ('Elif',   'Şahin',  'Bayan', '1988-09-02', 35000),
    ('Kerem',  'Arslan', 'Bay',   '1970-04-22', 41000),
    ('Ebru',   'Koç',    'Bayan', '1992-12-14', 30000);

INSERT INTO kargo (firma_adi, telefon) VALUES
    ('Hızlı Kargo', '0212 111 11 11'),
    ('Deniz Kargo', '0216 222 22 22');

INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES
    (1,  1, 10, '2025-01-05'), (2,  3,  5, '2025-01-12'), (1,  6,  2, '2025-01-20'),
    (3,  8,  1, '2025-02-03'), (2,  7,  3, '2025-02-14'), (4,  5, 12, '2025-02-20'),
    (1, 10,  4, '2025-03-02'), (5,  2, 20, '2025-03-15'), (3,  9,  2, '2025-03-28'),
    (2,  1,  6, '2025-04-04'), (6, 11,  8, '2025-04-18'), (1,  8,  2, '2025-05-09'),
    (4,  6,  3, '2025-05-21'), (3,  4, 15, '2025-06-01'), (2, 12, 10, '2025-06-11');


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

-- metin birleştirme: || veya CONCAT
SELECT ad || ' ' || soyad AS ad_soyad FROM personel;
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

-- LIKE: metin içinde arama. %: herhangi sayıda karakter, _: tek karakter
-- PostgreSQL'de LIKE büyük/küçük harfe DUYARLIDIR. ILIKE duyarsızdır.
SELECT * FROM personel WHERE ad LIKE 'A%';        -- A ile başlayanlar
SELECT * FROM personel WHERE ad LIKE 'a%';        -- hiçbir şey gelmez!
SELECT * FROM personel WHERE ad ILIKE 'a%';       -- Ahmet, Ayşe
SELECT * FROM personel WHERE ad LIKE '%e%';       -- içinde e geçenler
SELECT * FROM personel WHERE ad NOT LIKE '%e%';   -- içinde e geçmeyenler
SELECT * FROM personel WHERE ad LIKE '_e%';       -- 2. harfi e olanlar

-- IS NULL / IS NOT NULL: boşluk kontrolü (= NULL çalışmaz!)
SELECT * FROM urunler WHERE kategori_id IS NULL;
SELECT * FROM urunler WHERE kategori_id IS NOT NULL;


/* =====================================================================
   BÖLÜM 3: SIRALAMA VE SINIRLAMA
   ===================================================================== */

-- ORDER BY: sıralar. ASC: küçükten büyüğe (varsayılan), DESC: büyükten küçüğe
SELECT * FROM urunler ORDER BY fiyat ASC;
SELECT * FROM urunler ORDER BY fiyat DESC;
SELECT * FROM urunler ORDER BY kategori_id ASC, fiyat DESC;
SELECT * FROM urunler ORDER BY kategori_id NULLS FIRST;     -- NULL'lar başta

-- LIMIT: ilk n satır
SELECT ad, fiyat FROM urunler ORDER BY fiyat DESC LIMIT 3;  -- en pahalı 3 ürün

-- Satırların %50'si
SELECT ad FROM kategoriler
LIMIT (SELECT CEIL(COUNT(*) * 0.5)::INT FROM kategoriler);

-- OFFSET: baştan n satır atlar. 5'ten sonraki 3 satır:
SELECT id, ad FROM kategoriler ORDER BY id LIMIT 3 OFFSET 5;
-- Aynı işi yapan standart yazım:
SELECT id, ad FROM kategoriler ORDER BY id OFFSET 5 ROWS FETCH NEXT 3 ROWS ONLY;

-- WITH TIES: son satırla aynı değere sahip olanlar da gelir (ORDER BY zorunlu)
SELECT ad, fiyat FROM urunler ORDER BY fiyat FETCH FIRST 2 ROWS WITH TIES;  -- 3 satır gelir


/* =====================================================================
   BÖLÜM 4: TOPLAMA FONKSİYONLARI VE GRUPLAMA
   ===================================================================== */

SELECT COUNT(*)           AS urun_sayisi   FROM urunler;   -- satır sayısı
SELECT COUNT(kategori_id) AS kategorili    FROM urunler;   -- NULL olmayanları sayar
SELECT SUM(stok)          AS toplam_stok   FROM urunler;
SELECT AVG(fiyat)         AS ortalama      FROM urunler;
SELECT ROUND(AVG(fiyat), 2) AS ortalama    FROM urunler;   -- 2 basamağa yuvarla
SELECT MIN(fiyat) AS en_ucuz, MAX(fiyat) AS en_pahali FROM urunler;

-- GROUP BY: aynı değerleri gruplar, her grup için hesap yapar
SELECT unvan, COUNT(*) AS kisi_sayisi FROM personel GROUP BY unvan;

SELECT kategori_id, COUNT(*) AS urun_sayisi, ROUND(AVG(fiyat), 2) AS ort_fiyat
FROM urunler
GROUP BY kategori_id;

-- WHERE: gruplamadan ÖNCE satırları süzer
-- HAVING: gruplamadan SONRA grupları süzer
SELECT kategori_id, COUNT(*) AS adet
FROM urunler
WHERE fiyat > 20
GROUP BY kategori_id
HAVING COUNT(*) > 1;

-- Koşullu sayma: FILTER
SELECT COUNT(*) FILTER (WHERE unvan = 'Bay')   AS bay,
       COUNT(*) FILTER (WHERE unvan = 'Bayan') AS bayan
FROM personel;

-- STRING_AGG: grup içindeki metinleri yan yana birleştirir
SELECT kategori_id, STRING_AGG(ad, ', ' ORDER BY ad) AS urunler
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
SELECT p.ad || ' ' || p.soyad AS personel, u.ad AS urun, s.adet, s.tarih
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
    a VARCHAR(20),
    b VARCHAR(20),
    c VARCHAR(20),
    d VARCHAR(20)          -- son sütundan sonra virgül olmaz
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

-- GENERATED ALWAYS AS IDENTITY: eşsiz ve otomatik bir bir artar
CREATE TABLE tablo (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    a  VARCHAR(15),
    b  VARCHAR(15),
    c  VARCHAR(15),
    d  VARCHAR(15)
);

-- SERIAL: eski ama hâlâ çok kullanılan otomatik artan yazımı
CREATE TABLE tablo2 (
    id SERIAL PRIMARY KEY,
    a  VARCHAR(15)
);

-- DROP: tabloyu yapısıyla birlikte tamamen siler
DROP TABLE tablo2;   -- Şebnem FERAH - HOŞÇAKAL


/* =====================================================================
   BÖLÜM 9: INSERT / UPDATE / DELETE / TRUNCATE
   ===================================================================== */

-- INSERT: tabloya satır ekler
INSERT INTO tablo (a, b, c, d) VALUES ('vaz', 'geçtim', 'dün', 'yadan');

-- Birden çok satır tek seferde
INSERT INTO tablo (a, b) VALUES ('bir', 'iki'), ('üç', 'dört');

-- kargo tablosuna ekleme
INSERT INTO kargo (firma_adi, telefon) VALUES ('Selamünaleyküm', '000000');

-- RETURNING: eklenen satırı (yeni id dahil) hemen geri döndürür
INSERT INTO tablo (a) VALUES ('yeni') RETURNING id, a;

-- SELECT ile ekleme: başka bir sorgunun sonucunu tabloya ekler
INSERT INTO tablo (a, b) SELECT ad, soyad FROM personel WHERE unvan = 'Bayan';

SELECT * FROM tablo;

-- UPDATE: satırları günceller. DİKKAT: WHERE yazmazsan TÜM satırlar değişir!
UPDATE kargo   SET telefon = '111111' WHERE telefon = '000000';
UPDATE urunler SET fiyat = fiyat + 5 WHERE id = 1;             -- sayıya ekleme
UPDATE urunler SET fiyat = fiyat + 5, stok = stok - 1 WHERE id = 2;
UPDATE urunler SET fiyat = fiyat * 1.10 WHERE kategori_id = 3; -- %10 zam
UPDATE kargo   SET telefon = '0216 222 22 23' WHERE id = 2 RETURNING *;   -- değişeni göster

-- DELETE: satırları siler. DİKKAT: WHERE yazmazsan TÜM satırlar silinir!
DELETE FROM tablo WHERE a = 'yeni';
DELETE FROM tablo;                -- hepsini siler, id kaldığı yerden devam eder

-- TRUNCATE: tüm satırları hızlıca siler
-- RESTART IDENTITY: id tekrar 1'den başlar
TRUNCATE TABLE tablo RESTART IDENTITY;
INSERT INTO tablo (a) VALUES ('ilk');
SELECT * FROM tablo;              -- id = 1


/* =====================================================================
   BÖLÜM 10: ALTER TABLE (TABLO YAPISINI DEĞİŞTİRME)
   ===================================================================== */

CREATE TABLE altertablo (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    a  VARCHAR(4),
    b  VARCHAR(15),
    c  VARCHAR(20)
);

ALTER TABLE altertablo ADD COLUMN d VARCHAR(10);         -- sütun ekler
ALTER TABLE altertablo ALTER COLUMN a TYPE VARCHAR(10);  -- veri tipini değiştirir
ALTER TABLE altertablo RENAME COLUMN d TO e;             -- sütun adını değiştirir
ALTER TABLE altertablo ALTER COLUMN e SET DEFAULT 'yok'; -- varsayılan değer verir
ALTER TABLE altertablo DROP COLUMN e;                    -- sütunu siler

INSERT INTO altertablo (a, b, c) VALUES ('veysel', 'ilos', 'kus');
SELECT * FROM altertablo;


/* =====================================================================
   BÖLÜM 11: KISITLAR (CONSTRAINT)
   ===================================================================== */
/*
   PRIMARY KEY : her satırda farklı ve boş olamaz
   FOREIGN KEY : başka tablodaki id'ye bağlar (REFERENCES)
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
ALTER TABLE checktablo ADD COLUMN c INT
    CONSTRAINT chk_sutunc CHECK (c > 10)
    CONSTRAINT uq_sutunc UNIQUE;
ALTER TABLE checktablo DROP CONSTRAINT uq_sutunc, DROP CONSTRAINT chk_sutunc;

-- NOT NULL ekleme / kaldırma
ALTER TABLE checktablo ALTER COLUMN a SET NOT NULL;
ALTER TABLE checktablo ALTER COLUMN a DROP NOT NULL;

-- Hepsi bir arada: öğrenci - not örneği
CREATE TABLE ogrenciler (
    id      INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    no      INT NOT NULL UNIQUE,
    ad      VARCHAR(30) NOT NULL,
    sinif   SMALLINT CHECK (sinif BETWEEN 9 AND 12),
    kayit   DATE DEFAULT CURRENT_DATE
);

CREATE TABLE notlar (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ogrenci_id  INT NOT NULL,
    puan        SMALLINT CHECK (puan BETWEEN 0 AND 100),
    CONSTRAINT fk_notlar_ogrenci FOREIGN KEY (ogrenci_id)
        REFERENCES ogrenciler(id) ON DELETE CASCADE   -- öğrenci silinirse notları da silinir
);

INSERT INTO ogrenciler (no, ad, sinif) VALUES (101, 'Ali', 10), (102, 'Can', 11);
INSERT INTO notlar (ogrenci_id, puan) VALUES (1, 85), (1, 90), (2, 70);
SELECT * FROM ogrenciler;          -- kayit sütunu bugünün tarihiyle doldu

-- ON CONFLICT: aynı kayıt varsa hata verme, güncelle (upsert)
INSERT INTO ogrenciler (no, ad, sinif) VALUES (102, 'Can', 12)
ON CONFLICT (no) DO UPDATE SET sinif = EXCLUDED.sinif;    -- Can'ın sınıfı 12 oldu

-- ON CONFLICT DO NOTHING: aynı kayıt varsa hiçbir şey yapma
INSERT INTO ogrenciler (no, ad, sinif) VALUES (101, 'Ali', 10) ON CONFLICT DO NOTHING;

DELETE FROM ogrenciler WHERE id = 1;
SELECT * FROM notlar;              -- Ali'nin notları da silindi


/* =====================================================================
   BÖLÜM 12: CASE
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
        WHEN fiyat < 50  THEN 'Ucuz'
        WHEN fiyat < 200 THEN 'Orta'
        ELSE 'Pahalı'
    END AS fiyat_grubu
FROM urunler;

SELECT ad, stok, CASE WHEN stok = 0 THEN 'Tükendi' ELSE 'Var' END AS durum FROM urunler;


/* =====================================================================
   BÖLÜM 13: NULL İŞLEMLERİ
   ===================================================================== */

-- COALESCE: listedeki ilk NULL olmayan değeri döndürür. Hepsi NULL ise NULL.
SELECT ad, COALESCE(kategori_id, 0) AS kategori FROM urunler;
SELECT COALESCE(NULL, NULL, 'üçüncü', 'dördüncü') AS ilk_dolu;

SELECT u.ad, COALESCE(k.ad, 'Kategorisiz') AS kategori
FROM urunler u
LEFT JOIN kategoriler k ON u.kategori_id = k.id;

-- NULLIF(a, b): a = b ise NULL döndürür. Sıfıra bölme hatasını önler.
SELECT ad, fiyat / NULLIF(stok, 0) AS oran FROM urunler;


/* =====================================================================
   BÖLÜM 14: TÜR DÖNÜŞÜMÜ
   ===================================================================== */

-- CAST(ifade AS tip)
SELECT CAST(25.99 AS INT) + 4 AS sonuc;   -- 30 (ondalık YUVARLANIR: 26 + 4)
SELECT TRUNC(25.99)::INT + 4 AS sonuc;    -- 29 (TRUNC ondalığı keser: 25 + 4)

-- :: CAST'in kısa yazımı
SELECT '42'::INT + 8 AS sonuc;            -- 50
SELECT NOW()::DATE AS bugun;              -- sadece tarih kısmı

-- Dönüşüm yapılabilir mi? (hata vermeden kontrol)
SELECT pg_input_is_valid('abc', 'integer') AS gecerli_mi;   -- false

-- TO_CHAR: tarihi ve sayıyı istenen biçimde metne çevirir
SELECT TO_CHAR(NOW(), 'DD.MM.YYYY') AS tarih;            -- gg.aa.yyyy
SELECT TO_CHAR(NOW(), 'DD/MM/YYYY HH24:MI') AS tarih;    -- gg/aa/yyyy ss:dd
SELECT TO_CHAR(1250.50, 'FM999,999,990.00') AS para;     -- 1,250.50

-- TO_DATE: metni tarihe çevirir
SELECT TO_DATE('15.03.2025', 'DD.MM.YYYY') AS tarih;


/* =====================================================================
   BÖLÜM 15: TARİH FONKSİYONLARI
   ===================================================================== */

SELECT NOW();                                   -- şu anki tarih ve saat
SELECT CURRENT_DATE;                            -- bugünün tarihi
SELECT CURRENT_TIME;                            -- şu anki saat
SELECT EXTRACT(YEAR FROM CURRENT_DATE) AS yil,
       EXTRACT(MONTH FROM CURRENT_DATE) AS ay,
       EXTRACT(DAY FROM CURRENT_DATE) AS gun;
SELECT EXTRACT(DOW FROM CURRENT_DATE);          -- haftanın günü (0 = Pazar)
SELECT CURRENT_DATE + 30;                       -- 30 gün sonrası
SELECT CURRENT_DATE + INTERVAL '30 days';       -- 30 gün sonrası (saatli)
SELECT NOW() - INTERVAL '1 month';              -- 1 ay öncesi
SELECT DATE '2025-12-31' - DATE '2025-01-01';   -- iki tarih arası gün: 364
SELECT AGE(DATE '1990-01-05');                  -- yaş: 35 years 11 mons ... gibi
SELECT DATE_TRUNC('month', NOW());              -- ayın ilk günü
SELECT (DATE_TRUNC('month', NOW()) + INTERVAL '1 month - 1 day')::DATE;  -- ayın son günü

-- Yaşı 60'tan büyük olan veya unvanı Bay olan personel
SELECT ad, soyad, EXTRACT(YEAR FROM AGE(dogum_tarihi)) AS yas
FROM personel
WHERE unvan = 'Bay' OR AGE(dogum_tarihi) > INTERVAL '60 years';

-- 2025 Mart ayındaki siparişler
SELECT * FROM siparisler WHERE tarih >= '2025-03-01' AND tarih < '2025-04-01';

-- Aylara göre satış adedi
SELECT EXTRACT(MONTH FROM tarih) AS ay, SUM(adet) AS toplam_adet
FROM siparisler
GROUP BY EXTRACT(MONTH FROM tarih)
ORDER BY ay;


/* =====================================================================
   BÖLÜM 16: METİN FONKSİYONLARI
   ===================================================================== */

SELECT UPPER(ad), LOWER(soyad), LENGTH(soyad) FROM personel;
SELECT LEFT('Denizcilik', 5);                   -- Deniz
SELECT RIGHT('Denizcilik', 4);                  -- ilik
SELECT SUBSTRING('Denizcilik' FROM 1 FOR 5);    -- Deniz (1. karakterden 5 tane)
SELECT TRIM('   boşluk   ');                    -- baş ve sondaki boşlukları siler
SELECT REPLACE('deneme', 'e', 'a');             -- danama
SELECT POSITION('z' IN 'Deniz');                -- 5 (z kaçıncı karakter?)
SELECT REVERSE('kitap');                        -- patik
SELECT REPEAT('*', 5);                          -- *****
SELECT INITCAP('ahmet yılmaz');                 -- Ahmet Yılmaz (baş harfler büyük)
SELECT CONCAT_WS(' - ', 'a', 'b', 'c');         -- a - b - c (ayırıcı ile birleştirir)
SELECT ad, LEFT(soyad, 1) || '.' AS kisaltma FROM personel;   -- Ahmet Y.


/* =====================================================================
   BÖLÜM 17: MATEMATİK FONKSİYONLARI
   ===================================================================== */

SELECT ROUND(123.456, 2);     -- 123.46
SELECT CEIL(4.1);             -- 5 (yukarı yuvarlar)
SELECT FLOOR(4.9);            -- 4 (aşağı yuvarlar)
SELECT ABS(-7);               -- 7 (mutlak değer)
SELECT POWER(2, 10);          -- 1024
SELECT SQRT(144);             -- 12
SELECT 17 % 5;                -- 2 (bölümden kalan)
SELECT 7 / 2, 7 / 2.0;        -- 3 ve 3.5 (tam sayı bölmesi dikkat!)
SELECT RANDOM();              -- 0 ile 1 arası rastgele sayı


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

-- Satırları gruplamadan toplamı yanına yazma
SELECT ad, fiyat,
       SUM(fiyat) OVER () AS genel_toplam,
       ROUND(fiyat * 100 / SUM(fiyat) OVER (), 2) AS yuzde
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

-- Sık kullanılan sorguyu sanal tablo olarak kaydeder
CREATE OR REPLACE VIEW v_urun_kategori AS
SELECT u.id, u.ad AS urun, COALESCE(k.ad, '-') AS kategori, u.fiyat, u.stok
FROM urunler u
LEFT JOIN kategoriler k ON u.kategori_id = k.id;

SELECT * FROM v_urun_kategori WHERE fiyat > 100;   -- tablo gibi kullanılır


/* =====================================================================
   BÖLÜM 21: INDEX
   ===================================================================== */

-- Aramayı hızlandırır. Sık aranan sütunlara konur.
CREATE INDEX idx_personel_soyad ON personel (soyad);
CREATE UNIQUE INDEX ux_kargo_firma ON kargo (firma_adi);   -- aynı firma iki kez yazılamaz
DROP INDEX idx_personel_soyad;

-- Sorgunun index kullanıp kullanmadığını görmek için:
EXPLAIN SELECT * FROM kargo WHERE firma_adi = 'Hızlı Kargo';


/* =====================================================================
   BÖLÜM 22: DEĞİŞKENLER, IF, DÖNGÜ (DO BLOĞU - PL/pgSQL)
   ===================================================================== */
-- DO bloğu: kaydedilmeyen, bir kere çalışan küçük program.
-- RAISE NOTICE ile yazılanlar pgAdmin'de Messages sekmesinde görünür.

DO $$
DECLARE
    v_en_pahali NUMERIC;
    v_biten     INT;
BEGIN
    SELECT MAX(fiyat) INTO v_en_pahali FROM urunler;
    RAISE NOTICE 'En pahalı ürünün fiyatı: %', v_en_pahali;

    SELECT COUNT(*) INTO v_biten FROM urunler WHERE stok = 0;
    IF v_biten > 0 THEN
        RAISE NOTICE 'Stoğu biten ürün var!';
    ELSE
        RAISE NOTICE 'Tüm ürünler stokta.';
    END IF;

    FOR i IN 1..5 LOOP
        RAISE NOTICE 'Sayaç: %', i;
    END LOOP;
END $$;


/* =====================================================================
   BÖLÜM 23: FONKSİYON
   ===================================================================== */

-- Tek değer döndüren fonksiyon (SQL dilinde)
CREATE OR REPLACE FUNCTION kdvli_fiyat(p_fiyat NUMERIC)
RETURNS NUMERIC
LANGUAGE sql
AS $$
    SELECT ROUND(p_fiyat * 1.20, 2);
$$;

SELECT ad, fiyat, kdvli_fiyat(fiyat) AS kdvli FROM urunler;

-- Tablo döndüren fonksiyon
CREATE OR REPLACE FUNCTION kategori_urunleri(p_kategori_id INT)
RETURNS TABLE (urun_id INT, urun_adi VARCHAR, urun_fiyat NUMERIC)
LANGUAGE sql
AS $$
    SELECT id, ad, fiyat FROM urunler WHERE kategori_id = p_kategori_id;
$$;

SELECT * FROM kategori_urunleri(5);

-- PL/pgSQL ile (değişken ve IF kullanılabilir)
CREATE OR REPLACE FUNCTION stok_durumu(p_urun_id INT)
RETURNS VARCHAR
LANGUAGE plpgsql
AS $$
DECLARE
    v_stok INT;
BEGIN
    SELECT stok INTO v_stok FROM urunler WHERE id = p_urun_id;
    IF v_stok IS NULL THEN
        RETURN 'Ürün bulunamadı';
    ELSIF v_stok = 0 THEN
        RETURN 'Tükendi';
    ELSIF v_stok < 30 THEN
        RETURN 'Azaldı';
    ELSE
        RETURN 'Yeterli';
    END IF;
END;
$$;

SELECT ad, stok, stok_durumu(id) AS durum FROM urunler;


/* =====================================================================
   BÖLÜM 24: PROCEDURE (SAKLI YORDAM)
   ===================================================================== */
-- Prosedür CALL ile çağrılır. Veri ekleme/güncelleme gibi işler için kullanılır.

CREATE OR REPLACE PROCEDURE urun_ekle(
    p_ad          VARCHAR,
    p_fiyat       NUMERIC,
    p_kategori_id INT DEFAULT NULL,
    p_stok        INT DEFAULT 0
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO urunler (ad, kategori_id, fiyat, stok)
    VALUES (p_ad, p_kategori_id, p_fiyat, p_stok);
    RAISE NOTICE '% eklendi.', p_ad;
END;
$$;

CALL urun_ekle('Kalem', 10, 9, 500);

CREATE OR REPLACE PROCEDURE fiyat_artir(p_kategori_id INT, p_yuzde NUMERIC)
LANGUAGE plpgsql
AS $$
DECLARE
    v_sayi INT;
BEGIN
    UPDATE urunler SET fiyat = fiyat * (1 + p_yuzde / 100) WHERE kategori_id = p_kategori_id;
    GET DIAGNOSTICS v_sayi = ROW_COUNT;     -- kaç satır güncellendi?
    RAISE NOTICE '% ürün güncellendi.', v_sayi;
END;
$$;

CALL fiyat_artir(2, 10);


/* =====================================================================
   BÖLÜM 25: TRANSACTION VE HATA YAKALAMA
   ===================================================================== */

-- Not: pgAdmin'de dosyanın TAMAMI tek seferde çalıştırılırsa, aşağıdaki BEGIN
-- önceki komutları da aynı işleme katar. Önce onları kalıcı yapmak için COMMIT yazıyoruz.
-- Bu bölümü seçerek ayrı çalıştırıyorsan "there is no transaction in progress"
-- uyarısı çıkar, sorun değildir.
COMMIT;

-- ROLLBACK ile geri alma
BEGIN;
    UPDATE urunler SET fiyat = 0;        -- tüm fiyatlar 0 oldu
    SELECT ad, fiyat FROM urunler;       -- 0 görünür
ROLLBACK;                                -- geri alındı
SELECT ad, fiyat FROM urunler;           -- eski fiyatlar geri geldi

-- Hata yakalama: EXCEPTION bloğu. Hata olursa blok içindeki her şey geri alınır.
DO $$
BEGIN
    INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES (1, 8, 1000, CURRENT_DATE);
    UPDATE urunler SET stok = stok - 1000 WHERE id = 8;   -- stok eksiye düşer, CHECK hatası!
    RAISE NOTICE 'Satış tamamlandı.';
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Hata oluştu, işlem geri alındı: %', SQLERRM;
END $$;

SELECT COUNT(*) AS siparis_sayisi FROM siparisler;   -- sipariş de eklenmedi: 15


/* =====================================================================
   BÖLÜM 26: TRIGGER (TETİKLEYİCİ)
   ===================================================================== */
-- PostgreSQL'de trigger iki adımda yazılır:
-- 1) RETURNS TRIGGER olan bir fonksiyon
-- 2) Bu fonksiyonu çağıran trigger
-- NEW : eklenen / güncellenen satırın yeni hali
-- OLD : silinen / güncellenen satırın eski hali

CREATE OR REPLACE FUNCTION fn_siparis_stok_dus()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE urunler SET stok = stok - NEW.adet WHERE id = NEW.urun_id;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_siparis_stok_dus
AFTER INSERT ON siparisler
FOR EACH ROW
EXECUTE FUNCTION fn_siparis_stok_dus();

SELECT ad, stok FROM urunler WHERE id = 1;     -- stok: 100
INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES (2, 1, 5, CURRENT_DATE);
SELECT ad, stok FROM urunler WHERE id = 1;     -- stok: 95 (trigger düşürdü)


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
       TO_CHAR(SUM(u.fiyat * s.adet), 'FM999,999,990.00') AS ciro
FROM personel p
JOIN siparisler s ON p.id = s.personel_id
JOIN urunler  u ON u.id = s.urun_id
GROUP BY p.ad, p.soyad
ORDER BY SUM(u.fiyat * s.adet) DESC;

-- 3) Performans raporu (CASE + GROUP BY)
SELECT p.ad || ' ' || p.soyad AS ad_soyad,
       COUNT(*) AS siparis_sayisi,
       SUM(u.fiyat * s.adet) AS ciro,
       CASE
           WHEN SUM(u.fiyat * s.adet) < 500  THEN 'Gelişmeli'
           WHEN SUM(u.fiyat * s.adet) < 1500 THEN 'Normal'
           ELSE 'Süperstar'
       END AS performans
FROM personel p
JOIN siparisler s ON p.id = s.personel_id
JOIN urunler  u ON u.id = s.urun_id
GROUP BY p.ad, p.soyad
ORDER BY ciro DESC;

-- 4) Her kategorinin en pahalı ürünü (DISTINCT ON: PostgreSQL'e özel)
SELECT DISTINCT ON (k.id) k.ad AS kategori, u.ad AS urun, u.fiyat
FROM urunler u
JOIN kategoriler k ON k.id = u.kategori_id
ORDER BY k.id, u.fiyat DESC;


/* =====================================================================
   BÖLÜM 28: POSTGRESQL'E ÖZEL KULLANIŞLI ÖZELLİKLER
   ===================================================================== */

-- generate_series: sayı veya tarih dizisi üretir
SELECT generate_series(1, 5);
SELECT generate_series(DATE '2025-01-01', DATE '2025-01-07', INTERVAL '1 day')::DATE AS gun;

-- Dizi (array) tipi
SELECT ARRAY['kırmızı', 'yeşil', 'mavi'] AS renkler;
SELECT kategori_id, ARRAY_AGG(ad) AS urunler FROM urunler GROUP BY kategori_id;

-- JSONB: JSON verisi saklama ve sorgulama
SELECT '{"ad": "Ali", "yas": 20}'::JSONB ->> 'ad' AS ad;


/* =====================================================================
   BÖLÜM 29: SİSTEM BİLGİSİ SORGULARI
   ===================================================================== */

SELECT version();                           -- PostgreSQL sürümü
SELECT current_database(), current_user;    -- hangi veritabanı, hangi kullanıcı?
SELECT datname FROM pg_database;            -- tüm veritabanları
SELECT tablename FROM pg_tables WHERE schemaname = 'public';   -- tablolar
SELECT column_name, data_type, is_nullable
FROM information_schema.columns WHERE table_name = 'urunler';


/* =====================================================================
   BÖLÜM 30: KULLANICI VE YETKİ (ELLE ÇALIŞTIRILIR)
   ---------------------------------------------------------------------
   Bu komutlar sunucu ayarlarını değiştirir. Bu yüzden yorum içindedir.
   Denemek için seçip Ctrl+/ ile yorumu kaldır, sonra çalıştır.
   ===================================================================== */

-- CREATE ROLE ogrenci WITH LOGIN PASSWORD 'Guclu.Sifre123';   -- kullanıcı oluştur
-- GRANT CONNECT ON DATABASE magazadb TO ogrenci;              -- veritabanına bağlanabilsin
-- GRANT USAGE ON SCHEMA public TO ogrenci;                    -- şemayı görebilsin
-- GRANT SELECT ON urunler TO ogrenci;                         -- sadece okuyabilsin
-- GRANT INSERT, UPDATE ON urunler TO ogrenci;
-- REVOKE INSERT, UPDATE ON urunler FROM ogrenci;              -- yetkiyi geri al
-- GRANT SELECT ON ALL TABLES IN SCHEMA public TO ogrenci;     -- tüm tabloları okuyabilsin
-- ALTER ROLE ogrenci WITH PASSWORD 'Yeni.Sifre456';           -- şifre değiştir
-- REVOKE ALL ON ALL TABLES IN SCHEMA public FROM ogrenci;     -- silmeden önce yetkileri al
-- REVOKE ALL ON DATABASE magazadb FROM ogrenci;
-- REVOKE ALL ON SCHEMA public FROM ogrenci;
-- DROP ROLE ogrenci;                                          -- kullanıcıyı sil


/* =====================================================================
   VERİ TİPLERİ ÖZETİ
   ---------------------------------------------------------------------
   SMALLINT      : küçük tam sayı (-32768 ile 32767)
   INT / INTEGER : tam sayı
   BIGINT        : çok büyük tam sayı
   NUMERIC(8,2)  : ondalıklı sayı (fiyat, not). 8 basamak, 2'si virgülden sonra
   REAL / DOUBLE PRECISION : yaklaşık ondalıklı sayı (bilimsel hesap)
   SERIAL        : otomatik artan INT (eski yöntem)
   VARCHAR(n)    : en fazla n karakter metin
   TEXT          : sınırsız metin
   BOOLEAN       : TRUE / FALSE
   DATE          : tarih
   TIME          : saat
   TIMESTAMP     : tarih + saat
   TIMESTAMPTZ   : saat dilimli tarih + saat
   INTERVAL      : süre ('3 days', '2 hours')
   UUID          : evrensel benzersiz kimlik
   JSONB         : JSON verisi
   ===================================================================== */


/* =====================================================================
   psql KISAYOLLARI (sadece psql'de çalışır, pgAdmin'de çalışmaz)
   ---------------------------------------------------------------------
   -- Genel / Yardım
   \?              psql komutlarının listesi
   \h              SQL komutları için yardım (örn: \h CREATE TABLE)
   \q              çıkış
   \! chcp 1254    Türkçe karakterleri düzeltir (Windows)
   \! cls          ekranı temizler (Windows)
   \encoding UTF8  istemci karakter kodlamasını ayarlar

   -- Veritabanı
   \l              veritabanlarını listeler
   \c magazadb     veritabanına bağlanır
   \conninfo       bağlantı bilgisi (veritabanı, kullanıcı, port)

   -- Tablo ve nesneler
   \dt             tabloları listeler
   \dt+            tabloları boyutlarıyla listeler
   \d personel     tablonun yapısını gösterir
   \d+ personel    tablonun ayrıntılı yapısını gösterir
   \dn             şemaları listeler
   \dv             view'ları listeler
   \di             index'leri listeler
   \ds             sequence'leri listeler
   \df             fonksiyonları listeler
   \du             kullanıcıları / rolleri listeler
   \dp             tablo yetkilerini gösterir

   -- Çıktı düzeni
   \x              genişletilmiş görünüm aç/kapat (satırları alt alta gösterir)
   \a              hizalı / hizasız çıktı
   \timing         sorgu sürelerini göster (aç/kapat)
   \pset null '(null)'  NULL değerleri görünür yapar

   -- Sorgu tamponu ve dosyalar
   \e              son sorguyu metin editöründe açar
   \p              tampondaki sorguyu gösterir
   \r              sorgu tamponunu temizler
   \g              son sorguyu tekrar çalıştırır
   \gx             son sorguyu genişletilmiş görünümde çalıştırır
   \watch 5        son sorguyu 5 saniyede bir tekrar çalıştırır (Ctrl+C ile durur)
   \s              komut geçmişini gösterir
   \i dosya.sql    dosyadaki SQL komutlarını çalıştırır
   \o cikti.txt    çıktıları dosyaya yazar (\o tek başına: ekrana döner)
   \copy personel TO 'personel.csv' CSV HEADER     tabloyu CSV'ye aktarır
   \copy personel FROM 'personel.csv' CSV HEADER   CSV'den tabloya aktarır

   -- Değişken ve kısayol sorgu
   \set personeller 'SELECT * FROM personel;'    sorguyu bir isme kaydeder
   :personeller                                  kaydedilen sorguyu çalıştırır
   \set id 5                                     değişken tanımlar
   SELECT * FROM personel WHERE id = :id;        değişkeni sorguda kullanır
   \set            tanımlı değişkenleri listeler
   \unset id       değişkeni siler

   -- Klavye kısayolları
   Yukarı ok       önceki komutları getirir
   Tab             tablo ve sütun adlarını tamamlar
   Ctrl+R          komut geçmişinde arama yapar
   Ctrl+C          çalışan sorguyu iptal eder

   -- Not
   \set ile tanımlananlar psql kapanınca silinir.
   Kalıcı olması için psqlrc dosyasına yazılır:
   Windows: %APPDATA%\postgresql\psqlrc.conf
   Linux:   ~/.psqlrc
   ===================================================================== */
