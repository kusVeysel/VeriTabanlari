/* =====================================================================
   MYSQL - SQL ÖZET DOSYASI
   ---------------------------------------------------------------------
   Nasıl kullanılır?
   1) MySQL Workbench'i aç, "Local instance MySQL80" bağlantısına tıkla.
   2) File > Open SQL Script... (Ctrl+Shift+O) ile bu dosyayı aç.
   3) Önce "BÖLÜM 0: HAZIRLIK" kısmını seçip Ctrl+Shift+Enter'a bas.
   4) Sonra her örneği tek tek çalıştır:
      - İmleci sorgunun üstüne koy, Ctrl+Enter: sadece o sorgu çalışır.
      - Bir kısmı seç, Ctrl+Shift+Enter: seçili kısım çalışır.
   Not: Dosyanın tamamı da Ctrl+Shift+Enter ile hatasız çalışır.

   Komut satırından çalıştırmak için:
   mysql -u root -p < mysql_ozet.sql
   ===================================================================== */


/* =====================================================================
   BÖLÜM 0: HAZIRLIK - VERİTABANI VE ÖRNEK TABLOLAR
   ===================================================================== */

-- Workbench'teki "Safe Updates" korumasını bu oturum için kapatır.
-- Açık kalırsa WHERE'inde anahtar sütun olmayan UPDATE ve DELETE komutları hata verir (Error 1175).
SET SQL_SAFE_UPDATES = 0;

-- Veritabanı yoksa oluşturur.
-- utf8mb4: tüm karakterleri (Türkçe, emoji) destekler
-- utf8mb4_turkish_ci: Türkçe sıralama kuralları, büyük/küçük harf duyarsız
CREATE DATABASE IF NOT EXISTS magazadb
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_turkish_ci;

USE magazadb;   -- Bundan sonraki komutlar magazadb içinde çalışır

-- Dosya tekrar çalıştırılabilsin diye eski nesneleri siler.
-- Foreign Key yüzünden önce bağlı (çocuk) tablolar silinir.
DROP VIEW      IF EXISTS v_urun_kategori;
DROP PROCEDURE IF EXISTS kategori_urunleri;
DROP PROCEDURE IF EXISTS urun_ekle;
DROP PROCEDURE IF EXISTS fiyat_artir;
DROP PROCEDURE IF EXISTS ornek_program;
DROP PROCEDURE IF EXISTS satis_yap;
DROP FUNCTION  IF EXISTS kdvli_fiyat;
DROP FUNCTION  IF EXISTS stok_durumu;
DROP TABLE     IF EXISTS siparisler, urunler, kategoriler, personel, kargo,
                         tablo, tablo2, deneme, altertablo, checktablo, notlar, ogrenciler;


-- ---------------- Tablolar ----------------

CREATE TABLE kategoriler (
    id  INT AUTO_INCREMENT PRIMARY KEY,     -- otomatik artan
    ad  VARCHAR(30) NOT NULL
);

CREATE TABLE urunler (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    ad           VARCHAR(40) NOT NULL,
    kategori_id  INT NULL,
    fiyat        DECIMAL(8,2) NOT NULL,
    stok         INT NOT NULL DEFAULT 0,
    -- MySQL 8.0'da Foreign Key ayrı satırda yazılmalı (sütunun yanına yazılırsa dikkate alınmaz)
    CONSTRAINT fk_urunler_kategori FOREIGN KEY (kategori_id) REFERENCES kategoriler(id),
    CONSTRAINT ck_urunler_stok CHECK (stok >= 0)        -- stok eksi olamaz
);

CREATE TABLE personel (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    ad            VARCHAR(30) NOT NULL,
    soyad         VARCHAR(30) NOT NULL,
    unvan         VARCHAR(10),
    dogum_tarihi  DATE,
    maas          DECIMAL(10,2)
);

CREATE TABLE kargo (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    firma_adi  VARCHAR(40) NOT NULL,
    telefon    VARCHAR(20)
);

