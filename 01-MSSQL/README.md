# 01 - MSSQL (Microsoft SQL Server) Konu Anlatımı

> Başlamadan önce [00 - Temel Kavramlar](../00-Temel-Kavramlar/README.md) bölümünü oku.
> Tablo, satır, sütun, Primary Key gibi kavramlar orada anlatılıyor.

Bu dosyadaki tüm örnekler [`mssql_ozet.sql`](mssql_ozet.sql) dosyasında **çalıştırılabilir** halde var.
Okurken bir yandan o dosyayı SSMS'te açıp örnekleri çalıştır.

## İçindekiler

**Başlangıç**
1. [MSSQL nedir?](#1-mssql-nedir)
2. [Kurulum](#2-kurulum)
3. [SSMS ile sunucuya bağlanma](#3-ssms-ile-sunucuya-bağlanma)
4. [SSMS arayüzü](#4-ssms-arayüzü)
5. [Veritabanı oluşturma](#5-veritabanı-oluşturma)
6. [Veri tipleri](#6-veri-tipleri)
7. [Tablo oluşturma](#7-tablo-oluşturma)
8. [Örnek veritabanını kurma](#8-örnek-veritabanını-kurma)

**Veri okuma**

9. [SELECT: veri seçme](#9-select-veri-seçme)
10. [WHERE: filtreleme](#10-where-filtreleme)
11. [ORDER BY, TOP, OFFSET: sıralama ve sınırlama](#11-order-by-top-offset-sıralama-ve-sınırlama)
12. [Toplama fonksiyonları ve GROUP BY](#12-toplama-fonksiyonları-ve-group-by)
13. [JOIN: tablo birleştirme](#13-join-tablo-birleştirme)
14. [Alt sorgu (subquery)](#14-alt-sorgu-subquery)
15. [UNION, INTERSECT, EXCEPT](#15-union-intersect-except)

**Veri değiştirme ve tablo yönetimi**

16. [INSERT, UPDATE, DELETE, TRUNCATE](#16-insert-update-delete-truncate)
17. [ALTER TABLE: tabloyu değiştirme](#17-alter-table-tabloyu-değiştirme)
18. [Kısıtlar (constraint)](#18-kısıtlar-constraint)

**Fonksiyonlar**

19. [CASE ve IIF](#19-case-ve-iif)
20. [NULL işlemleri](#20-null-işlemleri)
21. [Tür dönüşümü](#21-tür-dönüşümü)
22. [Tarih fonksiyonları](#22-tarih-fonksiyonları)
23. [Metin ve matematik fonksiyonları](#23-metin-ve-matematik-fonksiyonları)
24. [Pencere fonksiyonları ve CTE](#24-pencere-fonksiyonları-ve-cte)

**Veritabanı nesneleri ve programlama**

25. [VIEW](#25-view)
26. [INDEX](#26-index)
27. [Değişkenler, IF, WHILE](#27-değişkenler-if-while)
28. [Stored Procedure](#28-stored-procedure)
29. [Fonksiyon (Function)](#29-fonksiyon-function)
30. [Transaction ve hata yakalama](#30-transaction-ve-hata-yakalama)
31. [Trigger](#31-trigger)

**Yönetim**

32. [Kullanıcı ve yetki](#32-kullanıcı-ve-yetki)
33. [Yedekleme ve geri yükleme](#33-yedekleme-ve-geri-yükleme)
34. [Komut satırı: sqlcmd](#34-komut-satırı-sqlcmd)
35. [Sık karşılaşılan hatalar](#35-sık-karşılaşılan-hatalar)
36. [Alıştırmalar](#36-alıştırmalar)
37. [Hızlı başvuru tablosu](#37-hızlı-başvuru-tablosu)

---

## 1. MSSQL nedir?

**MSSQL**, Microsoft'un veritabanı sunucusudur. Resmi adı **Microsoft SQL Server**'dır.
Kullandığı SQL diline **T-SQL** (Transact-SQL) denir.

- C# ve .NET ile çok iyi çalışır. Bu yüzden Windows tabanlı şirketlerde çok kullanılır.
- Yönetim programının adı **SSMS**'tir (SQL Server Management Studio).

Ücretsiz sürümler:

| Sürüm | Kimin için? | Sınır |
|---|---|---|
| **Express** | Öğrenme ve küçük projeler | Veritabanı başına en fazla 50 GB (2025 sürümü), az işlemci ve bellek kullanır |
| **Developer** | Öğrenme ve geliştirme | Sınırsız, tüm özellikler açık. Ama canlı (gerçek) sistemde kullanılamaz |

Öğrenmek için ikisi de yeterlidir. Developer daha çok özellik sunar.

---

## 2. Kurulum

<p align="center">
  <img src="gorseller/kurulum-adimlari.svg" alt="SQL Server kurulum adımları" width="900">
</p>

### 2.1 Instance (örnek) kavramı

Bir bilgisayara birden çok SQL Server kurulabilir. Her birine **instance** denir.

| Instance türü | Adı | Bağlanırken yazılan |
|---|---|---|
| Varsayılan instance (Developer genelde böyle kurulur) | `MSSQLSERVER` | `localhost` veya `.` |
| Adlandırılmış instance (Express genelde böyle kurulur) | `SQLEXPRESS` | `localhost\SQLEXPRESS` veya `.\SQLEXPRESS` |

Hangi instance'ların kurulu olduğunu görmek için:
**Başlat > "Hizmetler" (services.msc)** aç. `SQL Server (MSSQLSERVER)` veya `SQL Server (SQLEXPRESS)` satırlarını ara.
Parantez içindeki ad, instance adıdır. Durumu **Çalışıyor** olmalıdır.

### 2.2 Servis çalışmıyorsa

Sunucuya bağlanamıyorsan önce servisin çalıştığından emin ol:

1. `Win + R` bas, `services.msc` yaz, Enter.
2. `SQL Server (...)` satırına sağ tıkla, **Başlat**'a bas.
3. Bilgisayar açılınca kendisi başlasın istiyorsan: sağ tık > Özellikler > Başlangıç türü: **Otomatik**.

---

## 3. SSMS ile sunucuya bağlanma

SSMS'i açınca ilk olarak **Connect** penceresi gelir.

<p align="center">
  <img src="gorseller/ssms-baglanti.svg" alt="SSMS bağlantı penceresi" width="900">
</p>

| Alan | Ne yazılır? |
|---|---|
| **Server Name** | `.` veya `localhost`. Express sürümü için `.\SQLEXPRESS` |
| **Authentication** | Öğrenirken `Windows Authentication` seç. Şifre gerekmez |
| **Encrypt** | `Optional` kalabilir |
| **Trust Server Certificate** | Sertifika hatası alırsan işaretle |

> Eski SSMS sürümlerinde pencerenin adı **Connect to Server**'dır ve en üstte bir de **Server type: Database Engine** alanı vardır. Alanların anlamı aynıdır.

**Connect**'e bas. Bağlantı başarılı olursa sol tarafta **Object Explorer** açılır.

> **Windows Authentication ile SQL Server Authentication farkı:**
> Windows Authentication'da bilgisayarın kullanıcısı ile girersin, şifre sorulmaz.
> SQL Server Authentication'da SQL Server'ın kendi kullanıcısı (`sa` gibi) ve şifresi ile girersin.
> C# gibi programlardan bağlanırken bazen SQL Server Authentication gerekir. Nasıl açılacağı [32. bölümde](#32-kullanıcı-ve-yetki) anlatılıyor.

---

## 4. SSMS arayüzü

<p align="center">
  <img src="gorseller/ssms-arayuz.svg" alt="SSMS arayüzü" width="900">
</p>

Soldaki **Object Explorer** ağacında bir veritabanını açınca içindekiler şöyle görünür:

<p align="center">
  <img src="gorseller/ssms-object-explorer.svg" alt="Object Explorer ağacı" width="900">
</p>

### 4.1 İlk sorgunu çalıştır

1. Üstteki **New Query** düğmesine bas (veya `Ctrl + N`).
2. Açılan beyaz sayfaya şunu yaz:
   ```sql
   SELECT @@VERSION;
   ```
3. **Execute**'a bas (veya `F5`).
4. Alttaki **Results** sekmesinde SQL Server sürümünü görürsün.

### 4.2 Bilmen gereken davranışlar

- **Sadece seçili kısım çalışır.** Sayfada 20 sorgu varsa ve birini fareyle seçip F5'e basarsan sadece o çalışır. Hiçbir şey seçili değilse **tüm sayfa** çalışır.
- **Sorgu hangi veritabanında çalışıyor?** Araç çubuğundaki açılır kutuya bak. Yanlış veritabanı seçiliyse "Invalid object name" hatası alırsın.
- **Kırmızı dalgalı çizgi** her zaman hata demek değildir. Yeni oluşturduğun tabloyu SSMS henüz tanımıyor olabilir. `Ctrl + Shift + R` ile hafızasını yenile.
- **PRINT ile yazılan mesajlar** Results'ta değil, **Messages** sekmesinde görünür.

### 4.3 Klavye kısayolları

| Kısayol | Ne yapar? |
|---|---|
| `F5` veya `Ctrl + E` | Sorguyu çalıştırır |
| `Ctrl + N` | Yeni sorgu sayfası |
| `Ctrl + O` | `.sql` dosyası açar |
| `Ctrl + S` | Sorguyu dosyaya kaydeder |
| `Ctrl + K`, sonra `Ctrl + C` | Seçili satırları yorum yapar (`--`) |
| `Ctrl + K`, sonra `Ctrl + U` | Yorumu kaldırır |
| `Ctrl + R` | Sonuç panelini gizler / gösterir |
| `Ctrl + Shift + R` | IntelliSense'i yeniler (kırmızı çizgileri düzeltir) |
| `Ctrl + Shift + U` / `Ctrl + Shift + L` | Seçili metni BÜYÜK / küçük harf yapar |
| `Alt + F1` | Seçili tablo adının yapısını gösterir |
| `F8` | Object Explorer'ı açar |
| `Ctrl + L` | Sorgunun çalışma planını gösterir (ileri seviye) |

### 4.4 Sık kullanılan sağ tık menüleri

<p align="center">
  <img src="gorseller/ssms-sag-tik.svg" alt="SSMS sağ tık menüleri" width="900">
</p>

> **Edit Top 200 Rows** ile verileri Excel gibi elle değiştirebilirsin. Değişiklik, hücreden çıkınca kaydedilir.

---

## 5. Veritabanı oluşturma

### 5.1 Arayüzle

<p align="center">
  <img src="gorseller/ssms-yeni-veritabani.svg" alt="Yeni veritabanı" width="900">
</p>

### 5.2 SQL ile

```sql
CREATE DATABASE MagazaDB;
GO
USE MagazaDB;     -- bundan sonraki komutlar MagazaDB içinde çalışır
GO
```

Türkçe sıralama ve karşılaştırma için veritabanını Türkçe kurallarla da oluşturabilirsin:

```sql
CREATE DATABASE MagazaDB COLLATE Turkish_CI_AS;
```

`Turkish_CI_AS`: Türkçe kurallar, büyük/küçük harf duyarsız (**CI**), aksan duyarlı (**AS**).

Veritabanını silmek:

```sql
USE master;            -- silinecek veritabanının içindeyken silinemez
DROP DATABASE MagazaDB;
```

### 5.3 GO nedir?

`GO`, SQL komutu **değildir**. SSMS'e "buraya kadar olan kısmı gönder, sonra devam et" der.
Kodu **parçalara (batch)** böler.

Şu komutlar kendi parçalarında **tek başına** olmak zorundadır, bu yüzden öncesine ve sonrasına `GO` yazılır:
`CREATE VIEW`, `CREATE PROCEDURE`, `CREATE FUNCTION`, `CREATE TRIGGER`.

```sql
GO
CREATE VIEW v_ornek AS SELECT * FROM urunler;
GO
```

### 5.4 Sistem veritabanları

Object Explorer'da **System Databases** klasöründe dört veritabanı vardır. **Bunlara dokunma.**

| Ad | Görevi |
|---|---|
| `master` | Sunucunun tüm ayarları ve veritabanlarının listesi |
| `model` | Yeni veritabanları bunun kopyası olarak oluşturulur |
| `msdb` | Zamanlanmış görevler ve yedek geçmişi |
| `tempdb` | Geçici işlemler. Sunucu her açıldığında sıfırlanır |

---

## 6. Veri tipleri

| Tip | Ne saklar? | Örnek |
|---|---|---|
| `INT` | Tam sayı (yaklaşık ±2 milyar) | `42` |
| `BIGINT` | Çok büyük tam sayı | `9000000000` |
| `TINYINT` | 0 - 255 arası | Yaş, not |
| `DECIMAL(p,s)` | Ondalıklı sayı. `p`: toplam basamak, `s`: virgülden sonra | `DECIMAL(8,2)` → `123456.78` |
| `MONEY` | Para | `1250.50` |
| `BIT` | 0 veya 1 | Aktif mi? |
| `NVARCHAR(n)` | En fazla `n` karakter metin, **Türkçe karakter destekler** | `N'Çağrı'` |
| `NVARCHAR(MAX)` | Çok uzun metin | Makale |
| `VARCHAR(n)` | Metin, **Türkçe karakterde sorun çıkabilir** | `'abc'` |
| `CHAR(n)` | Tam `n` karakter, eksikse boşlukla doldurur | `'TR'` |
| `DATE` | Tarih | `'2025-03-15'` |
| `TIME` | Saat | `'14:30:00'` |
| `DATETIME2` | Tarih ve saat | `'2025-03-15 14:30:00'` |

### Türkçe karakterler için N harfi

MSSQL'de Türkçe karakterli metin yazarken:

1. Sütun tipi `NVARCHAR` olmalı.
2. Metnin başına **`N`** yazılmalı.

```sql
INSERT INTO personel (ad) VALUES ('Şükrü');   -- veritabanı ayarına göre "?ükrü" olabilir
INSERT INTO personel (ad) VALUES (N'Şükrü');  -- her zaman doğru: "Şükrü"
```

---

## 7. Tablo oluşturma

### 7.1 Arayüzle

<p align="center">
  <img src="gorseller/ssms-tablo-tasarim.svg" alt="SSMS tablo tasarım ekranı" width="900">
</p>

> **"Saving changes is not permitted" hatası:** Tasarım ekranında var olan tabloyu değiştirirken bu hatayı alabilirsin.
> Çözüm: **Tools > Options > Designers > Table and Database Designers** içinde
> **"Prevent saving changes that require table re-creation"** işaretini kaldır.

### 7.2 SQL ile

Temel yapı:

```sql
CREATE TABLE tablo_adi (
    sutun1 VERI_TIPI KURALLAR,
    sutun2 VERI_TIPI KURALLAR,
    ...
    sutunN VERI_TIPI KURALLAR      -- son sütundan sonra virgül YOK
);
```

Örnek:

```sql
CREATE TABLE kategoriler (
    id  INT IDENTITY(1,1) PRIMARY KEY,
    ad  NVARCHAR(30) NOT NULL
);

CREATE TABLE urunler (
    id           INT IDENTITY(1,1) PRIMARY KEY,
    ad           NVARCHAR(40) NOT NULL,
    kategori_id  INT NULL REFERENCES kategoriler(id),
    fiyat        DECIMAL(8,2) NOT NULL,
    stok         INT NOT NULL DEFAULT 0,
    CONSTRAINT ck_urunler_stok CHECK (stok >= 0)
);
```

Satır satır açıklama:

| Kod | Anlamı |
|---|---|
| `IDENTITY(1,1)` | Değer otomatik verilir. 1'den başlar, 1'er artar |
| `PRIMARY KEY` | Birincil anahtar. Eşsiz ve boş olamaz |
| `NOT NULL` | Boş bırakılamaz |
| `NULL` | Boş bırakılabilir (yazmasan da varsayılan budur) |
| `REFERENCES kategoriler(id)` | Foreign Key. Sadece `kategoriler` tablosunda olan bir `id` yazılabilir |
| `DEFAULT 0` | Değer yazılmazsa 0 kabul edilir |
| `CHECK (stok >= 0)` | Stok eksi olamaz |

Tabloyu silmek:

```sql
DROP TABLE urunler;
DROP TABLE IF EXISTS urunler;   -- tablo yoksa hata vermez
```

Tablonun yapısını görmek:

```sql
EXEC sp_help 'urunler';         -- veya tablo adını seçip Alt + F1
```

---

## 8. Örnek veritabanını kurma

Bu dersteki örnekler **MagazaDB** veritabanını kullanır. Yapısı [Temel Kavramlar - 17. bölümde](../00-Temel-Kavramlar/README.md#17-örnek-veritabanı-magazadb) anlatılıyor.

1. SSMS'te **File > Open > File...** ile [`mssql_ozet.sql`](mssql_ozet.sql) dosyasını aç.
2. Dosyanın başındaki **BÖLÜM 0: HAZIRLIK** kısmını fareyle seç.
3. `F5`'e bas.
4. Object Explorer'da **Databases**'e sağ tıkla, **Refresh**'e bas. `MagazaDB` görünür.
5. `MagazaDB > Tables` altında 5 tablo olmalı: `kategoriler`, `urunler`, `personel`, `kargo`, `siparisler`.

> Dosyayı istediğin kadar tekrar çalıştırabilirsin. Her seferinde tablolar silinip baştan kurulur.

Kontrol et:

```sql
USE MagazaDB;
SELECT * FROM urunler;    -- 13 satır gelmeli
```

---

## 9. SELECT: veri seçme

`SELECT`, tablodan veri **okur**. Veriyi değiştirmez, sadece gösterir.

```sql
SELECT sutunlar FROM tablo;
```

```sql
SELECT * FROM urunler;                       -- * : tüm sütunlar
SELECT ad, fiyat FROM urunler;               -- sadece ad ve fiyat
SELECT ad AS urun_adi FROM urunler;          -- AS: sütuna takma ad
SELECT ad, fiyat * 1.20 AS kdvli FROM urunler;   -- hesaplanmış sütun
```

### Metin birleştirme

```sql
SELECT ad + ' ' + soyad AS ad_soyad FROM personel;      -- + ile
SELECT CONCAT(ad, ' ', soyad) AS ad_soyad FROM personel; -- CONCAT ile
```

Fark: `+` ile birleştirirken parçalardan biri `NULL` ise sonuç `NULL` olur. `CONCAT` ise `NULL`'u boş metin kabul eder.

### DISTINCT: tekrarları kaldırma

```sql
SELECT unvan FROM personel;           -- Bay, Bayan, Bay, Bayan, Bay... (8 satır)
SELECT DISTINCT unvan FROM personel;  -- Bay, Bayan (2 satır)
```

> **İpucu:** Gerçek projelerde `SELECT *` yerine ihtiyacın olan sütunları yaz. Daha hızlı ve anlaşılırdır.

---

## 10. WHERE: filtreleme

`WHERE`, sadece **şartı sağlayan** satırları getirir.

```sql
SELECT * FROM urunler WHERE fiyat > 100;
```

### Karşılaştırma operatörleri

| Operatör | Anlamı | Örnek |
|---|---|---|
| `=` | Eşit | `id = 1` |
| `<>` veya `!=` | Eşit değil | `unvan <> N'Bay'` |
| `>` `<` | Büyük, küçük | `fiyat > 100` |
| `>=` `<=` | Büyük eşit, küçük eşit | `stok <= 10` |

### AND, OR, NOT

```sql
SELECT * FROM urunler WHERE fiyat > 30 AND stok > 50;                -- ikisi de doğru olmalı
SELECT * FROM urunler WHERE kategori_id = 1 OR kategori_id = 2;      -- biri doğru olsa yeter
SELECT * FROM urunler WHERE NOT (fiyat > 100);                       -- şartın tersi
```

`AND` ile `OR` birlikte kullanılacaksa **parantez** kullan:

```sql
-- Kategorisi 1 veya 2 olan VE fiyatı 20'den büyük ürünler
SELECT * FROM urunler WHERE (kategori_id = 1 OR kategori_id = 2) AND fiyat > 20;
```

### BETWEEN: aralık

```sql
SELECT * FROM personel WHERE id BETWEEN 2 AND 5;        -- 2, 3, 4, 5 (uçlar dahil)
SELECT * FROM personel WHERE id NOT BETWEEN 2 AND 5;
SELECT * FROM siparisler WHERE tarih BETWEEN '2025-03-01' AND '2025-03-31';
```

### IN: listede var mı?

```sql
SELECT * FROM urunler WHERE kategori_id IN (1, 2, 3);
-- Aynısı: WHERE kategori_id = 1 OR kategori_id = 2 OR kategori_id = 3
```

### LIKE: metin içinde arama

| Joker | Anlamı | Örnek | Bulduğu |
|---|---|---|---|
| `%` | Herhangi sayıda karakter (hiç olmayabilir) | `'A%'` | A ile başlayanlar |
| `_` | Tam olarak bir karakter | `'_e%'` | 2. harfi e olanlar |
| `[...]` | Parantezdeki harflerden biri | `'[AE]%'` | A veya E ile başlayanlar |
| `[^...]` | Parantezdeki harfler dışında biri | `'[^A]%'` | A ile başlamayanlar |

```sql
SELECT * FROM personel WHERE ad LIKE 'A%';       -- Ahmet, Ayşe
SELECT * FROM personel WHERE ad LIKE '%e%';      -- içinde e geçenler
SELECT * FROM personel WHERE ad LIKE '%t';       -- t ile bitenler
SELECT * FROM personel WHERE ad NOT LIKE '%e%';
```

> MSSQL'de `LIKE` varsayılan olarak büyük/küçük harfe **duyarsızdır**. `'a%'` yazsan da Ahmet gelir.

### IS NULL: boş mu?

```sql
SELECT * FROM urunler WHERE kategori_id IS NULL;       -- Defter
SELECT * FROM urunler WHERE kategori_id IS NOT NULL;
-- WHERE kategori_id = NULL  → YANLIŞ, hiçbir şey getirmez
```

---

## 11. ORDER BY, TOP, OFFSET: sıralama ve sınırlama

### ORDER BY

```sql
SELECT * FROM urunler ORDER BY fiyat;            -- küçükten büyüğe (ASC varsayılandır)
SELECT * FROM urunler ORDER BY fiyat DESC;       -- büyükten küçüğe
SELECT * FROM urunler ORDER BY kategori_id, fiyat DESC;   -- önce kategoriye, sonra fiyata göre
```

> `ORDER BY` yazmazsan sonuçların sırası **garanti değildir**.

### TOP: ilk n satır

```sql
SELECT TOP 3 ad, fiyat FROM urunler ORDER BY fiyat DESC;    -- en pahalı 3 ürün
SELECT TOP 50 PERCENT ad FROM kategoriler;                  -- satırların yarısı
```

### WITH TIES: eşitleri de getir

```sql
SELECT TOP 2 WITH TIES ad, fiyat FROM urunler ORDER BY fiyat;
```

| ad | fiyat |
|---|---|
| Ayran | 15.00 |
| Bisküvi | 20.00 |
| Kekik | 20.00 |

2 satır istedik ama 3 geldi. Çünkü 2. satırdaki 20.00 ile Kekik'in fiyatı aynı.

### OFFSET - FETCH: sayfalama

```sql
-- İlk 5 satırı atla, sonraki 3 satırı getir
SELECT id, ad FROM kategoriler ORDER BY id OFFSET 5 ROWS FETCH NEXT 3 ROWS ONLY;
```

Web sitelerindeki "Sayfa 1, 2, 3..." yapısı böyle yapılır. Sayfa başına 10 kayıt için:
`OFFSET (sayfa_no - 1) * 10 ROWS FETCH NEXT 10 ROWS ONLY`

---

## 12. Toplama fonksiyonları ve GROUP BY

<p align="center">
  <img src="../00-Temel-Kavramlar/gorseller/group-by.svg" alt="GROUP BY" width="900">
</p>

### Toplama fonksiyonları

```sql
SELECT COUNT(*)           FROM urunler;   -- satır sayısı: 13
SELECT COUNT(kategori_id) FROM urunler;   -- NULL olmayanları sayar: 12
SELECT SUM(stok)          FROM urunler;   -- toplam
SELECT AVG(fiyat)         FROM urunler;   -- ortalama
SELECT MIN(fiyat), MAX(fiyat) FROM urunler;
```

### GROUP BY

```sql
SELECT unvan, COUNT(*) AS kisi_sayisi
FROM personel
GROUP BY unvan;
```

| unvan | kisi_sayisi |
|---|---|
| Bay | 4 |
| Bayan | 4 |

Birden çok hesap aynı anda yapılabilir:

```sql
SELECT kategori_id, COUNT(*) AS urun_sayisi, AVG(fiyat) AS ort_fiyat, SUM(stok) AS toplam_stok
FROM urunler
GROUP BY kategori_id;
```

### HAVING: grupları filtreleme

```sql
-- Fiyatı 20'den büyük ürünler arasında, 1'den fazla ürünü olan kategoriler
SELECT kategori_id, COUNT(*) AS adet
FROM urunler
WHERE fiyat > 20            -- 1) önce satırları süz
GROUP BY kategori_id        -- 2) sonra grupla
HAVING COUNT(*) > 1;        -- 3) sonra grupları süz
```

| | WHERE | HAVING |
|---|---|---|
| Ne zaman çalışır? | Gruplamadan **önce** | Gruplamadan **sonra** |
| Neyi süzer? | Satırları | Grupları |
| `COUNT`, `SUM` kullanılabilir mi? | Hayır | Evet |

### Koşullu sayma

```sql
SELECT COUNT(CASE WHEN unvan = N'Bay'   THEN 1 END) AS bay,
       COUNT(CASE WHEN unvan = N'Bayan' THEN 1 END) AS bayan
FROM personel;
```

### STRING_AGG: metinleri yan yana birleştirme

```sql
SELECT kategori_id, STRING_AGG(ad, ', ') AS urunler
FROM urunler
GROUP BY kategori_id;
-- 1 | Çay, Ayran
-- 2 | Cips, Bisküvi ...
```

---

## 13. JOIN: tablo birleştirme

<p align="center">
  <img src="../00-Temel-Kavramlar/gorseller/join-turleri.svg" alt="JOIN türleri" width="900">
</p>

Temel yapı:

```sql
SELECT ...
FROM tablo1 t1
JOIN tablo2 t2 ON t1.sutun = t2.sutun;
```

### INNER JOIN: sadece eşleşenler

```sql
SELECT u.ad AS urun, k.ad AS kategori
FROM urunler u
INNER JOIN kategoriler k ON u.kategori_id = k.id;
```

Defter gelmez (kategorisi yok). Kırtasiye gelmez (ürünü yok). Sadece `INNER` yazmadan `JOIN` de yazılabilir.

### LEFT JOIN: soldakilerin hepsi

```sql
SELECT u.ad AS urun, k.ad AS kategori
FROM urunler u
LEFT JOIN kategoriler k ON u.kategori_id = k.id;
```

Defter gelir, kategorisi `NULL` görünür.

### RIGHT JOIN ve FULL OUTER JOIN

```sql
-- Sağdakilerin hepsi: ürünü olmayan Kırtasiye de gelir
SELECT u.ad, k.ad FROM urunler u RIGHT JOIN kategoriler k ON u.kategori_id = k.id;

-- İki tarafın hepsi: hem Defter hem Kırtasiye gelir
SELECT u.ad, k.ad FROM urunler u FULL OUTER JOIN kategoriler k ON u.kategori_id = k.id;
```

### Üç tablo birleştirme

```sql
SELECT p.ad + ' ' + p.soyad AS personel, u.ad AS urun, s.adet, s.tarih
FROM siparisler s
JOIN personel p ON s.personel_id = p.id
JOIN urunler  u ON s.urun_id     = u.id
ORDER BY s.tarih;
```

Her `JOIN` bir tabloyu daha ekler. Her biri için `ON` ile eşleşme kuralı yazılır.

### Eşleşmeyenleri bulma

```sql
-- Hiç satış yapmamış personel
SELECT p.ad, p.soyad
FROM personel p
LEFT JOIN siparisler s ON s.personel_id = p.id
WHERE s.id IS NULL;
-- Kerem Arslan, Ebru Koç
```

> **Takma ad (alias):** `urunler u` yazınca artık `urunler` yerine `u` kullanırsın.
> İki tabloda da aynı adlı sütun varsa (`ad` gibi) hangi tablonunkini istediğini **mutlaka** belirtmelisin: `u.ad`, `k.ad`.

---

## 14. Alt sorgu (subquery)

Bir sorgunun içine yazılan sorguya **alt sorgu** denir. Önce içteki sorgu çalışır.

```sql
-- Fiyatı ortalamanın üzerinde olan ürünler
SELECT ad, fiyat FROM urunler
WHERE fiyat > (SELECT AVG(fiyat) FROM urunler);
```

```sql
-- Hiç satılmamış ürünler
SELECT ad FROM urunler
WHERE id NOT IN (SELECT urun_id FROM siparisler);
```

```sql
-- En az bir ürünü olan kategoriler
SELECT k.ad FROM kategoriler k
WHERE EXISTS (SELECT 1 FROM urunler u WHERE u.kategori_id = k.id);
```

`EXISTS`: içteki sorgu en az bir satır döndürüyorsa **doğru** kabul edilir.

---

## 15. UNION, INTERSECT, EXCEPT

İki sorgunun sonucunu **alt alta** birleştirir.

```sql
SELECT ad FROM personel
UNION
SELECT firma_adi FROM kargo;
```

| Komut | Sonuç |
|---|---|
| `UNION` | İki sonucu alt alta ekler, **tekrar edenleri teke indirir** |
| `UNION ALL` | İki sonucu alt alta ekler, tekrarları **bırakır** (daha hızlı) |
| `INTERSECT` | Sadece **iki sorguda da** olanlar |
| `EXCEPT` | İlk sorguda olup **ikincide olmayanlar** |

Kural: İki sorguda **sütun sayısı aynı** ve **tipleri uyumlu** olmalı.

```sql
-- Ürünü olmayan kategori numaraları
SELECT id FROM kategoriler
EXCEPT
SELECT kategori_id FROM urunler;    -- 9 (Kırtasiye)
```

> JOIN ile UNION farkı: JOIN tabloları **yan yana** (sütun olarak), UNION **alt alta** (satır olarak) birleştirir.

---

## 16. INSERT, UPDATE, DELETE, TRUNCATE

### INSERT: ekleme

```sql
INSERT INTO kargo (firma_adi, telefon) VALUES (N'Yeni Kargo', '0312 333 33 33');

-- Birden çok satır
INSERT INTO kategoriler (ad) VALUES (N'Oyuncak'), (N'Kitap');

-- Sütun adı yazmadan: tüm sütunlara sırayla değer verilmeli (IDENTITY hariç)
INSERT INTO kargo VALUES (N'Selamünaleyküm', '000000');

-- Başka sorgunun sonucunu ekleme
INSERT INTO tablo (a, b) SELECT ad, soyad FROM personel WHERE unvan = N'Bayan';
```

Eklenen satırın `id`'sini öğrenmek:

```sql
INSERT INTO tablo (a) VALUES (N'yeni');
SELECT SCOPE_IDENTITY();                                   -- yöntem 1

INSERT INTO tablo (a) OUTPUT inserted.id VALUES (N'yeni'); -- yöntem 2
```

### UPDATE: güncelleme

```sql
UPDATE tablo SET sutun = yeni_deger WHERE sart;
```

```sql
UPDATE kargo   SET telefon = '111111' WHERE telefon = '000000';
UPDATE urunler SET fiyat = fiyat + 5 WHERE id = 1;            -- 5 TL zam
UPDATE urunler SET fiyat += 5, stok -= 1 WHERE id = 2;        -- kısa yazım
UPDATE urunler SET fiyat = fiyat * 1.10 WHERE kategori_id = 3; -- %10 zam
```

> ⚠️ **`WHERE` yazmayı unutursan tablodaki TÜM satırlar değişir!**
> Önce aynı `WHERE` ile `SELECT` çalıştır, hangi satırların değişeceğini gör. Sonra `UPDATE` yap.

### DELETE: silme

```sql
DELETE FROM tablo WHERE a = N'yeni';   -- şarta uyanları siler
DELETE FROM tablo;                     -- TÜM satırları siler
```

### TRUNCATE: tabloyu boşaltma

```sql
TRUNCATE TABLE tablo;
```

### DELETE, TRUNCATE, DROP farkı

| | `DELETE` | `TRUNCATE` | `DROP` |
|---|---|---|---|
| Ne siler? | Satırları | Tüm satırları | Tabloyu tamamen (yapısıyla) |
| `WHERE` kullanılır mı? | Evet | Hayır | Hayır |
| `IDENTITY` sıfırlanır mı? | Hayır, kaldığı yerden devam eder | Evet, 1'den başlar | Tablo yok olur |
| Hız | Yavaş (tek tek siler) | Çok hızlı | Çok hızlı |
| Foreign Key ile bağlı tabloda | Çalışır (bağlı satır yoksa) | Çalışmaz | Çalışmaz |

---

## 17. ALTER TABLE: tabloyu değiştirme

Var olan tablonun yapısını değiştirir. Veriler silinmez.

```sql
ALTER TABLE altertablo ADD d NVARCHAR(10);              -- sütun ekle
ALTER TABLE altertablo ALTER COLUMN a NVARCHAR(10);     -- veri tipini değiştir
ALTER TABLE altertablo DROP COLUMN d;                   -- sütunu sil
EXEC sp_rename 'altertablo.b', 'yeni_ad', 'COLUMN';     -- sütun adını değiştir
EXEC sp_rename 'altertablo', 'yeni_tablo_adi';          -- tablo adını değiştir
```

> MSSQL'de sütun adı `ALTER TABLE` ile değil, `sp_rename` prosedürü ile değiştirilir.

---

## 18. Kısıtlar (constraint)

Kısıtlar, tabloya **yanlış veri girmesini engelleyen** kurallardır.

| Kısıt | Ne yapar? | Örnek |
|---|---|---|
| `PRIMARY KEY` | Eşsiz ve boş olamaz | `id INT PRIMARY KEY` |
| `FOREIGN KEY` | Başka tablodaki değere bağlar | `REFERENCES kategoriler(id)` |
| `UNIQUE` | Aynı değer iki kez yazılamaz | `email NVARCHAR(50) UNIQUE` |
| `CHECK` | Şarta uymayan değer yazılamaz | `CHECK (puan BETWEEN 0 AND 100)` |
| `DEFAULT` | Değer verilmezse bu kullanılır | `DEFAULT GETDATE()` |
| `NOT NULL` | Boş bırakılamaz | `ad NVARCHAR(30) NOT NULL` |

### Kısıta isim verme

```sql
CREATE TABLE checktablo (
    a INT CONSTRAINT chk_sutuna CHECK (a > 20)   -- kısıtın adı: chk_sutuna
);
INSERT INTO checktablo (a) VALUES (21);   -- çalışır
INSERT INTO checktablo (a) VALUES (15);   -- HATA: CHECK kuralına uymuyor
```

İsim vermezsen SQL Server `CK__checktab__a__3B75D760` gibi karışık bir isim verir. Silmek istediğinde bu ismi bulman gerekir.

### Sonradan ekleme ve kaldırma

```sql
ALTER TABLE checktablo ADD CONSTRAINT uq_sutuna UNIQUE (a);   -- ekle
ALTER TABLE checktablo DROP CONSTRAINT uq_sutuna;             -- kaldır
```

### Foreign Key ve ON DELETE CASCADE

```sql
CREATE TABLE notlar (
    id          INT IDENTITY(1,1) PRIMARY KEY,
    ogrenci_id  INT NOT NULL,
    puan        TINYINT CHECK (puan <= 100),
    CONSTRAINT fk_notlar_ogrenci FOREIGN KEY (ogrenci_id)
        REFERENCES ogrenciler(id) ON DELETE CASCADE
);
```

| Seçenek | Ana kayıt silinince bağlı kayıtlara ne olur? |
|---|---|
| (hiçbir şey yazmamak) | Silme işlemi **hata verir**. Önce bağlı kayıtları silmen gerekir |
| `ON DELETE CASCADE` | Bağlı kayıtlar da **otomatik silinir** |
| `ON DELETE SET NULL` | Bağlı kayıtlardaki değer `NULL` yapılır |

---

## 19. CASE ve IIF

`CASE`, SQL'in **if - else** yapısıdır.

```sql
CASE
    WHEN şart1 THEN sonuç1
    WHEN şart2 THEN sonuç2
    ELSE sonuç3
END
```

```sql
SELECT ad, fiyat,
    CASE
        WHEN fiyat < 50  THEN N'Ucuz'
        WHEN fiyat < 200 THEN N'Orta'
        ELSE N'Pahalı'
    END AS fiyat_grubu
FROM urunler;
```

Şartlar **yukarıdan aşağı** kontrol edilir. İlk doğru olan şartın sonucu alınır.

`IIF`, tek şartlı kısa yazımdır:

```sql
SELECT ad, IIF(stok = 0, N'Tükendi', N'Var') AS durum FROM urunler;
-- IIF(şart, doğruysa, yanlışsa)
```

---

## 20. NULL işlemleri

| Fonksiyon | Ne yapar? | Örnek | Sonuç |
|---|---|---|---|
| `ISNULL(a, b)` | `a` NULL ise `b`'yi döndürür | `ISNULL(NULL, 0)` | `0` |
| `COALESCE(a, b, c...)` | İlk NULL olmayanı döndürür | `COALESCE(NULL, NULL, 5)` | `5` |
| `NULLIF(a, b)` | `a = b` ise NULL döndürür | `NULLIF(0, 0)` | `NULL` |

```sql
SELECT u.ad, COALESCE(k.ad, N'Kategorisiz') AS kategori
FROM urunler u LEFT JOIN kategoriler k ON u.kategori_id = k.id;

-- Sıfıra bölme hatasını önleme: stok 0 ise NULL'a böler, hata yerine NULL döner
SELECT ad, fiyat / NULLIF(stok, 0) AS oran FROM urunler;
```

---

## 21. Tür dönüşümü

### CAST

```sql
SELECT CAST(25.99 AS INT);          -- 25 (ondalık kısım KESİLİR, yuvarlanmaz)
SELECT CAST('42' AS INT) + 8;       -- 50
SELECT CAST(GETDATE() AS DATE);     -- sadece tarih
```

### CONVERT: tarih biçimlendirme

```sql
SELECT CONVERT(VARCHAR, GETDATE(), 104);   -- gg.aa.yyyy
```

| Stil | Biçim | Örnek |
|---|---|---|
| `103` | gg/aa/yyyy | 15/03/2025 |
| `104` | gg.aa.yyyy | 15.03.2025 |
| `108` | ss:dd:sn | 14:30:00 |
| `112` | yyyyaagg | 20250315 |
| `120` | yyyy-aa-gg ss:dd:sn | 2025-03-15 14:30:00 |

### TRY_CAST: güvenli dönüşüm

```sql
SELECT CAST('abc' AS INT);       -- HATA verir
SELECT TRY_CAST('abc' AS INT);   -- hata vermez, NULL döndürür
```

### FORMAT: Türkçe biçim

```sql
SELECT FORMAT(GETDATE(), 'dd MMMM yyyy dddd', 'tr-TR');  -- 15 Mart 2025 Cumartesi
SELECT FORMAT(1250.5, 'N2', 'tr-TR');                    -- 1.250,50
SELECT FORMAT(1250.5, 'C',  'tr-TR');                    -- ₺1.250,50
```

---

## 22. Tarih fonksiyonları

| Fonksiyon | Ne yapar? |
|---|---|
| `GETDATE()` | Şu anki tarih ve saat |
| `YEAR(t)`, `MONTH(t)`, `DAY(t)` | Yılı, ayı, günü verir |
| `DATEPART(WEEKDAY, t)` | Tarihin bir parçasını sayı olarak verir |
| `DATENAME(MONTH, t)` | Parçanın adını verir (ay adı) |
| `DATEADD(DAY, 30, t)` | Tarihe ekleme yapar (eksi sayı ile çıkarma) |
| `DATEDIFF(DAY, t1, t2)` | İki tarih arasındaki farkı verir |
| `EOMONTH(t)` | Ayın son günü |

Birimler: `YEAR`, `MONTH`, `DAY`, `HOUR`, `MINUTE`, `SECOND`, `WEEK`

```sql
SELECT DATEADD(MONTH, -1, GETDATE());               -- 1 ay önce
SELECT DATEDIFF(DAY, '2025-01-01', '2025-12-31');   -- 364

-- Yaşı 60'tan büyük olan veya unvanı Bay olan personel
SELECT ad, soyad, DATEDIFF(YEAR, dogum_tarihi, GETDATE()) AS yas
FROM personel
WHERE unvan = N'Bay' OR DATEDIFF(YEAR, dogum_tarihi, GETDATE()) > 60;
```

> `DATEDIFF(YEAR, ...)` sadece yıl farkına bakar, doğum gününün geçip geçmediğine bakmaz. Yaklaşık yaş verir.

Aylık rapor:

```sql
SELECT MONTH(tarih) AS ay, SUM(adet) AS toplam_adet
FROM siparisler
GROUP BY MONTH(tarih)
ORDER BY ay;
```

---

## 23. Metin ve matematik fonksiyonları

### Metin

| Fonksiyon | Örnek | Sonuç |
|---|---|---|
| `LEN` | `LEN('Deniz')` | `5` |
| `UPPER` / `LOWER` | `UPPER('deniz')` | `DENIZ` |
| `LEFT` / `RIGHT` | `LEFT('Denizcilik', 5)` | `Deniz` |
| `SUBSTRING` | `SUBSTRING('Denizcilik', 6, 5)` | `cilik` |
| `TRIM` | `TRIM('  a  ')` | `a` |
| `REPLACE` | `REPLACE('deneme', 'e', 'a')` | `danama` |
| `CHARINDEX` | `CHARINDEX('z', 'Deniz')` | `5` |
| `REVERSE` | `REVERSE('kitap')` | `patik` |
| `REPLICATE` | `REPLICATE('*', 3)` | `***` |
| `CONCAT` | `CONCAT('a', 'b', 'c')` | `abc` |

```sql
SELECT ad, LEFT(soyad, 1) + '.' AS kisaltma FROM personel;   -- Ahmet Y.
```

### Matematik

| Fonksiyon | Örnek | Sonuç |
|---|---|---|
| `ROUND` | `ROUND(123.456, 2)` | `123.460` |
| `CEILING` | `CEILING(4.1)` | `5` |
| `FLOOR` | `FLOOR(4.9)` | `4` |
| `ABS` | `ABS(-7)` | `7` |
| `POWER` | `POWER(2, 10)` | `1024` |
| `SQRT` | `SQRT(144)` | `12` |
| `%` | `17 % 5` | `2` |

> ⚠️ **Tam sayı bölmesi:** `SELECT 7 / 2` sonucu `3`'tür, `3.5` değil! İki sayı da tam sayı olduğu için.
> Doğru sonuç için birini ondalıklı yaz: `7 / 2.0` → `3.5`

---

## 24. Pencere fonksiyonları ve CTE

### Pencere fonksiyonları (OVER)

`GROUP BY` satırları **birleştirir**. Pencere fonksiyonları ise satırları birleştirmeden, **her satırın yanına** hesap ekler.

```sql
-- Sıra numarası
SELECT ROW_NUMBER() OVER (ORDER BY fiyat DESC) AS sira, ad, fiyat FROM urunler;

-- Her kategori kendi içinde sıralanır
SELECT kategori_id, ad, fiyat,
       RANK() OVER (PARTITION BY kategori_id ORDER BY fiyat DESC) AS kategori_sirasi
FROM urunler;

-- Her satırın yanında genel toplam
SELECT ad, fiyat, SUM(fiyat) OVER () AS genel_toplam FROM urunler;
```

| Fonksiyon | Eşit değerlerde |
|---|---|
| `ROW_NUMBER()` | Her satıra farklı numara verir: 1, 2, 3, 4 |
| `RANK()` | Eşitlere aynı numarayı verir, sonrakini atlar: 1, 2, 2, 4 |
| `DENSE_RANK()` | Eşitlere aynı numarayı verir, atlamaz: 1, 2, 2, 3 |

`PARTITION BY`: Hesabı gruplara ayırır. `GROUP BY` gibidir ama satırları birleştirmez.

### CTE (WITH)

Uzun bir sorguya **isim verip** sonra tablo gibi kullanmayı sağlar. Okumayı kolaylaştırır.

```sql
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
```

CTE sadece **hemen arkasından gelen tek sorguda** kullanılabilir. Kalıcı değildir.

---

## 25. VIEW

**View**, kaydedilmiş bir `SELECT` sorgusudur. Tablo gibi kullanılır ama kendi verisi yoktur.
Her çağrıldığında içindeki sorgu yeniden çalışır.

```sql
GO
CREATE OR ALTER VIEW v_UrunKategori AS
SELECT u.id, u.ad AS urun, COALESCE(k.ad, N'-') AS kategori, u.fiyat, u.stok
FROM urunler u
LEFT JOIN kategoriler k ON u.kategori_id = k.id;
GO

SELECT * FROM v_UrunKategori WHERE fiyat > 100;
```

- `CREATE OR ALTER`: Yoksa oluşturur, varsa günceller.
- Object Explorer'da **MagazaDB > Views** altında görünür.
- Silmek: `DROP VIEW v_UrunKategori;`

Neden kullanılır?
- Uzun ve sık kullanılan sorguyu tekrar tekrar yazmamak için.
- Kullanıcıya tablonun sadece bazı sütunlarını göstermek için (örneğin maaş sütununu gizlemek).

---

## 26. INDEX

**Index**, aramayı hızlandırır. Kitabın sonundaki **dizin** gibidir: Tüm kitabı okumadan aradığın kelimenin sayfasını bulursun.

```sql
CREATE INDEX ix_personel_soyad ON personel (soyad);       -- normal index
CREATE UNIQUE INDEX ux_kargo_firma ON kargo (firma_adi);  -- tekrar eden değer engellenir
DROP INDEX ix_personel_soyad ON personel;                 -- silme
```

- `PRIMARY KEY` olan sütunda otomatik olarak index vardır.
- `WHERE`, `JOIN` ve `ORDER BY`'da sık kullanılan sütunlara index konur.
- Çok fazla index, `INSERT` ve `UPDATE`'i **yavaşlatır**. Her tabloya her sütun için index koyma.
- Küçük tablolarda (birkaç bin satır) farkı hissetmezsin.

---

## 27. Değişkenler, IF, WHILE

T-SQL'de küçük programlar yazabilirsin.

### Değişken

```sql
DECLARE @enPahali DECIMAL(8,2);                 -- tanımla (adı @ ile başlar)
SELECT @enPahali = MAX(fiyat) FROM urunler;     -- sorgudan değer ata
SET @enPahali = @enPahali + 1;                  -- SET ile değer ata
PRINT @enPahali;                                -- Messages sekmesine yazar

DECLARE @sayi INT = 10;                         -- tanımlarken değer verme
```

> Değişken, **sadece tanımlandığı parçada (batch)** yaşar. `GO`'dan sonra kaybolur.

### IF - ELSE

```sql
DECLARE @bitenler INT = (SELECT COUNT(*) FROM urunler WHERE stok = 0);

IF @bitenler > 0
    PRINT N'Stoğu biten ürün var!';
ELSE
    PRINT N'Tüm ürünler stokta.';
```

Birden çok satır çalıştırılacaksa `BEGIN ... END` kullanılır.

### WHILE

```sql
DECLARE @sayac INT = 1;
WHILE @sayac <= 5
BEGIN
    PRINT @sayac;
    SET @sayac += 1;
END
```

---

## 28. Stored Procedure

**Stored procedure (saklı yordam)**, sunucuda kayıtlı, adıyla çağrılan SQL kodudur. C#'taki metot gibidir.

```sql
CREATE OR ALTER PROCEDURE KategoriUrunleri
    @kategoriId INT                          -- parametre
AS
BEGIN
    SELECT ad, fiyat, stok FROM urunler WHERE kategori_id = @kategoriId;
END
GO

-- Çağırma
EXEC KategoriUrunleri @kategoriId = 1;
EXEC KategoriUrunleri 3;                     -- parametre adını yazmadan
```

Varsayılan değerli parametre:

```sql
CREATE OR ALTER PROCEDURE UrunEkle
    @ad NVARCHAR(40),
    @fiyat DECIMAL(8,2),
    @kategoriId INT = NULL,                  -- verilmezse NULL
    @stok INT = 0                            -- verilmezse 0
AS
BEGIN
    INSERT INTO urunler (ad, kategori_id, fiyat, stok) VALUES (@ad, @kategoriId, @fiyat, @stok);
    SELECT SCOPE_IDENTITY() AS yeni_id;
END
GO

EXEC UrunEkle @ad = N'Kalem', @fiyat = 10, @kategoriId = 9, @stok = 500;
EXEC UrunEkle @ad = N'Silgi', @fiyat = 5;    -- kategori ve stok varsayılan
```

- Object Explorer'da **MagazaDB > Programmability > Stored Procedures** altında görünür.
- Sağ tık > **Execute Stored Procedure...** ile parametreleri bir pencereye yazarak da çalıştırabilirsin.
- Silmek: `DROP PROCEDURE UrunEkle;`

Neden kullanılır?
- Aynı işi tekrar tekrar yazmamak için.
- C# programından sadece prosedürün adını çağırmak, SQL'i programın içine gömmemek için.
- Güvenlik: Kullanıcıya tabloya değil, sadece prosedüre yetki verilebilir.

---

## 29. Fonksiyon (Function)

Fonksiyon, bir **değer döndürür** ve `SELECT` içinde kullanılabilir. Prosedür ise `SELECT` içinde kullanılamaz.

### Tek değer döndüren fonksiyon

```sql
CREATE OR ALTER FUNCTION dbo.KdvliFiyat (@fiyat DECIMAL(10,2))
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @fiyat * 1.20;
END
GO

SELECT ad, fiyat, dbo.KdvliFiyat(fiyat) AS kdvli FROM urunler;
```

> Fonksiyonu çağırırken başına şema adı (`dbo.`) yazmak **zorunludur**.

### Tablo döndüren fonksiyon

```sql
CREATE OR ALTER FUNCTION dbo.KategoriyeGoreUrunler (@kategoriId INT)
RETURNS TABLE
AS
RETURN (SELECT id, ad, fiyat FROM urunler WHERE kategori_id = @kategoriId);
GO

SELECT * FROM dbo.KategoriyeGoreUrunler(5);
```

| | Stored Procedure | Function |
|---|---|---|
| Çağırma | `EXEC ad` | `SELECT dbo.ad(...)` |
| `SELECT` içinde kullanılır mı? | Hayır | Evet |
| Veri değiştirebilir mi? (`INSERT`, `UPDATE`) | Evet | Hayır |
| Değer döndürür mü? | İsteğe bağlı | Her zaman |

---

## 30. Transaction ve hata yakalama

<p align="center">
  <img src="../00-Temel-Kavramlar/gorseller/transaction.svg" alt="Transaction" width="900">
</p>

MSSQL'de her komut normalde **kendiliğinden kalıcı** olur (auto commit).
Birkaç komutu birlikte yönetmek için `BEGIN TRANSACTION` kullanılır.

```sql
BEGIN TRANSACTION;
    UPDATE urunler SET fiyat = 0;     -- tüm fiyatlar 0 oldu
    SELECT ad, fiyat FROM urunler;    -- 0 görünür
ROLLBACK;                             -- geri alındı
SELECT ad, fiyat FROM urunler;        -- eski fiyatlar geri geldi
```

`ROLLBACK` yerine `COMMIT` yazsaydık değişiklik kalıcı olurdu.

### TRY - CATCH

Hata olursa otomatik geri almak için:

```sql
BEGIN TRY
    BEGIN TRANSACTION;
        INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES (1, 8, 1000, GETDATE());
        UPDATE urunler SET stok = stok - 1000 WHERE id = 8;   -- stok eksiye düşer → CHECK hatası
    COMMIT;
    PRINT N'Satış tamamlandı.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;      -- açık işlem varsa geri al
    PRINT N'Hata oluştu, işlem geri alındı: ' + ERROR_MESSAGE();
END CATCH;
```

Ne oldu?
1. Sipariş eklendi.
2. Stok güncellenirken `CHECK (stok >= 0)` kuralı bozuldu, hata oluştu.
3. Kod `CATCH` bloğuna atladı ve `ROLLBACK` yaptı.
4. Sonuç: Sipariş de **eklenmedi**. Veri tutarlı kaldı.

> ⚠️ `BEGIN TRANSACTION` yazıp `COMMIT` veya `ROLLBACK` yazmayı unutursan tablo **kilitli kalır**. Başka sorgular bekler.
> Böyle bir durumda `ROLLBACK;` çalıştır veya sorgu sekmesini kapat.

---

## 31. Trigger

**Trigger (tetikleyici)**, bir tabloya `INSERT`, `UPDATE` veya `DELETE` yapılınca **kendiliğinden** çalışan koddur.

Örnek: Sipariş eklenince ürünün stoğu otomatik düşsün.

```sql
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

SELECT ad, stok FROM urunler WHERE id = 1;    -- 100
INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES (2, 1, 5, GETDATE());
SELECT ad, stok FROM urunler WHERE id = 1;    -- 95
```

Trigger içinde iki özel tablo vardır:

| Tablo | İçinde ne var? |
|---|---|
| `inserted` | Eklenen satırlar. `UPDATE`'te satırların **yeni** hali |
| `deleted` | Silinen satırlar. `UPDATE`'te satırların **eski** hali |

- Object Explorer'da **Tables > siparisler > Triggers** altında görünür.
- Silmek: `DROP TRIGGER trg_SiparisStokDus;`

> Trigger'lar görünmez çalışır. Çok kullanılırsa programın ne yaptığını anlamak zorlaşır. Gerçekten gerekli yerlerde kullan.

---

## 32. Kullanıcı ve yetki

MSSQL'de iki ayrı kavram vardır:

| Kavram | Nerede? | Anlamı |
|---|---|---|
| **LOGIN** | Sunucu seviyesi | Sunucuya **girme** izni. Object Explorer > Security > Logins |
| **USER** | Veritabanı seviyesi | Bir veritabanını **kullanma** izni. MagazaDB > Security > Users |

Bir kişinin veritabanını kullanması için ikisi de gerekir.

### SQL Server Authentication'ı açma

Kullanıcı adı ve şifre ile giriş için sunucuda **karma mod** açık olmalıdır:

1. Object Explorer'da en üstteki sunucu adına sağ tıkla > **Properties**.
2. **Security** sayfası > **SQL Server and Windows Authentication mode** seç > OK.
3. Sunucu adına sağ tıkla > **Restart**.

`sa` kullanıcısını açmak için: **Security > Logins > sa** > sağ tık > Properties.
**General**'da şifre belirle, **Status**'ta **Login: Enabled** seç.

### SQL ile

```sql
CREATE LOGIN ogrenci WITH PASSWORD = 'Guclu.Sifre123';   -- 1) sunucuya giriş

USE MagazaDB;
CREATE USER ogrenci FOR LOGIN ogrenci;                   -- 2) veritabanı kullanıcısı

GRANT SELECT ON dbo.urunler TO ogrenci;                  -- 3) okuma yetkisi
GRANT INSERT, UPDATE ON dbo.urunler TO ogrenci;          -- ekleme ve güncelleme yetkisi
REVOKE INSERT, UPDATE ON dbo.urunler FROM ogrenci;       -- yetkiyi geri al

ALTER ROLE db_datareader ADD MEMBER ogrenci;             -- tüm tabloları okuyabilsin
```

Hazır roller:

| Rol | Yetki |
|---|---|
| `db_datareader` | Tüm tabloları okuyabilir |
| `db_datawriter` | Tüm tablolara yazabilir |
| `db_owner` | Veritabanında her şeyi yapabilir |

---

## 33. Yedekleme ve geri yükleme

### Yedek alma (.bak)

**Arayüzle:** Veritabanına sağ tık > **Tasks > Back Up...** > Destination kısmında dosya yolunu kontrol et > OK.

**SQL ile:**

```sql
BACKUP DATABASE MagazaDB TO DISK = 'MagazaDB.bak' WITH INIT;
```

Sadece dosya adı yazarsan yedek SQL Server'ın **Backup** klasörüne kaydedilir. Örnek yol:
`C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup\`

### Geri yükleme

**Arayüzle:** **Databases**'e sağ tık > **Restore Database...** > **Device** seç > `...` ile `.bak` dosyasını bul > OK.

**SQL ile:**

```sql
USE master;
RESTORE DATABASE MagazaDB FROM DISK = 'MagazaDB.bak' WITH REPLACE;
```

### Script olarak dışa aktarma (.sql)

Veritabanını başka bir bilgisayara taşımanın kolay yolu:

1. Veritabanına sağ tık > **Tasks > Generate Scripts...**
2. Tabloları seç > Next.
3. **Advanced** düğmesine bas > **Types of data to script**: `Schema and data` seç.
4. Dosya yolunu seç > Next > Finish.

Ortaya çıkan `.sql` dosyası, tabloları ve verileri yeniden oluşturan kodları içerir.

---

## 34. Komut satırı: sqlcmd

SSMS olmadan, komut satırından sorgu çalıştırmak için `sqlcmd` kullanılır.

<p align="center">
  <img src="gorseller/sqlcmd.svg" alt="sqlcmd" width="900">
</p>

```
sqlcmd -S localhost -E -C                   (Windows hesabıyla bağlan)
sqlcmd -S localhost -U sa -P Sifre123 -C    (kullanıcı adı ve şifreyle bağlan)
sqlcmd -S localhost -E -C -i dosya.sql      (bir .sql dosyasını çalıştır)
```

| Parametre | Anlamı |
|---|---|
| `-S` | Sunucu adı |
| `-E` | Windows Authentication |
| `-U`, `-P` | Kullanıcı adı, şifre |
| `-C` | Sunucu sertifikasına güven |
| `-d` | Bağlanılacak veritabanı |
| `-i` | Çalıştırılacak dosya |

Komutları yazdıktan sonra çalışması için `GO` yazıp Enter'a basılır. Çıkmak için `exit`.

---

## 35. Sık karşılaşılan hatalar

| Hata mesajı | Sebebi | Çözümü |
|---|---|---|
| `A network-related or instance-specific error...` | Sunucu çalışmıyor veya ad yanlış | `services.msc`'den servisi başlat. Server name'i kontrol et (`localhost\SQLEXPRESS`?) |
| `The certificate chain was issued by an authority that is not trusted` | Sertifika güvenilmiyor | Bağlanırken **Trust server certificate** işaretle |
| `Login failed for user 'sa'` | Şifre yanlış veya karma mod kapalı | [32. bölüm](#32-kullanıcı-ve-yetki) |
| `Invalid object name 'urunler'` | Yanlış veritabanı seçili | Üstteki açılır kutudan `MagazaDB` seç veya `USE MagazaDB;` |
| `Invalid column name 'xyz'` | Sütun adı yanlış yazılmış | `sp_help 'tablo'` ile sütun adlarına bak |
| Kırmızı dalgalı çizgi ama sorgu çalışıyor | SSMS yeni tabloyu henüz tanımıyor | `Ctrl + Shift + R` |
| Türkçe karakterler `?` görünüyor | `N` harfi veya `NVARCHAR` eksik | `N'Şükrü'` ve `NVARCHAR` kullan |
| `Conversion failed when converting the varchar value 'abc' to data type int` | Metni sayıya çevirmeye çalıştın | Veriyi kontrol et, `TRY_CAST` kullan |
| `Divide by zero error encountered` | Sıfıra bölme | `NULLIF(sayi, 0)` |
| `The DELETE statement conflicted with the REFERENCE constraint` | Silinmek istenen kayda bağlı başka kayıtlar var | Önce bağlı kayıtları sil veya `ON DELETE CASCADE` kullan |
| `The INSERT statement conflicted with the CHECK constraint` | Değer `CHECK` kuralına uymuyor | Değeri kurala uygun yaz |
| `Violation of PRIMARY KEY / UNIQUE KEY constraint` | Aynı değer zaten var | Farklı değer yaz |
| `Cannot insert explicit value for identity column` | `IDENTITY` sütuna elle değer yazdın | `id` sütununu `INSERT`'ten çıkar |
| `Column '...' is invalid in the select list because it is not contained in ... GROUP BY` | `GROUP BY` kuralı | `SELECT`'teki sütunu `GROUP BY`'a ekle veya toplama fonksiyonuna al |
| `'CREATE VIEW' must be the first statement in a query batch` | `GO` eksik | Önüne ve arkasına `GO` yaz |
| `Cannot drop database because it is currently in use` | Veritabanı açık | `USE master;` yap, açık sorgu sekmelerini kapat |
| `Saving changes is not permitted` | Tasarım ekranı koruması | [7.1 bölüm](#71-arayüzle) |

---

## 36. Alıştırmalar

Önce kendin dene, sonra cevaba bak. Tüm sorular `MagazaDB` üzerindedir.

**1.** Fiyatı 50 ile 200 arasında olan ürünlerin adını ve fiyatını, fiyata göre azalan sırada listele.

<details><summary>Cevap</summary>

```sql
SELECT ad, fiyat FROM urunler WHERE fiyat BETWEEN 50 AND 200 ORDER BY fiyat DESC;
```
</details>

**2.** Adı "e" harfi ile biten personeli listele.

<details><summary>Cevap</summary>

```sql
SELECT * FROM personel WHERE ad LIKE '%e';
```
</details>

**3.** Stoğu 0 olan ürünleri bul.

<details><summary>Cevap</summary>

```sql
SELECT ad FROM urunler WHERE stok = 0;
```
</details>

**4.** Her kategorideki ürün sayısını, kategori **adı** ile birlikte listele. Ürünü olmayan kategoriler de 0 olarak görünsün.

<details><summary>Cevap</summary>

```sql
SELECT k.ad, COUNT(u.id) AS urun_sayisi
FROM kategoriler k
LEFT JOIN urunler u ON u.kategori_id = k.id
GROUP BY k.ad;
```
`COUNT(*)` yerine `COUNT(u.id)` yazdık. Çünkü `COUNT(*)` boş satırı da 1 sayar.
</details>

**5.** En çok satılan (toplam adedi en yüksek) 3 ürünü listele.

<details><summary>Cevap</summary>

```sql
SELECT TOP 3 u.ad, SUM(s.adet) AS toplam_adet
FROM siparisler s
JOIN urunler u ON u.id = s.urun_id
GROUP BY u.ad
ORDER BY toplam_adet DESC;
```
</details>

**6.** Personel tablosuna kendini ekle. Sonra maaşını %10 artır. Sonra kendini sil.

<details><summary>Cevap</summary>

```sql
INSERT INTO personel (ad, soyad, unvan, dogum_tarihi, maas)
VALUES (N'Adın', N'Soyadın', N'Bay', '2000-01-01', 30000);

UPDATE personel SET maas = maas * 1.10 WHERE ad = N'Adın' AND soyad = N'Soyadın';

DELETE FROM personel WHERE ad = N'Adın' AND soyad = N'Soyadın';
```
</details>

**7.** Ortalama maaşın altında maaş alan personeli listele.

<details><summary>Cevap</summary>

```sql
SELECT ad, soyad, maas FROM personel
WHERE maas < (SELECT AVG(maas) FROM personel);
```
</details>

**8.** Her ay kaç sipariş alındığını ve toplam ciroyu listele.

<details><summary>Cevap</summary>

```sql
SELECT MONTH(s.tarih) AS ay, COUNT(*) AS siparis, SUM(s.adet * u.fiyat) AS ciro
FROM siparisler s
JOIN urunler u ON u.id = s.urun_id
GROUP BY MONTH(s.tarih)
ORDER BY ay;
```
</details>

**9.** Personel adı alan ve o personelin toplam satış adedini döndüren `PersonelSatis` adında bir stored procedure yaz.

<details><summary>Cevap</summary>

```sql
CREATE OR ALTER PROCEDURE PersonelSatis
    @ad NVARCHAR(30)
AS
BEGIN
    SELECT p.ad, p.soyad, SUM(s.adet) AS toplam_adet
    FROM personel p
    JOIN siparisler s ON s.personel_id = p.id
    WHERE p.ad = @ad
    GROUP BY p.ad, p.soyad;
END
GO

EXEC PersonelSatis N'Ahmet';
```
</details>

**10.** `musteriler` adında bir tablo oluştur: `id` (otomatik artan), `ad` (boş olamaz), `email` (tekrar edemez), `kayit_tarihi` (varsayılan bugün).

<details><summary>Cevap</summary>

```sql
CREATE TABLE musteriler (
    id            INT IDENTITY(1,1) PRIMARY KEY,
    ad            NVARCHAR(50) NOT NULL,
    email         NVARCHAR(100) UNIQUE,
    kayit_tarihi  DATE DEFAULT GETDATE()
);
```
</details>

---

## 37. Hızlı başvuru tablosu

| İş | Kod |
|---|---|
| Veritabanı oluştur / seç | `CREATE DATABASE ad;` / `USE ad;` |
| Tablo oluştur | `CREATE TABLE t (id INT IDENTITY(1,1) PRIMARY KEY, ad NVARCHAR(50));` |
| Tablo sil | `DROP TABLE IF EXISTS t;` |
| Sütun ekle / sil | `ALTER TABLE t ADD s INT;` / `ALTER TABLE t DROP COLUMN s;` |
| Tip değiştir | `ALTER TABLE t ALTER COLUMN s NVARCHAR(100);` |
| Ad değiştir | `EXEC sp_rename 't.eski', 'yeni', 'COLUMN';` |
| Ekle | `INSERT INTO t (a, b) VALUES (1, N'x');` |
| Oku | `SELECT a, b FROM t WHERE ... ORDER BY ...;` |
| Güncelle | `UPDATE t SET a = 1 WHERE id = 5;` |
| Sil | `DELETE FROM t WHERE id = 5;` |
| Boşalt | `TRUNCATE TABLE t;` |
| İlk n satır | `SELECT TOP 10 * FROM t;` |
| Sayfalama | `ORDER BY id OFFSET 20 ROWS FETCH NEXT 10 ROWS ONLY` |
| Birleştir | `SELECT ... FROM a JOIN b ON a.id = b.a_id;` |
| Grupla | `SELECT s, COUNT(*) FROM t GROUP BY s HAVING COUNT(*) > 1;` |
| NULL yerine | `ISNULL(s, 0)` / `COALESCE(s, 0)` |
| Şimdi | `GETDATE()` |
| Tarih farkı | `DATEDIFF(DAY, t1, t2)` |
| Metin birleştir | `ad + ' ' + soyad` / `CONCAT(ad, ' ', soyad)` |
| Tür çevir | `CAST(s AS INT)` / `CONVERT(VARCHAR, tarih, 104)` |
| Son eklenen id | `SCOPE_IDENTITY()` |
| Tablo yapısı | `EXEC sp_help 't';` |
| Tablolar | `SELECT name FROM sys.tables;` |

---

**Sonraki konu:** [02 - PostgreSQL](../02-PostgreSQL/README.md)