CREATE TABLE siparisler (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    personel_id  INT NOT NULL,
    urun_id      INT NOT NULL,
    adet         INT NOT NULL,
    tarih        DATE NOT NULL,
    CONSTRAINT fk_siparisler_personel FOREIGN KEY (personel_id) REFERENCES personel(id),
    CONSTRAINT fk_siparisler_urun     FOREIGN KEY (urun_id)     REFERENCES urunler(id)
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

-- metin birleştirme: CONCAT (MySQL'de + ve || metin birleştirmez!)
SELECT CONCAT(ad, ' ', soyad) AS ad_soyad FROM personel;
SELECT CONCAT_WS(' - ', ad, soyad, unvan) AS bilgi FROM personel;   -- ayırıcı ile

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
-- MySQL'de LIKE varsayılan olarak büyük/küçük harfe DUYARSIZDIR.
SELECT * FROM personel WHERE ad LIKE 'A%';        -- A ile başlayanlar
SELECT * FROM personel WHERE ad LIKE 'a%';        -- aynı sonuç
SELECT * FROM personel WHERE ad LIKE '%e%';       -- içinde e geçenler
SELECT * FROM personel WHERE ad NOT LIKE '%e%';   -- içinde e geçmeyenler
SELECT * FROM personel WHERE ad LIKE '_e%';       -- 2. harfi e olanlar

-- REGEXP: düzenli ifade ile arama
SELECT * FROM personel WHERE ad REGEXP '^[AE]';   -- A veya E ile başlayanlar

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

-- LIMIT: ilk n satır
SELECT ad, fiyat FROM urunler ORDER BY fiyat DESC LIMIT 3;  -- en pahalı 3 ürün

-- OFFSET: baştan n satır atlar. 5'ten sonraki 3 satır:
SELECT id, ad FROM kategoriler ORDER BY id LIMIT 3 OFFSET 5;
SELECT id, ad FROM kategoriler ORDER BY id LIMIT 5, 3;      -- kısa yazım: LIMIT atla, getir

-- Satırların %50'si (MySQL'de LIMIT içine sorgu yazılamaz, pencere fonksiyonu kullanılır)
SELECT ad FROM (
    SELECT ad, ROW_NUMBER() OVER (ORDER BY id) AS sira, COUNT(*) OVER () AS toplam
    FROM kategoriler
) t
WHERE sira <= CEIL(toplam * 0.5);

-- WITH TIES benzeri: son satırla aynı değere sahip olanlar da gelsin (RANK ile)
SELECT ad, fiyat FROM (
    SELECT ad, fiyat, RANK() OVER (ORDER BY fiyat) AS sira FROM urunler
) t
WHERE sira <= 2;                                            -- 3 satır gelir


/* =====================================================================
   BÖLÜM 4: TOPLAMA FONKSİYONLARI VE GRUPLAMA
   ===================================================================== */

SELECT COUNT(*)           AS urun_sayisi   FROM urunler;   -- satır sayısı
SELECT COUNT(kategori_id) AS kategorili    FROM urunler;   -- NULL olmayanları sayar
SELECT SUM(stok)          AS toplam_stok   FROM urunler;
SELECT AVG(fiyat)         AS ortalama      FROM urunler;
SELECT ROUND(AVG(fiyat), 2) AS ortalama    FROM urunler;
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

-- Koşullu sayma
SELECT COUNT(CASE WHEN unvan = 'Bay'   THEN 1 END) AS bay,
       COUNT(CASE WHEN unvan = 'Bayan' THEN 1 END) AS bayan
FROM personel;

-- MySQL kısayolu: şart doğruysa 1, yanlışsa 0 sayılır
SELECT SUM(unvan = 'Bay') AS bay, SUM(unvan = 'Bayan') AS bayan FROM personel;

-- GROUP_CONCAT: grup içindeki metinleri yan yana birleştirir
SELECT kategori_id, GROUP_CONCAT(ad ORDER BY ad SEPARATOR ', ') AS urunler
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

-- FULL OUTER JOIN: MySQL'de YOK. LEFT + RIGHT JOIN, UNION ile birleştirilir.
SELECT u.ad AS urun, k.ad AS kategori
FROM urunler u LEFT JOIN kategoriler k ON u.kategori_id = k.id
UNION
SELECT u.ad, k.ad
FROM urunler u RIGHT JOIN kategoriler k ON u.kategori_id = k.id;

-- Üç tablo birleştirme: hangi personel hangi ürünü kaç adet sattı?
SELECT CONCAT(p.ad, ' ', p.soyad) AS personel, u.ad AS urun, s.adet, s.tarih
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

-- Kural: iki sorgudaki sütun sayısı aynı olmalı
SELECT ad FROM personel UNION SELECT firma_adi FROM kargo;

-- INTERSECT ve EXCEPT (MySQL 8.0.31 ve sonrası)
SELECT kategori_id FROM urunler INTERSECT SELECT id FROM kategoriler;
SELECT id FROM kategoriler EXCEPT SELECT kategori_id FROM urunler;   -- ürünü olmayan kategori


/* =====================================================================
   BÖLÜM 8: TABLO OLUŞTURMA VE SİLME
   ===================================================================== */

-- AUTO_INCREMENT: eşsiz ve otomatik bir bir artar
CREATE TABLE tablo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    a  VARCHAR(15),
    b  VARCHAR(15),
    c  VARCHAR(15),
    d  VARCHAR(15)
);

CREATE TABLE tablo2 (
    id INT AUTO_INCREMENT PRIMARY KEY,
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

-- Eklenen satırın id'sini öğrenme
INSERT INTO tablo (a) VALUES ('yeni');
SELECT LAST_INSERT_ID() AS son_id;

-- SELECT ile ekleme: başka bir sorgunun sonucunu tabloya ekler
INSERT INTO tablo (a, b) SELECT ad, soyad FROM personel WHERE unvan = 'Bayan';

SELECT * FROM tablo;

-- UPDATE: satırları günceller. DİKKAT: WHERE yazmazsan TÜM satırlar değişir!
UPDATE kargo   SET telefon = '111111' WHERE telefon = '000000';
UPDATE urunler SET fiyat = fiyat + 5 WHERE id = 1;             -- sayıya ekleme
UPDATE urunler SET fiyat = fiyat + 5, stok = stok - 1 WHERE id = 2;
UPDATE urunler SET fiyat = fiyat * 1.10 WHERE kategori_id = 3; -- %10 zam

-- DELETE: satırları siler. DİKKAT: WHERE yazmazsan TÜM satırlar silinir!
DELETE FROM tablo WHERE a = 'yeni';
DELETE FROM tablo;                -- hepsini siler, id kaldığı yerden devam eder

-- TRUNCATE: tüm satırları hızlıca siler, id 1'den başlar. WHERE kullanılamaz.
TRUNCATE TABLE tablo;
INSERT INTO tablo (a) VALUES ('ilk');
SELECT * FROM tablo;              -- id = 1


/* =====================================================================
   BÖLÜM 10: ALTER TABLE (TABLO YAPISINI DEĞİŞTİRME)
   ===================================================================== */

CREATE TABLE altertablo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    a  VARCHAR(4),
    b  VARCHAR(15),
    c  VARCHAR(20)
);

ALTER TABLE altertablo ADD COLUMN d VARCHAR(10);            -- sütun ekler
ALTER TABLE altertablo ADD COLUMN x INT AFTER a;            -- a'dan sonraya ekler
ALTER TABLE altertablo MODIFY COLUMN a VARCHAR(10);         -- veri tipini değiştirir
ALTER TABLE altertablo RENAME COLUMN d TO e;                -- sütun adını değiştirir
ALTER TABLE altertablo CHANGE COLUMN e f VARCHAR(20);       -- ad + tip birlikte değişir
ALTER TABLE altertablo ALTER COLUMN f SET DEFAULT 'yok';    -- varsayılan değer verir
ALTER TABLE altertablo DROP COLUMN f, DROP COLUMN x;        -- sütunları siler

INSERT INTO altertablo (a, b, c) VALUES ('veysel', 'ilos', 'kus');
SELECT * FROM altertablo;


/* =====================================================================
   BÖLÜM 11: KISITLAR (CONSTRAINT)
   ===================================================================== */
/*
   PRIMARY KEY : her satırda farklı ve boş olamaz
   FOREIGN KEY : başka tablodaki id'ye bağlar
   UNIQUE      : aynı değer iki kez yazılamaz
   CHECK       : şarta uymayan değer yazılamaz (MySQL 8.0.16 ve sonrası)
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
ALTER TABLE checktablo DROP INDEX uq_sutuna;        -- UNIQUE, DROP INDEX ile kaldırılır

-- Yeni sütunu kurallarıyla birlikte ekleme ve birden çok kuralı kaldırma
ALTER TABLE checktablo
    ADD COLUMN c INT,
    ADD CONSTRAINT chk_sutunc CHECK (c > 10),
    ADD CONSTRAINT uq_sutunc UNIQUE (c);
ALTER TABLE checktablo DROP CHECK chk_sutunc, DROP INDEX uq_sutunc;

-- NOT NULL ekleme (sütun yeniden tanımlanır)
ALTER TABLE checktablo MODIFY COLUMN a INT NOT NULL;

-- Hepsi bir arada: öğrenci - not örneği
CREATE TABLE ogrenciler (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    no      INT NOT NULL UNIQUE,
    ad      VARCHAR(30) NOT NULL,
    sinif   TINYINT CHECK (sinif BETWEEN 9 AND 12),
    kayit   DATE DEFAULT (CURRENT_DATE)       -- fonksiyon varsayılanı parantez içinde yazılır
);

CREATE TABLE notlar (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    ogrenci_id  INT NOT NULL,
    puan        TINYINT CHECK (puan BETWEEN 0 AND 100),
    CONSTRAINT fk_notlar_ogrenci FOREIGN KEY (ogrenci_id)
        REFERENCES ogrenciler(id) ON DELETE CASCADE   -- öğrenci silinirse notları da silinir
);

INSERT INTO ogrenciler (no, ad, sinif) VALUES (101, 'Ali', 10), (102, 'Can', 11);
INSERT INTO notlar (ogrenci_id, puan) VALUES (1, 85), (1, 90), (2, 70);
SELECT * FROM ogrenciler;          -- kayit sütunu bugünün tarihiyle doldu

-- ON DUPLICATE KEY UPDATE: aynı kayıt varsa güncelle, yoksa ekle (upsert)
INSERT INTO ogrenciler (no, ad, sinif) VALUES (102, 'Can', 12) AS yeni
ON DUPLICATE KEY UPDATE sinif = yeni.sinif;               -- Can'ın sınıfı 12 oldu

-- INSERT IGNORE: aynı kayıt varsa hata verme, atla
INSERT IGNORE INTO ogrenciler (no, ad, sinif) VALUES (101, 'Ali', 10);

DELETE FROM ogrenciler WHERE id = 1;
SELECT * FROM notlar;              -- Ali'nin notları da silindi


/* =====================================================================
   BÖLÜM 12: CASE - IF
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

-- IF(şart, doğruysa, yanlışsa): tek şartlı kısa yazım
SELECT ad, stok, IF(stok = 0, 'Tükendi', 'Var') AS durum FROM urunler;


/* =====================================================================
   BÖLÜM 13: NULL İŞLEMLERİ
   ===================================================================== */

-- IFNULL(değer, yerine): değer NULL ise ikinciyi döndürür
SELECT ad, IFNULL(kategori_id, 0) AS kategori FROM urunler;

-- COALESCE: listedeki ilk NULL olmayan değeri döndürür. Hepsi NULL ise NULL.
SELECT COALESCE(NULL, NULL, 'üçüncü', 'dördüncü') AS ilk_dolu;

SELECT u.ad, COALESCE(k.ad, 'Kategorisiz') AS kategori
FROM urunler u
LEFT JOIN kategoriler k ON u.kategori_id = k.id;

-- NULLIF(a, b): a = b ise NULL döndürür.
-- MySQL'de SELECT içinde sıfıra bölme hata vermez, NULL döndürür.
SELECT ad, fiyat / NULLIF(stok, 0) AS oran FROM urunler;


/* =====================================================================
   BÖLÜM 14: TÜR DÖNÜŞÜMÜ
   ===================================================================== */

-- CAST(ifade AS tip). Tam sayı için SIGNED kullanılır (INT yazılmaz)
SELECT CAST(25.99 AS SIGNED) + 4 AS sonuc;    -- 30 (ondalık YUVARLANIR: 26 + 4)
SELECT TRUNCATE(25.99, 0) + 4 AS sonuc;       -- 29 (TRUNCATE ondalığı keser: 25 + 4)
SELECT CAST('42' AS SIGNED) + 8 AS sonuc;     -- 50
SELECT '42' + 8 AS sonuc;                     -- 50 (MySQL metni kendisi sayıya çevirir)
SELECT CAST(NOW() AS DATE) AS bugun;          -- sadece tarih kısmı
SELECT CAST(123 AS CHAR) AS metin;            -- sayıyı metne çevirir

-- DATE_FORMAT: tarihi istenen biçimde metne çevirir
SELECT DATE_FORMAT(NOW(), '%d.%m.%Y') AS tarih;           -- gg.aa.yyyy
SELECT DATE_FORMAT(NOW(), '%d/%m/%Y %H:%i') AS tarih;     -- gg/aa/yyyy ss:dd

-- Ay ve gün adlarını Türkçe yazdırma
SET lc_time_names = 'tr_TR';
SELECT DATE_FORMAT(NOW(), '%d %M %Y %W') AS tarih;        -- ör: 15 Mart 2025 Cumartesi

-- FORMAT: sayıyı binlik ayırıcıyla yazar
SELECT FORMAT(1250.5, 2) AS para;             -- 1,250.50
SELECT FORMAT(1250.5, 2, 'tr_TR') AS para;    -- 1.250,50

-- STR_TO_DATE: metni tarihe çevirir
SELECT STR_TO_DATE('15.03.2025', '%d.%m.%Y') AS tarih;


/* =====================================================================
   BÖLÜM 15: TARİH FONKSİYONLARI
   ===================================================================== */

SELECT NOW();                                    -- şu anki tarih ve saat
SELECT CURDATE();                                -- bugünün tarihi
SELECT CURTIME();                                -- şu anki saat
SELECT YEAR(CURDATE()), MONTH(CURDATE()), DAY(CURDATE());
SELECT DAYNAME(CURDATE()), MONTHNAME(CURDATE()); -- gün ve ay adı
SELECT DATE_ADD(CURDATE(), INTERVAL 30 DAY);     -- 30 gün sonrası
SELECT DATE_SUB(CURDATE(), INTERVAL 1 MONTH);    -- 1 ay öncesi
SELECT CURDATE() + INTERVAL 7 DAY;               -- kısa yazım
SELECT DATEDIFF('2025-12-31', '2025-01-01');     -- iki tarih arası gün: 364 (önce büyük tarih!)
SELECT TIMESTAMPDIFF(MONTH, '2025-01-15', '2025-06-20');   -- ay farkı: 5
SELECT LAST_DAY(CURDATE());                      -- ayın son günü

-- Yaşı 60'tan büyük olan veya unvanı Bay olan personel
-- TIMESTAMPDIFF(YEAR, ...) tam yaşı verir
SELECT ad, soyad, TIMESTAMPDIFF(YEAR, dogum_tarihi, CURDATE()) AS yas
FROM personel
WHERE unvan = 'Bay' OR TIMESTAMPDIFF(YEAR, dogum_tarihi, CURDATE()) > 60;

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

SELECT UPPER(ad), LOWER(soyad), CHAR_LENGTH(soyad) FROM personel;
SELECT CHAR_LENGTH('Çay'), LENGTH('Çay');       -- 3 ve 4 (LENGTH byte sayar!)
SELECT LEFT('Denizcilik', 5);                   -- Deniz
SELECT RIGHT('Denizcilik', 4);                  -- ilik
SELECT SUBSTRING('Denizcilik', 1, 5);           -- Deniz (1. karakterden 5 tane)
SELECT TRIM('   boşluk   ');                    -- baş ve sondaki boşlukları siler
SELECT REPLACE('deneme', 'e', 'a');             -- danama
SELECT LOCATE('z', 'Deniz');                    -- 5 (z kaçıncı karakter?)
SELECT REVERSE('kitap');                        -- patik
SELECT REPEAT('*', 5);                          -- *****
SELECT LPAD('7', 3, '0');                       -- 007 (soldan doldurur)
SELECT ad, CONCAT(LEFT(soyad, 1), '.') AS kisaltma FROM personel;   -- Ahmet Y.


/* =====================================================================
   BÖLÜM 17: MATEMATİK FONKSİYONLARI
   ===================================================================== */

SELECT ROUND(123.456, 2);     -- 123.46
SELECT CEIL(4.1);             -- 5 (yukarı yuvarlar)
SELECT FLOOR(4.9);            -- 4 (aşağı yuvarlar)
SELECT ABS(-7);               -- 7 (mutlak değer)
SELECT POW(2, 10);            -- 1024
SELECT SQRT(144);             -- 12
SELECT 17 % 5, MOD(17, 5);    -- 2 (bölümden kalan)
SELECT 7 / 2, 7 DIV 2;        -- 3.5000 ve 3 (MySQL'de / ondalıklı böler, DIV tam böler)
SELECT RAND();                -- 0 ile 1 arası rastgele sayı


/* =====================================================================
   BÖLÜM 18: PENCERE FONKSİYONLARI (OVER) - MySQL 8.0 ve sonrası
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
   BÖLÜM 19: CTE (WITH) - MySQL 8.0 ve sonrası
   ===================================================================== */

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
DROP INDEX idx_personel_soyad ON personel;
SHOW INDEX FROM kargo;                                      -- tablodaki index'ler

-- Sorgunun index kullanıp kullanmadığını görmek için:
EXPLAIN SELECT * FROM kargo WHERE firma_adi = 'Hızlı Kargo';


/* =====================================================================
   BÖLÜM 22: DEĞİŞKENLER
   ===================================================================== */

-- @ ile başlayan değişkenler oturum boyunca yaşar
SET @kdv = 0.20;
SELECT ad, fiyat, fiyat * (1 + @kdv) AS kdvli FROM urunler;

SELECT MAX(fiyat) INTO @en_pahali FROM urunler;   -- sorgu sonucunu değişkene ata
SELECT @en_pahali AS en_pahali;

SET @kategori = (SELECT id FROM kategoriler WHERE ad = 'İçecek');
SELECT * FROM urunler WHERE kategori_id = @kategori;


/* =====================================================================
   BÖLÜM 23: STORED PROCEDURE (SAKLI YORDAM)
   ---------------------------------------------------------------------
   DELIMITER: Prosedür içinde ; kullanıldığı için, komut bitiş işaretini
   geçici olarak // yapıyoruz. Prosedür bitince tekrar ; yapıyoruz.
   ===================================================================== */

DELIMITER //

-- Parametreli prosedür
CREATE PROCEDURE kategori_urunleri(IN p_kategori_id INT)
BEGIN
    SELECT ad, fiyat, stok FROM urunler WHERE kategori_id = p_kategori_id;
END //

-- Kayıt ekleyen ve yeni id'yi OUT parametresiyle döndüren prosedür
CREATE PROCEDURE urun_ekle(
    IN  p_ad          VARCHAR(40),
    IN  p_fiyat       DECIMAL(8,2),
    IN  p_kategori_id INT,
    IN  p_stok        INT,
    OUT p_yeni_id     INT
)
BEGIN
    INSERT INTO urunler (ad, kategori_id, fiyat, stok)
    VALUES (p_ad, p_kategori_id, p_fiyat, p_stok);
    SET p_yeni_id = LAST_INSERT_ID();
END //

-- Kategoriye zam yapan prosedür
CREATE PROCEDURE fiyat_artir(IN p_kategori_id INT, IN p_yuzde DECIMAL(5,2))
BEGIN
    UPDATE urunler SET fiyat = fiyat * (1 + p_yuzde / 100) WHERE kategori_id = p_kategori_id;
    SELECT CONCAT(ROW_COUNT(), ' ürün güncellendi.') AS mesaj;
END //

-- Değişken, IF ve WHILE örneği (bunlar sadece prosedür/fonksiyon içinde yazılabilir)
CREATE PROCEDURE ornek_program()
BEGIN
    DECLARE v_biten INT;
    DECLARE v_sayac INT DEFAULT 1;
    DECLARE v_metin VARCHAR(50) DEFAULT '';

    SELECT COUNT(*) INTO v_biten FROM urunler WHERE stok = 0;
    IF v_biten > 0 THEN
        SELECT 'Stoğu biten ürün var!' AS mesaj;
    ELSE
        SELECT 'Tüm ürünler stokta.' AS mesaj;
    END IF;

    WHILE v_sayac <= 5 DO
        SET v_metin = CONCAT(v_metin, v_sayac, ' ');
        SET v_sayac = v_sayac + 1;
    END WHILE;
    SELECT v_metin AS sayac;                -- 1 2 3 4 5
END //

DELIMITER ;

CALL kategori_urunleri(1);
CALL urun_ekle('Kalem', 10, 9, 500, @yeni_id);
SELECT @yeni_id AS yeni_id;
CALL fiyat_artir(2, 10);
CALL ornek_program();


/* =====================================================================
   BÖLÜM 24: FONKSİYON
   ---------------------------------------------------------------------
   MySQL'de fonksiyona DETERMINISTIC (aynı girdi = aynı sonuç) veya
   READS SQL DATA (tablodan okur) yazmak gerekir. Yoksa Error 1418 verir.
   ===================================================================== */

DELIMITER //

CREATE FUNCTION kdvli_fiyat(p_fiyat DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN ROUND(p_fiyat * 1.20, 2);
END //

CREATE FUNCTION stok_durumu(p_urun_id INT)
RETURNS VARCHAR(20)
READS SQL DATA
BEGIN
    DECLARE v_stok INT;
    SELECT stok INTO v_stok FROM urunler WHERE id = p_urun_id;
    IF v_stok IS NULL THEN
        RETURN 'Ürün bulunamadı';
    ELSEIF v_stok = 0 THEN
        RETURN 'Tükendi';
    ELSEIF v_stok < 30 THEN
        RETURN 'Azaldı';
    ELSE
        RETURN 'Yeterli';
    END IF;
END //

DELIMITER ;

SELECT ad, fiyat, kdvli_fiyat(fiyat) AS kdvli FROM urunler;
SELECT ad, stok, stok_durumu(id) AS durum FROM urunler;


/* =====================================================================
   BÖLÜM 25: TRANSACTION VE HATA YAKALAMA
   ===================================================================== */

-- ROLLBACK ile geri alma
START TRANSACTION;
    UPDATE urunler SET fiyat = 0;        -- tüm fiyatlar 0 oldu
    SELECT ad, fiyat FROM urunler;       -- 0 görünür
ROLLBACK;                                -- geri alındı
SELECT ad, fiyat FROM urunler;           -- eski fiyatlar geri geldi

-- Hata yakalama: prosedür içinde HANDLER ile
DELIMITER //

CREATE PROCEDURE satis_yap(IN p_personel_id INT, IN p_urun_id INT, IN p_adet INT)
BEGIN
    -- Herhangi bir SQL hatası olursa bu blok çalışır, sonra prosedürden çıkılır
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 @hata = MESSAGE_TEXT;
        ROLLBACK;
        SELECT CONCAT('Hata oluştu, işlem geri alındı: ', @hata) AS mesaj;
    END;

    START TRANSACTION;
        INSERT INTO siparisler (personel_id, urun_id, adet, tarih)
        VALUES (p_personel_id, p_urun_id, p_adet, CURDATE());
        UPDATE urunler SET stok = stok - p_adet WHERE id = p_urun_id;
    COMMIT;
    SELECT 'Satış tamamlandı.' AS mesaj;
END //

DELIMITER ;

CALL satis_yap(1, 8, 1000);                           -- stok yetmez, CHECK hatası, geri alınır
SELECT COUNT(*) AS siparis_sayisi FROM siparisler;   -- sipariş de eklenmedi: 15


/* =====================================================================
   BÖLÜM 26: TRIGGER (TETİKLEYİCİ)
   ===================================================================== */
-- NEW : eklenen / güncellenen satırın yeni hali
-- OLD : silinen / güncellenen satırın eski hali

DELIMITER //

CREATE TRIGGER trg_siparis_stok_dus
AFTER INSERT ON siparisler
FOR EACH ROW
BEGIN
    UPDATE urunler SET stok = stok - NEW.adet WHERE id = NEW.urun_id;
END //

DELIMITER ;

SELECT ad, stok FROM urunler WHERE id = 1;     -- stok: 100
INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES (2, 1, 5, CURDATE());
SELECT ad, stok FROM urunler WHERE id = 1;     -- stok: 95 (trigger düşürdü)
SHOW TRIGGERS;                                 -- tüm trigger'lar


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
       FORMAT(SUM(u.fiyat * s.adet), 2, 'tr_TR') AS ciro
FROM personel p
JOIN siparisler s ON p.id = s.personel_id
JOIN urunler  u ON u.id = s.urun_id
GROUP BY p.ad, p.soyad
ORDER BY SUM(u.fiyat * s.adet) DESC;

-- 3) Performans raporu (CASE + GROUP BY)
SELECT CONCAT(p.ad, ' ', p.soyad) AS ad_soyad,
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

-- 4) Her kategorinin en pahalı ürünü
WITH sirali AS (
    SELECT k.ad AS kategori, u.ad AS urun, u.fiyat,
           ROW_NUMBER() OVER (PARTITION BY k.id ORDER BY u.fiyat DESC) AS sira
    FROM urunler u
    JOIN kategoriler k ON k.id = u.kategori_id
)
SELECT kategori, urun, fiyat FROM sirali WHERE sira = 1;


/* =====================================================================
   BÖLÜM 28: SİSTEM BİLGİSİ KOMUTLARI
   ===================================================================== */

SELECT VERSION();                    -- MySQL sürümü
SELECT DATABASE(), USER();           -- hangi veritabanı, hangi kullanıcı?
SHOW DATABASES;                      -- tüm veritabanları
SHOW TABLES;                         -- bu veritabanındaki tablolar
DESCRIBE urunler;                    -- tablonun yapısı (kısaca: DESC urunler)
SHOW CREATE TABLE urunler;           -- tabloyu oluşturan SQL kodu
SHOW PROCEDURE STATUS WHERE Db = 'magazadb';
SHOW FUNCTION STATUS WHERE Db = 'magazadb';
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema = 'magazadb' AND table_name = 'urunler';


/* =====================================================================
   BÖLÜM 29: KULLANICI VE YETKİ (ELLE ÇALIŞTIRILIR)
   ---------------------------------------------------------------------
   Bu komutlar sunucu ayarlarını değiştirir. Bu yüzden yorum içindedir.
   Denemek için seçip Ctrl+/ ile yorumu kaldır, sonra çalıştır.
   ===================================================================== */

-- 'kullanici'@'localhost' : sadece bu bilgisayardan bağlanabilir
-- 'kullanici'@'%'         : her yerden bağlanabilir
-- CREATE USER 'ogrenci'@'localhost' IDENTIFIED BY 'Guclu.Sifre123';
-- GRANT SELECT ON magazadb.urunler TO 'ogrenci'@'localhost';             -- sadece okuma
-- GRANT INSERT, UPDATE ON magazadb.urunler TO 'ogrenci'@'localhost';
-- REVOKE INSERT, UPDATE ON magazadb.urunler FROM 'ogrenci'@'localhost';  -- yetkiyi geri al
-- GRANT SELECT ON magazadb.* TO 'ogrenci'@'localhost';                   -- tüm tablolar
-- GRANT ALL PRIVILEGES ON magazadb.* TO 'ogrenci'@'localhost';           -- her şey
-- SHOW GRANTS FOR 'ogrenci'@'localhost';                                 -- yetkileri göster
-- ALTER USER 'ogrenci'@'localhost' IDENTIFIED BY 'Yeni.Sifre456';        -- şifre değiştir
-- DROP USER 'ogrenci'@'localhost';                                       -- kullanıcıyı sil
-- SELECT user, host FROM mysql.user;                                     -- tüm kullanıcılar


/* =====================================================================
   VERİ TİPLERİ ÖZETİ
   ---------------------------------------------------------------------
   TINYINT       : -128 ile 127 arası (UNSIGNED: 0 - 255)
   INT           : tam sayı
   BIGINT        : çok büyük tam sayı
   DECIMAL(8,2)  : ondalıklı sayı (fiyat, not). 8 basamak, 2'si virgülden sonra
   FLOAT, DOUBLE : yaklaşık ondalıklı sayı (para için kullanma)
   BOOLEAN       : aslında TINYINT(1). TRUE = 1, FALSE = 0
   CHAR(n)       : tam n karakter
   VARCHAR(n)    : en fazla n karakter metin
   TEXT          : uzun metin (65 bin karaktere kadar)
   ENUM('a','b') : sadece listedeki değerlerden biri
   DATE          : tarih
   TIME          : saat
   DATETIME      : tarih + saat
   TIMESTAMP     : tarih + saat (saat dilimine göre çevrilir)
   JSON          : JSON verisi
   ===================================================================== */
