# 02 - PostgreSQL Konu Anlatımı

> Başlamadan önce [00 - Temel Kavramlar](../00-Temel-Kavramlar/README.md) bölümünü oku.
> Tablo, satır, sütun, Primary Key gibi kavramlar orada anlatılıyor.

Bu dosyadaki tüm örnekler [`postgresql_ozet.sql`](postgresql_ozet.sql) dosyasında **çalıştırılabilir** halde var.
Okurken bir yandan o dosyayı pgAdmin'de açıp örnekleri çalıştır.

## İçindekiler

**Başlangıç**
1. [PostgreSQL nedir?](#1-postgresql-nedir)
2. [Kurulum](#2-kurulum)
3. [pgAdmin ile sunucuya bağlanma](#3-pgadmin-ile-sunucuya-bağlanma)
4. [pgAdmin arayüzü](#4-pgadmin-arayüzü)
5. [Veritabanı oluşturma](#5-veritabanı-oluşturma)
6. [Şema (schema) kavramı](#6-şema-schema-kavramı)
7. [Veri tipleri](#7-veri-tipleri)
8. [Tablo oluşturma](#8-tablo-oluşturma)
9. [Örnek veritabanını kurma](#9-örnek-veritabanını-kurma)

**Veri okuma**

10. [SELECT: veri seçme](#10-select-veri-seçme)
11. [WHERE: filtreleme](#11-where-filtreleme)
12. [ORDER BY, LIMIT, OFFSET: sıralama ve sınırlama](#12-order-by-limit-offset-sıralama-ve-sınırlama)
13. [Toplama fonksiyonları ve GROUP BY](#13-toplama-fonksiyonları-ve-group-by)
14. [JOIN: tablo birleştirme](#14-join-tablo-birleştirme)
15. [Alt sorgu (subquery)](#15-alt-sorgu-subquery)
16. [UNION, INTERSECT, EXCEPT](#16-union-intersect-except)

**Veri değiştirme ve tablo yönetimi**

17. [INSERT, UPDATE, DELETE, TRUNCATE](#17-insert-update-delete-truncate)
18. [ALTER TABLE: tabloyu değiştirme](#18-alter-table-tabloyu-değiştirme)
19. [Kısıtlar (constraint)](#19-kısıtlar-constraint)

**Fonksiyonlar**

20. [CASE](#20-case)
21. [NULL işlemleri](#21-null-işlemleri)
22. [Tür dönüşümü](#22-tür-dönüşümü)
23. [Tarih fonksiyonları](#23-tarih-fonksiyonları)
24. [Metin ve matematik fonksiyonları](#24-metin-ve-matematik-fonksiyonları)
25. [Pencere fonksiyonları ve CTE](#25-pencere-fonksiyonları-ve-cte)

**Veritabanı nesneleri ve programlama**

26. [VIEW](#26-view)
27. [INDEX](#27-index)
28. [DO bloğu: değişken, IF, döngü](#28-do-bloğu-değişken-if-döngü)
29. [Fonksiyon (Function)](#29-fonksiyon-function)
30. [Procedure](#30-procedure)
31. [Transaction ve hata yakalama](#31-transaction-ve-hata-yakalama)
32. [Trigger](#32-trigger)
33. [PostgreSQL'e özel kullanışlı özellikler](#33-postgresqle-özel-kullanışlı-özellikler)

**Yönetim**

34. [Kullanıcı (rol) ve yetki](#34-kullanıcı-rol-ve-yetki)
35. [Yedekleme ve geri yükleme](#35-yedekleme-ve-geri-yükleme)
36. [Komut satırı: psql](#36-komut-satırı-psql)
37. [Sık karşılaşılan hatalar](#37-sık-karşılaşılan-hatalar)
38. [Alıştırmalar](#38-alıştırmalar)
39. [Hızlı başvuru tablosu](#39-hızlı-başvuru-tablosu)

---

## 1. PostgreSQL nedir?

**PostgreSQL**, açık kaynak kodlu ve tamamen ücretsiz bir veritabanı sunucusudur.
Kısaca **Postgres** da denir. Logosu bir fildir.

- Hiçbir sürümü ücretli değildir. Ticari projelerde de ücretsiz kullanılır.
- SQL standardına en uygun veritabanlarından biridir.
- Çok güçlüdür: JSON, dizi (array), coğrafi veri gibi ileri özellikleri vardır.
- Yönetim programları: **pgAdmin 4** (görsel) ve **psql** (komut satırı).

---

## 2. Kurulum

<p align="center">
  <img src="gorseller/kurulum-adimlari.svg" alt="PostgreSQL kurulum adımları" width="900">
</p>

Kurulumda karşına çıkan önemli bilgiler:

| Bilgi | Varsayılan | Açıklama |
|---|---|---|
| Yönetici kullanıcı | `postgres` | Her şeyi yapabilen ana kullanıcı |
| Şifre | (sen belirlersin) | **Unutma!** Her bağlantıda sorulur |
| Port | `5432` | Sunucunun kapı numarası |
| Data Directory | `C:\Program Files\PostgreSQL\18\data` | Verilerin tutulduğu klasör |

### Servis kontrolü

PostgreSQL bir Windows servisi olarak çalışır. Bağlanamıyorsan:

1. `Win + R` bas, `services.msc` yaz, Enter.
2. `postgresql-x64-18` satırını bul.
3. Durumu **Çalışıyor** değilse sağ tıkla > **Başlat**.

---

## 3. pgAdmin ile sunucuya bağlanma

**Başlat menüsü > pgAdmin 4**'ü aç. Tarayıcı benzeri bir pencere açılır.

> Bazı sürümlerde ilk açılışta **Master Password** istenir. Bu, pgAdmin'in kayıtlı şifreleri korumak için kullandığı şifredir.
> `postgres` kullanıcısının şifresi değildir. İstediğin bir şifre belirleyebilirsin.

### Kurulumla gelen sunucuya bağlanma

1. Sol taraftaki **Object Explorer**'da **Servers**'ın yanındaki oka tıkla.
2. Sunucuya tıkla. Adı kurulumda **PostgreSQL 18** olarak gelir. Kendin kaydettiysen verdiğin addır (ör. `localhost`).
3. Şifre sorulur. Kurulumda belirlediğin `postgres` şifresini yaz.
4. **Save Password** işaretlersen bir daha sorulmaz. **OK**'a bas.

### Yeni sunucu ekleme

Başka bir bilgisayardaki sunucuya bağlanmak veya listede sunucu yoksa:

<p align="center">
  <img src="gorseller/pgadmin-sunucu-kaydi.svg" alt="pgAdmin sunucu kaydı" width="900">
</p>

---

## 4. pgAdmin arayüzü

<p align="center">
  <img src="gorseller/pgadmin-arayuz.svg" alt="pgAdmin arayüzü" width="900">
</p>

### 4.1 İlk sorgunu çalıştır

1. Object Explorer'da bir veritabanına tıkla (örneğin `postgres`).
2. Üst menüden **Tools > Query Tool**'a tıkla. Yeni bir sekme açılır.
3. Şunu yaz:
   ```sql
   SELECT version();
   ```
4. **▶ (Execute)** düğmesine bas veya `F5`.
5. Alttaki **Data Output** sekmesinde PostgreSQL sürümünü görürsün.

### 4.2 Bilmen gereken davranışlar

- **Query Tool bir veritabanına bağlıdır.** Sekmenin başlığında `magazadb/postgres@localhost` gibi bir yazı olur.
  Bu, "magazadb veritabanına, postgres kullanıcısıyla bağlı" demektir.
  MSSQL ve MySQL'deki gibi `USE` komutu **yoktur**. Başka veritabanında çalışmak için o veritabanını seçip yeni bir Query Tool aç.
- **Sadece seçili kısım çalışır.** Hiçbir şey seçili değilse tüm sayfa çalışır.
- Birden çok `SELECT` çalıştırırsan **sadece sonuncusunun** sonucu görünür.
- `RAISE NOTICE` mesajları **Messages** sekmesinde görünür.
- Yeni oluşturduğun tablo Object Explorer'da hemen görünmez. Tables'a sağ tıkla > **Refresh**.

### 4.3 Klavye kısayolları (Query Tool)

| Kısayol | Ne yapar? |
|---|---|
| `F5` | Sorguyu çalıştırır |
| `Ctrl + Space` | Otomatik tamamlama (tablo ve sütun adları) |
| `Ctrl + /` | Seçili satırları yorum yapar / yorumu kaldırır |
| `F7` | Sorgunun çalışma planını gösterir (EXPLAIN) |
| `Ctrl + O` | `.sql` dosyası açar |
| `Ctrl + S` | Sorguyu dosyaya kaydeder |
| `Ctrl + F` | Metin içinde arama |
| `Alt + Shift + Q` | Seçili veritabanı için Query Tool açar |

> Tüm kısayolları görmek ve değiştirmek için: **File > Preferences > Query Tool > Keyboard shortcuts**.

### 4.4 Sık kullanılan sağ tık menüleri

<p align="center">
  <img src="gorseller/pgadmin-sag-tik.svg" alt="pgAdmin sağ tık menüleri" width="900">
</p>

**View/Edit Data > All Rows** ile açılan tabloda hücreye çift tıklayıp değeri değiştirebilirsin.
Değişikliği kaydetmek için üstteki **Save Data Changes** düğmesine (veya `F6`) bas.

---

## 5. Veritabanı oluşturma

### 5.1 Arayüzle

1. Object Explorer'da **Databases**'e sağ tıkla > **Create > Database...**
2. **Database** kutusuna `magazadb` yaz.
3. **Save**'e bas.

<p align="center">
  <img src="gorseller/pgadmin-yeni-veritabani.svg" alt="pgAdmin ile veritabanı oluşturma" width="900">
</p>

### 5.2 SQL ile

```sql
CREATE DATABASE magazadb;
```

> ⚠️ `CREATE DATABASE` başka komutlarla **birlikte** çalıştırılamaz. Query Tool'da **tek başına** seçip çalıştır.
> Yoksa `CREATE DATABASE cannot run inside a transaction block` hatası alırsın.

Veritabanını silmek:

```sql
DROP DATABASE magazadb;                 -- içine bağlıyken silinemez
DROP DATABASE magazadb WITH (FORCE);    -- açık bağlantıları kapatıp siler
```

### 5.3 Hazır gelen veritabanları

| Ad | Görevi |
|---|---|
| `postgres` | Varsayılan boş veritabanı. Bağlanmak için kullanılır |
| `template1` | Yeni veritabanları bunun kopyası olarak oluşturulur |
| `template0` | `template1`'in temiz yedeği. Dokunma |

`template0` ve `template1` pgAdmin'de görünmez. psql'de `\l` ile görebilirsin.

---

## 6. Şema (schema) kavramı

PostgreSQL'de tablolar doğrudan veritabanının içinde değil, **şema** denen klasörlerin içinde durur.

```
PostgreSQL 18 (sunucu)
└── magazadb (veritabanı)
    └── Schemas
        └── public (şema)  ← varsayılan
            ├── Tables
            ├── Views
            ├── Functions
            └── Sequences
```

- Varsayılan şemanın adı **`public`**'tir. Şema adı yazmazsan tablo `public` içine oluşturulur.
- `urunler` ile `public.urunler` aynı şeydir.
- Büyük projelerde tablolar şemalara bölünür: `muhasebe.faturalar`, `insan_kaynaklari.personel` gibi.

```sql
CREATE SCHEMA muhasebe;
CREATE TABLE muhasebe.faturalar (id INT);
SELECT * FROM muhasebe.faturalar;
```

Öğrenirken `public` şeması yeterlidir.

pgAdmin'de bu yapı şöyle görünür:

<p align="center">
  <img src="gorseller/pgadmin-agac.svg" alt="pgAdmin nesne ağacı" width="900">
</p>

---

## 7. Veri tipleri

| Tip | Ne saklar? | Örnek |
|---|---|---|
| `SMALLINT` | Küçük tam sayı (±32 bin) | Yaş, not |
| `INT` / `INTEGER` | Tam sayı (±2 milyar) | `42` |
| `BIGINT` | Çok büyük tam sayı | `9000000000` |
| `NUMERIC(p,s)` | Ondalıklı sayı. `p`: toplam basamak, `s`: virgülden sonra | `NUMERIC(8,2)` → `123456.78` |
| `REAL` / `DOUBLE PRECISION` | Yaklaşık ondalıklı (bilimsel hesap). **Para için kullanma** | `3.14159` |
| `VARCHAR(n)` | En fazla `n` karakter metin | `'Ahmet'` |
| `TEXT` | Sınırsız metin | Makale |
| `BOOLEAN` | `TRUE` / `FALSE` | Aktif mi? |
| `DATE` | Tarih | `'2025-03-15'` |
| `TIME` | Saat | `'14:30:00'` |
| `TIMESTAMP` | Tarih ve saat | `'2025-03-15 14:30:00'` |
| `INTERVAL` | Süre | `'3 days'`, `'2 hours'` |
| `UUID` | Benzersiz kimlik | `a0eebc99-9c0b-...` |
| `JSONB` | JSON verisi | `'{"ad": "Ali"}'` |

> PostgreSQL Türkçe karakterleri doğrudan destekler. MSSQL'deki gibi `N'...'` yazmana gerek yoktur.

---

## 8. Tablo oluşturma

### 8.1 Arayüzle

<p align="center">
  <img src="gorseller/pgadmin-tablo-olustur.svg" alt="pgAdmin tablo oluşturma" width="900">
</p>

**Columns** sekmesinde her sütun için:

1. Sağ üstteki **+** düğmesiyle yeni satır ekle.
2. **Name** ve **Data type** yaz. Örnek: `ad`, `character varying`, Length: `40`.
3. Sütun boş bırakılamayacaksa **Not NULL?**, birincil anahtarsa **Primary key?** düğmesini aç.
4. Bitince **Save**'e bas.

### 8.2 SQL ile

```sql
CREATE TABLE kategoriler (
    id  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ad  VARCHAR(30) NOT NULL
);

CREATE TABLE urunler (
    id           INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ad           VARCHAR(40) NOT NULL,
    kategori_id  INT REFERENCES kategoriler(id),
    fiyat        NUMERIC(8,2) NOT NULL,
    stok         INT NOT NULL DEFAULT 0,
    CONSTRAINT ck_urunler_stok CHECK (stok >= 0)
);
```

| Kod | Anlamı |
|---|---|
| `GENERATED ALWAYS AS IDENTITY` | Değer otomatik verilir: 1, 2, 3... |
| `PRIMARY KEY` | Birincil anahtar. Eşsiz ve boş olamaz |
| `NOT NULL` | Boş bırakılamaz |
| `REFERENCES kategoriler(id)` | Foreign Key. Sadece `kategoriler`'de olan bir `id` yazılabilir |
| `DEFAULT 0` | Değer yazılmazsa 0 kabul edilir |
| `CHECK (stok >= 0)` | Stok eksi olamaz |

### Otomatik artan sütun: IDENTITY ve SERIAL

İki yöntem vardır. İkisi de aynı işi yapar.

```sql
id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY   -- yeni ve önerilen yöntem
id SERIAL PRIMARY KEY                             -- eski yöntem, internette çok görürsün
```

Arka planda bir **sequence** (sayı üreteci) oluşur. Object Explorer'da **Sequences** altında görünür.

### ⚠️ Tablo ve sütun adlarında büyük harf kullanma

PostgreSQL, tırnaksız yazılan adları **küçük harfe çevirir**.

```sql
CREATE TABLE Urunler (Ad VARCHAR(20));   -- aslında "urunler" ve "ad" olarak oluşur
SELECT * FROM URUNLER;                    -- çalışır (urunler olarak aranır)
```

Ama ad **çift tırnak** içinde yazılırsa büyük harf korunur ve her seferinde tırnakla yazmak gerekir:

```sql
CREATE TABLE "Urunler" ("Ad" VARCHAR(20));
SELECT * FROM Urunler;      -- HATA: relation "urunler" does not exist
SELECT * FROM "Urunler";    -- çalışır
```

pgAdmin'in arayüzünde tablo adını büyük harfle yazarsan pgAdmin onu tırnaklı oluşturur.
**Kural: Tablo ve sütun adlarını hep küçük harf ve alt çizgi ile yaz:** `siparis_detay`, `dogum_tarihi`.

### Tabloyu silme ve yapısına bakma

```sql
DROP TABLE urunler;
DROP TABLE IF EXISTS urunler;           -- tablo yoksa hata vermez
DROP TABLE kategoriler CASCADE;         -- bağlı nesnelerle (view, foreign key) birlikte siler
```

Yapısına bakmak için: pgAdmin'de tabloya tıkla > sağdaki **SQL** sekmesi. Ya da psql'de `\d urunler`.

---

## 9. Örnek veritabanını kurma

Bu dersteki örnekler **magazadb** veritabanını kullanır. Yapısı [Temel Kavramlar - 17. bölümde](../00-Temel-Kavramlar/README.md#17-örnek-veritabanı-magazadb) anlatılıyor.

1. pgAdmin'de **Databases**'e sağ tık > **Create > Database...** > ad: `magazadb` > **Save**.
2. `magazadb`'ye tıkla, **Tools > Query Tool** aç.
3. Query Tool'da **Open File** düğmesi (veya `Ctrl + O`) ile [`postgresql_ozet.sql`](postgresql_ozet.sql) dosyasını aç.
4. **BÖLÜM 0: HAZIRLIK** kısmını seç, `F5`'e bas.
5. **magazadb > Schemas > public > Tables**'a sağ tık > **Refresh**. 5 tablo görünmeli.

Kontrol et:

```sql
SELECT * FROM urunler;    -- 13 satır gelmeli
```

---

## 10. SELECT: veri seçme

`SELECT`, tablodan veri **okur**. Veriyi değiştirmez.

```sql
SELECT * FROM urunler;                           -- * : tüm sütunlar
SELECT ad, fiyat FROM urunler;                   -- sadece ad ve fiyat
SELECT ad AS urun_adi FROM urunler;              -- AS: sütuna takma ad
SELECT ad, fiyat * 1.20 AS kdvli FROM urunler;   -- hesaplanmış sütun
```

### Metin birleştirme

```sql
SELECT ad || ' ' || soyad AS ad_soyad FROM personel;       -- || ile
SELECT CONCAT(ad, ' ', soyad) AS ad_soyad FROM personel;   -- CONCAT ile
```

Fark: `||` ile parçalardan biri `NULL` ise sonuç `NULL` olur. `CONCAT` ise `NULL`'u boş kabul eder.

> PostgreSQL'de metin birleştirmek için `+` **kullanılamaz**. `+` sadece sayılar içindir.

### DISTINCT: tekrarları kaldırma

```sql
SELECT DISTINCT unvan FROM personel;  -- Bay, Bayan
```

### Tek tırnak ve çift tırnak farkı

Bu, PostgreSQL'de **en sık yapılan hatadır**:

| | Ne için kullanılır? | Örnek |
|---|---|---|
| **Tek tırnak** `'...'` | Metin ve tarih **değerleri** | `WHERE ad = 'Ahmet'` |
| **Çift tırnak** `"..."` | Tablo ve sütun **adları** | `SELECT "Ad" FROM "Urunler"` |

```sql
SELECT * FROM personel WHERE ad = "Ahmet";   -- HATA: column "Ahmet" does not exist
SELECT * FROM personel WHERE ad = 'Ahmet';   -- doğru
```

---

## 11. WHERE: filtreleme

`WHERE`, sadece **şartı sağlayan** satırları getirir.

### Karşılaştırma operatörleri

| Operatör | Anlamı | Örnek |
|---|---|---|
| `=` | Eşit | `id = 1` |
| `<>` veya `!=` | Eşit değil | `unvan <> 'Bay'` |
| `>` `<` | Büyük, küçük | `fiyat > 100` |
| `>=` `<=` | Büyük eşit, küçük eşit | `stok <= 10` |

### AND, OR, NOT

```sql
SELECT * FROM urunler WHERE fiyat > 30 AND stok > 50;
SELECT * FROM urunler WHERE kategori_id = 1 OR kategori_id = 2;
SELECT * FROM urunler WHERE (kategori_id = 1 OR kategori_id = 2) AND fiyat > 20;  -- parantez önemli
```

### BETWEEN ve IN

```sql
SELECT * FROM personel WHERE id BETWEEN 2 AND 5;          -- 2, 3, 4, 5
SELECT * FROM urunler  WHERE kategori_id IN (1, 2, 3);    -- 1 veya 2 veya 3
```

### LIKE ve ILIKE

| Joker | Anlamı | Örnek | Bulduğu |
|---|---|---|---|
| `%` | Herhangi sayıda karakter | `'A%'` | A ile başlayanlar |
| `_` | Tam olarak bir karakter | `'_e%'` | 2. harfi e olanlar |

```sql
SELECT * FROM personel WHERE ad LIKE 'A%';     -- Ahmet, Ayşe
SELECT * FROM personel WHERE ad LIKE '%e%';    -- içinde e geçenler
SELECT * FROM personel WHERE ad NOT LIKE '%e%';
```

> ⚠️ **PostgreSQL'de `LIKE` büyük/küçük harfe duyarlıdır!**
> `WHERE ad LIKE 'a%'` hiçbir sonuç getirmez, çünkü isimler büyük A ile başlıyor.
> Duyarsız arama için **`ILIKE`** kullan: `WHERE ad ILIKE 'a%'` → Ahmet, Ayşe

### IS NULL

```sql
SELECT * FROM urunler WHERE kategori_id IS NULL;       -- Defter
SELECT * FROM urunler WHERE kategori_id IS NOT NULL;
```

---

## 12. ORDER BY, LIMIT, OFFSET: sıralama ve sınırlama

### ORDER BY

```sql
SELECT * FROM urunler ORDER BY fiyat;                     -- küçükten büyüğe
SELECT * FROM urunler ORDER BY fiyat DESC;                -- büyükten küçüğe
SELECT * FROM urunler ORDER BY kategori_id, fiyat DESC;   -- önce kategori, sonra fiyat
SELECT * FROM urunler ORDER BY kategori_id NULLS FIRST;   -- NULL olanlar başta
```

### LIMIT ve OFFSET

```sql
SELECT ad, fiyat FROM urunler ORDER BY fiyat DESC LIMIT 3;     -- en pahalı 3 ürün
SELECT id, ad FROM kategoriler ORDER BY id LIMIT 3 OFFSET 5;    -- 5 satır atla, 3 satır getir
```

Sayfalama: Sayfa başına 10 kayıt için `LIMIT 10 OFFSET (sayfa_no - 1) * 10`

Satırların yüzdesi (MSSQL'deki `TOP 50 PERCENT` gibi):

```sql
SELECT ad FROM kategoriler
LIMIT (SELECT CEIL(COUNT(*) * 0.5)::INT FROM kategoriler);
```

### WITH TIES: eşitleri de getir

```sql
SELECT ad, fiyat FROM urunler ORDER BY fiyat FETCH FIRST 2 ROWS WITH TIES;
```

| ad | fiyat |
|---|---|
| Ayran | 15.00 |
| Bisküvi | 20.00 |
| Kekik | 20.00 |

2 satır istedik ama 3 geldi. Çünkü 2. satırdaki 20.00 ile Kekik'in fiyatı aynı.

---

## 13. Toplama fonksiyonları ve GROUP BY

<p align="center">
  <img src="../00-Temel-Kavramlar/gorseller/group-by.svg" alt="GROUP BY" width="900">
</p>

```sql
SELECT COUNT(*)           FROM urunler;   -- satır sayısı: 13
SELECT COUNT(kategori_id) FROM urunler;   -- NULL olmayanları sayar: 12
SELECT SUM(stok)          FROM urunler;
SELECT AVG(fiyat)         FROM urunler;   -- 107.3076923076923077
SELECT ROUND(AVG(fiyat), 2) FROM urunler; -- 107.31
SELECT MIN(fiyat), MAX(fiyat) FROM urunler;
```

### GROUP BY ve HAVING

```sql
SELECT unvan, COUNT(*) AS kisi_sayisi FROM personel GROUP BY unvan;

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

### FILTER: koşullu sayma

PostgreSQL'e özel, çok okunaklı bir yazım:

```sql
SELECT COUNT(*) FILTER (WHERE unvan = 'Bay')   AS bay,
       COUNT(*) FILTER (WHERE unvan = 'Bayan') AS bayan
FROM personel;
```

### STRING_AGG: metinleri yan yana birleştirme

```sql
SELECT kategori_id, STRING_AGG(ad, ', ' ORDER BY ad) AS urunler
FROM urunler
GROUP BY kategori_id;
-- 1 | Ayran, Çay
-- 2 | Bisküvi, Cips ...
```

---

## 14. JOIN: tablo birleştirme

<p align="center">
  <img src="../00-Temel-Kavramlar/gorseller/join-turleri.svg" alt="JOIN türleri" width="900">
</p>

```sql
-- INNER JOIN: sadece eşleşenler (Defter ve Kırtasiye gelmez)
SELECT u.ad AS urun, k.ad AS kategori
FROM urunler u
INNER JOIN kategoriler k ON u.kategori_id = k.id;

-- LEFT JOIN: tüm ürünler (Defter'in kategorisi NULL)
SELECT u.ad, k.ad FROM urunler u LEFT JOIN kategoriler k ON u.kategori_id = k.id;

-- RIGHT JOIN: tüm kategoriler (Kırtasiye'nin ürünü NULL)
SELECT u.ad, k.ad FROM urunler u RIGHT JOIN kategoriler k ON u.kategori_id = k.id;

-- FULL OUTER JOIN: iki tarafın tamamı
SELECT u.ad, k.ad FROM urunler u FULL OUTER JOIN kategoriler k ON u.kategori_id = k.id;
```

### Üç tablo birleştirme

```sql
SELECT p.ad || ' ' || p.soyad AS personel, u.ad AS urun, s.adet, s.tarih
FROM siparisler s
JOIN personel p ON s.personel_id = p.id
JOIN urunler  u ON s.urun_id     = u.id
ORDER BY s.tarih;
```

### Eşleşmeyenleri bulma

```sql
-- Hiç satış yapmamış personel: Kerem Arslan, Ebru Koç
SELECT p.ad, p.soyad
FROM personel p
LEFT JOIN siparisler s ON s.personel_id = p.id
WHERE s.id IS NULL;
```

> **USING kısayolu:** İki tablodaki sütun adı aynıysa `ON a.x = b.x` yerine `USING (x)` yazılabilir.

---

## 15. Alt sorgu (subquery)

```sql
-- Fiyatı ortalamanın üzerinde olan ürünler
SELECT ad, fiyat FROM urunler
WHERE fiyat > (SELECT AVG(fiyat) FROM urunler);

-- Hiç satılmamış ürünler
SELECT ad FROM urunler
WHERE id NOT IN (SELECT urun_id FROM siparisler);

-- En az bir ürünü olan kategoriler
SELECT k.ad FROM kategoriler k
WHERE EXISTS (SELECT 1 FROM urunler u WHERE u.kategori_id = k.id);
```

---

## 16. UNION, INTERSECT, EXCEPT

| Komut | Sonuç |
|---|---|
| `UNION` | İki sonucu alt alta ekler, **tekrar edenleri teke indirir** |
| `UNION ALL` | İki sonucu alt alta ekler, tekrarları **bırakır** |
| `INTERSECT` | Sadece **iki sorguda da** olanlar |
| `EXCEPT` | İlk sorguda olup **ikincide olmayanlar** |

```sql
SELECT ad FROM personel UNION SELECT firma_adi FROM kargo;

SELECT id FROM kategoriler EXCEPT SELECT kategori_id FROM urunler;   -- 9 (Kırtasiye)
```

Kural: İki sorguda **sütun sayısı aynı** ve **tipleri uyumlu** olmalı.

---

## 17. INSERT, UPDATE, DELETE, TRUNCATE

### INSERT

```sql
INSERT INTO kargo (firma_adi, telefon) VALUES ('Yeni Kargo', '0312 333 33 33');

-- Birden çok satır
INSERT INTO kategoriler (ad) VALUES ('Oyuncak'), ('Kitap');

-- Başka sorgunun sonucunu ekleme
INSERT INTO tablo (a, b) SELECT ad, soyad FROM personel WHERE unvan = 'Bayan';
```

### RETURNING: eklenen satırı geri al

PostgreSQL'in çok kullanışlı bir özelliği. Eklenen, güncellenen veya silinen satırı hemen geri döndürür:

```sql
INSERT INTO tablo (a) VALUES ('yeni') RETURNING id, a;     -- yeni id'yi öğren
UPDATE kargo SET telefon = '0216 222 22 23' WHERE id = 2 RETURNING *;
DELETE FROM tablo WHERE a = 'yeni' RETURNING *;            -- neyin silindiğini gör
```

### UPDATE

```sql
UPDATE kargo   SET telefon = '111111' WHERE telefon = '000000';
UPDATE urunler SET fiyat = fiyat + 5 WHERE id = 1;
UPDATE urunler SET fiyat = fiyat + 5, stok = stok - 1 WHERE id = 2;
UPDATE urunler SET fiyat = fiyat * 1.10 WHERE kategori_id = 3;   -- %10 zam
```

> PostgreSQL'de `fiyat += 5` gibi kısa yazım **yoktur**. `fiyat = fiyat + 5` yazılır.

> ⚠️ **`WHERE` yazmayı unutursan tablodaki TÜM satırlar değişir!**
> Önce aynı `WHERE` ile `SELECT` çalıştır, hangi satırların değişeceğini gör.

### DELETE ve TRUNCATE

```sql
DELETE FROM tablo WHERE a = 'yeni';           -- şarta uyanları siler
DELETE FROM tablo;                            -- tüm satırları siler
TRUNCATE TABLE tablo;                         -- tüm satırları hızlıca siler
TRUNCATE TABLE tablo RESTART IDENTITY;        -- ve id'yi 1'den başlatır
TRUNCATE TABLE kategoriler CASCADE;           -- bağlı tablolardaki satırları da siler
```

### DELETE, TRUNCATE, DROP farkı

| | `DELETE` | `TRUNCATE` | `DROP` |
|---|---|---|---|
| Ne siler? | Satırları | Tüm satırları | Tabloyu tamamen |
| `WHERE` kullanılır mı? | Evet | Hayır | Hayır |
| id sıfırlanır mı? | Hayır | `RESTART IDENTITY` ile evet | Tablo yok olur |
| Hız | Yavaş | Çok hızlı | Çok hızlı |

---

## 18. ALTER TABLE: tabloyu değiştirme

```sql
ALTER TABLE altertablo ADD COLUMN d VARCHAR(10);          -- sütun ekle
ALTER TABLE altertablo ALTER COLUMN a TYPE VARCHAR(10);   -- veri tipini değiştir
ALTER TABLE altertablo RENAME COLUMN d TO e;              -- sütun adını değiştir
ALTER TABLE altertablo ALTER COLUMN e SET DEFAULT 'yok';  -- varsayılan değer ver
ALTER TABLE altertablo ALTER COLUMN e SET NOT NULL;       -- boş olamaz yap
ALTER TABLE altertablo DROP COLUMN e;                     -- sütunu sil
ALTER TABLE altertablo RENAME TO yeni_ad;                 -- tablo adını değiştir
```

Metin sütununu sayıya çevirirken PostgreSQL nasıl çevireceğini sorar. `USING` ile belirtilir:

```sql
ALTER TABLE t ALTER COLUMN puan TYPE INT USING puan::INT;
```

---

## 19. Kısıtlar (constraint)

| Kısıt | Ne yapar? | Örnek |
|---|---|---|
| `PRIMARY KEY` | Eşsiz ve boş olamaz | `id INT PRIMARY KEY` |
| `FOREIGN KEY` | Başka tablodaki değere bağlar | `REFERENCES kategoriler(id)` |
| `UNIQUE` | Aynı değer iki kez yazılamaz | `email VARCHAR(50) UNIQUE` |
| `CHECK` | Şarta uymayan değer yazılamaz | `CHECK (puan BETWEEN 0 AND 100)` |
| `DEFAULT` | Değer verilmezse bu kullanılır | `DEFAULT CURRENT_DATE` |
| `NOT NULL` | Boş bırakılamaz | `ad VARCHAR(30) NOT NULL` |

```sql
CREATE TABLE checktablo (
    a INT CONSTRAINT chk_sutuna CHECK (a > 20)     -- kısıtın adı: chk_sutuna
);
INSERT INTO checktablo (a) VALUES (21);   -- çalışır
INSERT INTO checktablo (a) VALUES (15);   -- HATA: violates check constraint "chk_sutuna"

ALTER TABLE checktablo ADD CONSTRAINT uq_sutuna UNIQUE (a);   -- sonradan ekle
ALTER TABLE checktablo DROP CONSTRAINT uq_sutuna;             -- kaldır
```

### Foreign Key seçenekleri

```sql
CREATE TABLE notlar (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ogrenci_id  INT NOT NULL,
    puan        SMALLINT CHECK (puan BETWEEN 0 AND 100),
    CONSTRAINT fk_notlar_ogrenci FOREIGN KEY (ogrenci_id)
        REFERENCES ogrenciler(id) ON DELETE CASCADE
);
```

| Seçenek | Ana kayıt silinince bağlı kayıtlara ne olur? |
|---|---|
| (hiçbir şey yazmamak) | Silme **hata verir** |
| `ON DELETE CASCADE` | Bağlı kayıtlar da **otomatik silinir** |
| `ON DELETE SET NULL` | Bağlı kayıtlardaki değer `NULL` yapılır |

### ON CONFLICT: varsa güncelle, yoksa ekle (upsert)

`UNIQUE` kuralı olan bir sütuna aynı değeri eklemeye çalışınca hata almak yerine ne yapılacağını söyleyebilirsin:

```sql
-- No'su 102 olan öğrenci varsa sınıfını güncelle, yoksa ekle
INSERT INTO ogrenciler (no, ad, sinif) VALUES (102, 'Can', 12)
ON CONFLICT (no) DO UPDATE SET sinif = EXCLUDED.sinif;

-- Varsa hiçbir şey yapma
INSERT INTO ogrenciler (no, ad, sinif) VALUES (101, 'Ali', 10)
ON CONFLICT DO NOTHING;
```

`EXCLUDED`: Eklenmeye çalışılan (ama çakışan) satırın değerleri.

---

## 20. CASE

`CASE`, SQL'in **if - else** yapısıdır.

```sql
SELECT ad, fiyat,
    CASE
        WHEN fiyat < 50  THEN 'Ucuz'
        WHEN fiyat < 200 THEN 'Orta'
        ELSE 'Pahalı'
    END AS fiyat_grubu
FROM urunler;
```

Şartlar **yukarıdan aşağı** kontrol edilir. İlk doğru olan şartın sonucu alınır.
PostgreSQL'de MSSQL'deki `IIF` **yoktur**. Tek şart için de `CASE` yazılır:

```sql
SELECT ad, CASE WHEN stok = 0 THEN 'Tükendi' ELSE 'Var' END AS durum FROM urunler;
```

---

## 21. NULL işlemleri

| Fonksiyon | Ne yapar? | Örnek | Sonuç |
|---|---|---|---|
| `COALESCE(a, b, c...)` | İlk NULL olmayanı döndürür | `COALESCE(NULL, 0)` | `0` |
| `NULLIF(a, b)` | `a = b` ise NULL döndürür | `NULLIF(0, 0)` | `NULL` |

```sql
SELECT u.ad, COALESCE(k.ad, 'Kategorisiz') AS kategori
FROM urunler u LEFT JOIN kategoriler k ON u.kategori_id = k.id;

SELECT ad, fiyat / NULLIF(stok, 0) AS oran FROM urunler;   -- sıfıra bölme hatası olmaz
```

> PostgreSQL'de MSSQL'deki `ISNULL` ve MySQL'deki `IFNULL` **yoktur**. `COALESCE` kullanılır.

---

## 22. Tür dönüşümü

### CAST ve ::

```sql
SELECT CAST('42' AS INT) + 8;       -- 50
SELECT '42'::INT + 8;               -- 50  (:: kısa yazımdır)
SELECT NOW()::DATE;                 -- sadece tarih
```

> ⚠️ **Ondalık sayıyı tam sayıya çevirmek veritabanına göre farklıdır:**
>
> | | Sonuç |
> |---|---|
> | PostgreSQL `CAST(25.99 AS INT)` | `26` (yuvarlar) |
> | MSSQL `CAST(25.99 AS INT)` | `25` (keser) |
>
> PostgreSQL'de kesmek için `TRUNC(25.99)` → `25`

### TO_CHAR: tarih ve sayıyı metne çevirme

```sql
SELECT TO_CHAR(NOW(), 'DD.MM.YYYY');           -- 15.03.2025
SELECT TO_CHAR(NOW(), 'DD/MM/YYYY HH24:MI');   -- 15/03/2025 14:30
SELECT TO_CHAR(1250.50, 'FM999,999,990.00');   -- 1,250.50
```

| Kod | Anlamı |
|---|---|
| `DD` | Gün (01-31) |
| `MM` | Ay (01-12) |
| `YYYY` | Yıl |
| `HH24` | Saat (00-23) |
| `MI` | Dakika |
| `SS` | Saniye |

### TO_DATE: metni tarihe çevirme

```sql
SELECT TO_DATE('15.03.2025', 'DD.MM.YYYY');   -- 2025-03-15
```

### Dönüşüm yapılabilir mi?

```sql
SELECT pg_input_is_valid('abc', 'integer');   -- false
SELECT pg_input_is_valid('42',  'integer');   -- true
```

---

## 23. Tarih fonksiyonları

| Fonksiyon | Ne yapar? |
|---|---|
| `NOW()` | Şu anki tarih ve saat |
| `CURRENT_DATE` | Bugünün tarihi |
| `CURRENT_TIME` | Şu anki saat |
| `EXTRACT(YEAR FROM t)` | Tarihin bir parçasını verir (`YEAR`, `MONTH`, `DAY`, `HOUR`, `DOW`) |
| `AGE(t)` | Bugüne kadar geçen süre (yaş hesabı) |
| `DATE_TRUNC('month', t)` | Tarihi ayın başına yuvarlar |
| `t + INTERVAL '30 days'` | Tarihe süre ekler |
| `t1 - t2` | İki tarih arasındaki gün sayısı |

```sql
SELECT CURRENT_DATE + 30;                          -- 30 gün sonra
SELECT NOW() - INTERVAL '1 month';                 -- 1 ay önce
SELECT DATE '2025-12-31' - DATE '2025-01-01';      -- 364
SELECT AGE(DATE '1990-01-05');                     -- 35 years 11 mons 14 days gibi

-- Yaşı 60'tan büyük olan veya unvanı Bay olan personel
SELECT ad, soyad, EXTRACT(YEAR FROM AGE(dogum_tarihi)) AS yas
FROM personel
WHERE unvan = 'Bay' OR AGE(dogum_tarihi) > INTERVAL '60 years';
```

`AGE`, doğum gününün geçip geçmediğine de bakar. **Tam yaşı** verir.

Aylık rapor:

```sql
SELECT EXTRACT(MONTH FROM tarih) AS ay, SUM(adet) AS toplam_adet
FROM siparisler
GROUP BY EXTRACT(MONTH FROM tarih)
ORDER BY ay;
```

---

## 24. Metin ve matematik fonksiyonları

### Metin

| Fonksiyon | Örnek | Sonuç |
|---|---|---|
| `LENGTH` | `LENGTH('Deniz')` | `5` |
| `UPPER` / `LOWER` | `UPPER('deniz')` | `DENIZ` |
| `INITCAP` | `INITCAP('ahmet yılmaz')` | `Ahmet Yılmaz` |
| `LEFT` / `RIGHT` | `LEFT('Denizcilik', 5)` | `Deniz` |
| `SUBSTRING` | `SUBSTRING('Denizcilik' FROM 6 FOR 5)` | `cilik` |
| `TRIM` | `TRIM('  a  ')` | `a` |
| `REPLACE` | `REPLACE('deneme', 'e', 'a')` | `danama` |
| `POSITION` | `POSITION('z' IN 'Deniz')` | `5` |
| `REVERSE` | `REVERSE('kitap')` | `patik` |
| `REPEAT` | `REPEAT('*', 3)` | `***` |
| `CONCAT_WS` | `CONCAT_WS('-', 'a', 'b')` | `a-b` |

### Matematik

| Fonksiyon | Örnek | Sonuç |
|---|---|---|
| `ROUND` | `ROUND(123.456, 2)` | `123.46` |
| `CEIL` | `CEIL(4.1)` | `5` |
| `FLOOR` | `FLOOR(4.9)` | `4` |
| `TRUNC` | `TRUNC(4.9)` | `4` |
| `ABS` | `ABS(-7)` | `7` |
| `POWER` | `POWER(2, 10)` | `1024` |
| `SQRT` | `SQRT(144)` | `12` |
| `%` | `17 % 5` | `2` |
| `RANDOM` | `RANDOM()` | 0 - 1 arası rastgele |

> ⚠️ **Tam sayı bölmesi:** `SELECT 7 / 2` sonucu `3`'tür. Doğru sonuç için `7 / 2.0` → `3.5`

---

## 25. Pencere fonksiyonları ve CTE

### Pencere fonksiyonları (OVER)

Satırları birleştirmeden, **her satırın yanına** hesap ekler.

```sql
SELECT ROW_NUMBER() OVER (ORDER BY fiyat DESC) AS sira, ad, fiyat FROM urunler;

SELECT kategori_id, ad, fiyat,
       RANK() OVER (PARTITION BY kategori_id ORDER BY fiyat DESC) AS kategori_sirasi
FROM urunler;

SELECT ad, fiyat, SUM(fiyat) OVER () AS genel_toplam FROM urunler;
```

| Fonksiyon | Eşit değerlerde |
|---|---|
| `ROW_NUMBER()` | Her satıra farklı numara: 1, 2, 3, 4 |
| `RANK()` | Eşitlere aynı numara, sonrakini atlar: 1, 2, 2, 4 |
| `DENSE_RANK()` | Eşitlere aynı numara, atlamaz: 1, 2, 2, 3 |

### CTE (WITH)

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

---

## 26. VIEW

**View**, kaydedilmiş bir `SELECT` sorgusudur. Tablo gibi kullanılır ama kendi verisi yoktur.

```sql
CREATE OR REPLACE VIEW v_urun_kategori AS
SELECT u.id, u.ad AS urun, COALESCE(k.ad, '-') AS kategori, u.fiyat, u.stok
FROM urunler u
LEFT JOIN kategoriler k ON u.kategori_id = k.id;

SELECT * FROM v_urun_kategori WHERE fiyat > 100;
```

- **magazadb > Schemas > public > Views** altında görünür.
- Silmek: `DROP VIEW v_urun_kategori;`

---

## 27. INDEX

**Index**, aramayı hızlandırır. Kitabın sonundaki dizin gibidir.

```sql
CREATE INDEX idx_personel_soyad ON personel (soyad);
CREATE UNIQUE INDEX ux_kargo_firma ON kargo (firma_adi);
DROP INDEX idx_personel_soyad;
```

Sorgunun index kullanıp kullanmadığını görmek için başına `EXPLAIN` yaz (veya pgAdmin'de `F7`):

```sql
EXPLAIN SELECT * FROM kargo WHERE firma_adi = 'Hızlı Kargo';
```

- `Seq Scan`: Tablonun tamamı tek tek okundu (index kullanılmadı).
- `Index Scan`: Index kullanıldı.

> Küçük tablolarda PostgreSQL index yerine tüm tabloyu okumayı seçebilir, çünkü daha hızlıdır. Bu normaldir.

---

## 28. DO bloğu: değişken, IF, döngü

PostgreSQL'de değişken ve `IF` gibi yapılar **PL/pgSQL** dilinde yazılır.
Bir kere çalışıp kaybolan kod için `DO` bloğu kullanılır.

```sql
DO $$
DECLARE
    v_en_pahali NUMERIC;           -- değişken tanımı
    v_biten     INT;
BEGIN
    SELECT MAX(fiyat) INTO v_en_pahali FROM urunler;   -- sorgudan değer ata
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
```

| Parça | Anlamı |
|---|---|
| `$$ ... $$` | Kod bloğunun başı ve sonu. Tek tırnak yerine kullanılır |
| `DECLARE` | Değişkenlerin tanımlandığı kısım |
| `SELECT ... INTO değişken` | Sorgu sonucunu değişkene atar |
| `v := 5;` | Değişkene değer atar |
| `RAISE NOTICE 'metin %', deger` | Mesaj yazar. `%` yerine değer gelir. **Messages** sekmesinde görünür |
| `IF ... THEN ... ELSIF ... ELSE ... END IF;` | Şart yapısı |
| `FOR i IN 1..5 LOOP ... END LOOP;` | Döngü |

---

## 29. Fonksiyon (Function)

Fonksiyon bir **değer döndürür** ve `SELECT` içinde kullanılır.

### SQL diliyle (basit)

```sql
CREATE OR REPLACE FUNCTION kdvli_fiyat(p_fiyat NUMERIC)
RETURNS NUMERIC
LANGUAGE sql
AS $$
    SELECT ROUND(p_fiyat * 1.20, 2);
$$;

SELECT ad, fiyat, kdvli_fiyat(fiyat) AS kdvli FROM urunler;
```

### Tablo döndüren fonksiyon

```sql
CREATE OR REPLACE FUNCTION kategori_urunleri(p_kategori_id INT)
RETURNS TABLE (urun_id INT, urun_adi VARCHAR, urun_fiyat NUMERIC)
LANGUAGE sql
AS $$
    SELECT id, ad, fiyat FROM urunler WHERE kategori_id = p_kategori_id;
$$;

SELECT * FROM kategori_urunleri(5);
```

### PL/pgSQL diliyle (değişken ve IF kullanılabilir)

```sql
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
```

- **Schemas > public > Functions** altında görünür.
- Silmek: `DROP FUNCTION kdvli_fiyat;`

> **Parametre adlarına `p_` ekle.** Parametre adı sütun adıyla aynı olursa (`fiyat` gibi) karışıklık olur.

---

## 30. Procedure

Procedure, `CALL` ile çağrılır. Veri ekleme ve güncelleme gibi işler için kullanılır.

```sql
CREATE OR REPLACE PROCEDURE urun_ekle(
    p_ad          VARCHAR,
    p_fiyat       NUMERIC,
    p_kategori_id INT DEFAULT NULL,      -- verilmezse NULL
    p_stok        INT DEFAULT 0          -- verilmezse 0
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
CALL urun_ekle('Silgi', 5);              -- kategori ve stok varsayılan
```

Kaç satırın etkilendiğini öğrenmek:

```sql
CREATE OR REPLACE PROCEDURE fiyat_artir(p_kategori_id INT, p_yuzde NUMERIC)
LANGUAGE plpgsql
AS $$
DECLARE
    v_sayi INT;
BEGIN
    UPDATE urunler SET fiyat = fiyat * (1 + p_yuzde / 100) WHERE kategori_id = p_kategori_id;
    GET DIAGNOSTICS v_sayi = ROW_COUNT;
    RAISE NOTICE '% ürün güncellendi.', v_sayi;
END;
$$;

CALL fiyat_artir(2, 10);
```

| | Function | Procedure |
|---|---|---|
| Çağırma | `SELECT ad(...)` | `CALL ad(...)` |
| `SELECT` içinde kullanılır mı? | Evet | Hayır |
| Değer döndürür mü? | Evet | Hayır (OUT parametre hariç) |
| İçinde `COMMIT` yazılabilir mi? | Hayır | Evet |

---

## 31. Transaction ve hata yakalama

<p align="center">
  <img src="../00-Temel-Kavramlar/gorseller/transaction.svg" alt="Transaction" width="900">
</p>

PostgreSQL'de (pgAdmin ve psql'de) her komut normalde **kendiliğinden kalıcı** olur.
Birkaç komutu birlikte yönetmek için `BEGIN` kullanılır.

```sql
BEGIN;
    UPDATE urunler SET fiyat = 0;     -- tüm fiyatlar 0 oldu
    SELECT ad, fiyat FROM urunler;    -- 0 görünür
ROLLBACK;                             -- geri alındı
SELECT ad, fiyat FROM urunler;        -- eski fiyatlar geri geldi
```

`ROLLBACK` yerine `COMMIT` yazsaydık değişiklik kalıcı olurdu.

> ⚠️ **"current transaction is aborted" hatası:** `BEGIN`'den sonra bir hata olursa PostgreSQL o işlemdeki **diğer tüm komutları reddeder**.
> Çözüm: `ROLLBACK;` çalıştır, sonra baştan başla.

### Hata yakalama: EXCEPTION

```sql
DO $$
BEGIN
    INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES (1, 8, 1000, CURRENT_DATE);
    UPDATE urunler SET stok = stok - 1000 WHERE id = 8;   -- CHECK hatası!
    RAISE NOTICE 'Satış tamamlandı.';
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Hata oluştu, işlem geri alındı: %', SQLERRM;
END $$;
```

`EXCEPTION` bloğu olan bir blokta hata olursa, **blok içinde yapılan her şey otomatik geri alınır**.
Sipariş de eklenmez. `SQLERRM` hata mesajını verir.

---

## 32. Trigger

**Trigger**, tabloya `INSERT`, `UPDATE` veya `DELETE` yapılınca **kendiliğinden** çalışan koddur.

PostgreSQL'de trigger **iki adımda** yazılır:

**1. adım:** `RETURNS TRIGGER` olan bir fonksiyon yaz.

```sql
CREATE OR REPLACE FUNCTION fn_siparis_stok_dus()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE urunler SET stok = stok - NEW.adet WHERE id = NEW.urun_id;
    RETURN NEW;
END;
$$;
```

**2. adım:** Bu fonksiyonu tabloya bağlayan trigger'ı oluştur.

```sql
CREATE TRIGGER trg_siparis_stok_dus
AFTER INSERT ON siparisler
FOR EACH ROW
EXECUTE FUNCTION fn_siparis_stok_dus();
```

Dene:

```sql
SELECT ad, stok FROM urunler WHERE id = 1;    -- 100
INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES (2, 1, 5, CURRENT_DATE);
SELECT ad, stok FROM urunler WHERE id = 1;    -- 95
```

| Değişken | İçinde ne var? |
|---|---|
| `NEW` | Eklenen satır. `UPDATE`'te satırın **yeni** hali |
| `OLD` | Silinen satır. `UPDATE`'te satırın **eski** hali |
| `TG_OP` | Hangi işlem: `'INSERT'`, `'UPDATE'`, `'DELETE'` |

- `FOR EACH ROW`: Etkilenen **her satır** için bir kere çalışır.
- Tablonun altındaki **Triggers** klasöründe görünür.
- Silmek: `DROP TRIGGER trg_siparis_stok_dus ON siparisler;`

---

## 33. PostgreSQL'e özel kullanışlı özellikler

### DISTINCT ON: her gruptan ilk satır

```sql
-- Her kategorinin en pahalı ürünü
SELECT DISTINCT ON (k.id) k.ad AS kategori, u.ad AS urun, u.fiyat
FROM urunler u
JOIN kategoriler k ON k.id = u.kategori_id
ORDER BY k.id, u.fiyat DESC;
```

### generate_series: sayı ve tarih dizisi

```sql
SELECT generate_series(1, 5);   -- 1, 2, 3, 4, 5
SELECT generate_series(DATE '2025-01-01', DATE '2025-01-07', INTERVAL '1 day')::DATE AS gun;
```

### Dizi (array)

```sql
SELECT ARRAY['kırmızı', 'yeşil', 'mavi'] AS renkler;
SELECT kategori_id, ARRAY_AGG(ad) AS urunler FROM urunler GROUP BY kategori_id;
```

### JSONB

```sql
SELECT '{"ad": "Ali", "yas": 20}'::JSONB ->> 'ad' AS ad;   -- Ali
```

`->>` operatörü JSON içindeki bir alanın değerini metin olarak verir.

---

## 34. Kullanıcı (rol) ve yetki

PostgreSQL'de kullanıcılara **rol** (role) denir. `LOGIN` yetkisi olan rol, kullanıcıdır.

### Arayüzle

**Login/Group Roles**'a sağ tık > **Create > Login/Group Role...**

- **General** sekmesi: **Name** kutusuna kullanıcı adını yaz.
- **Definition** sekmesi: **Password** kutusuna şifreyi yaz.
- **Privileges** sekmesi: **Can login?** açık olmalı.
- **Save**.

### SQL ile

```sql
CREATE ROLE ogrenci WITH LOGIN PASSWORD 'Guclu.Sifre123';   -- kullanıcı oluştur

GRANT CONNECT ON DATABASE magazadb TO ogrenci;              -- veritabanına bağlanabilsin
GRANT USAGE ON SCHEMA public TO ogrenci;                    -- şemayı görebilsin
GRANT SELECT ON urunler TO ogrenci;                         -- urunler'i okuyabilsin
GRANT INSERT, UPDATE ON urunler TO ogrenci;                 -- ekleme ve güncelleme
REVOKE INSERT, UPDATE ON urunler FROM ogrenci;              -- yetkiyi geri al
GRANT SELECT ON ALL TABLES IN SCHEMA public TO ogrenci;     -- tüm tabloları okuyabilsin

ALTER ROLE ogrenci WITH PASSWORD 'Yeni.Sifre456';           -- şifre değiştir
```

Kullanıcıyı silmeden önce verdiğin yetkileri geri almalısın:

```sql
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM ogrenci;
REVOKE ALL ON SCHEMA public FROM ogrenci;
REVOKE ALL ON DATABASE magazadb FROM ogrenci;
DROP ROLE ogrenci;
```

psql'de kullanıcıları listelemek: `\du`

---

## 35. Yedekleme ve geri yükleme

### Arayüzle

**Yedek alma:**
1. Veritabanına sağ tık > **Backup...**
2. **Filename**: Yedeğin kaydedileceği yeri ve adı seç (ör. `magazadb.backup`).
3. **Format**: `Custom` (önerilen) veya `Plain` (.sql metin dosyası).
4. **Backup**'a bas. Sağ altta işlemin bittiğini gösteren bir bildirim çıkar.

**Geri yükleme:**
1. Önce boş bir veritabanı oluştur (ör. `magazadb2`).
2. O veritabanına sağ tık > **Restore...**
3. **Filename**: Yedek dosyasını seç.
4. **Restore**'a bas.

### Komut satırıyla

Komut İstemi'nde (cmd) çalıştırılır, psql içinde değil:

```
cd "C:\Program Files\PostgreSQL\18\bin"

pg_dump -U postgres -d magazadb -F c -f C:\Yedek\magazadb.backup     (özel format)
pg_dump -U postgres -d magazadb -f C:\Yedek\magazadb.sql             (düz .sql dosyası)

pg_restore -U postgres -d magazadb2 C:\Yedek\magazadb.backup          (özel formatı geri yükle)
psql -U postgres -d magazadb2 -f C:\Yedek\magazadb.sql                (.sql dosyasını geri yükle)
```

| Parametre | Anlamı |
|---|---|
| `-U` | Kullanıcı adı |
| `-d` | Veritabanı adı |
| `-F c` | Custom (sıkıştırılmış) format |
| `-f` | Dosya yolu |

---

## 36. Komut satırı: psql

**psql**, PostgreSQL'in komut satırı programıdır.
Başlat menüsünden **SQL Shell (psql)**'i aç.

<p align="center">
  <img src="gorseller/psql-terminal.svg" alt="psql" width="900">
</p>

İlk açılışta sırayla bağlantı bilgileri sorulur. Köşeli parantezdeki varsayılan değeri kabul etmek için sadece **Enter**'a bas.
Şifre yazarken ekranda hiçbir şey görünmez, bu normaldir.

### En çok kullanılan psql komutları

| Komut | Ne yapar? |
|---|---|
| `\l` | Veritabanlarını listeler |
| `\c magazadb` | Veritabanına bağlanır |
| `\dt` | Tabloları listeler |
| `\d urunler` | Tablonun yapısını gösterir |
| `\dv`, `\df`, `\di` | View, fonksiyon, index listesi |
| `\du` | Kullanıcıları listeler |
| `\x` | Genişletilmiş görünüm (uzun satırlar için) |
| `\timing` | Sorgu sürelerini gösterir |
| `\i dosya.sql` | Dosyadaki komutları çalıştırır |
| `\! cls` | Ekranı temizler |
| `\?` | Tüm psql komutları |
| `\h SELECT` | SQL komutu yardımı |
| `\q` | Çıkış |

Tam liste [`postgresql_ozet.sql`](postgresql_ozet.sql) dosyasının sonunda.

**Kurallar:**
- SQL komutları `;` ile biter. `;` yazmazsan psql komutun devam ettiğini düşünür (`magazadb-#` görünür).
- `\` ile başlayan psql komutlarına `;` gerekmez.

### Türkçe karakter sorunu

Ekranda şu uyarıyı görürsen:
`WARNING: Console code page (437) differs from Windows code page (1254)`

Türkçe karakterler bozuk görünebilir. Düzeltmek için psql içinde şunu yaz:

```
\! chcp 1254
```

---

## 37. Sık karşılaşılan hatalar

| Hata mesajı | Sebebi | Çözümü |
|---|---|---|
| `password authentication failed for user "postgres"` | Şifre yanlış | Kurulumdaki şifreyi gir. Unuttuysan aşağıya bak |
| `connection refused` / `could not connect to server` | Servis çalışmıyor | `services.msc` > `postgresql-x64-18` > Başlat |
| `relation "urunler" does not exist` | Yanlış veritabanındasın veya tablo büyük harfle oluşturulmuş | Query Tool başlığındaki veritabanını kontrol et. Tablo adı `"Urunler"` ise tırnakla yaz |
| `column "Ahmet" does not exist` | Metni çift tırnakla yazdın | Metin için **tek tırnak**: `'Ahmet'` |
| `CREATE DATABASE cannot run inside a transaction block` | Başka komutlarla birlikte çalıştırdın | `CREATE DATABASE`'i tek başına seçip çalıştır |
| `database "magazadb" is being accessed by other users` | Veritabanı açık | Açık Query Tool'ları kapat veya `DROP DATABASE magazadb WITH (FORCE);` |
| `current transaction is aborted, commands ignored until end of transaction block` | `BEGIN` sonrası hata oldu | `ROLLBACK;` çalıştır |
| `cannot insert a non-DEFAULT value into column "id"` | `GENERATED ALWAYS` sütuna elle değer yazdın | `id`'yi `INSERT`'ten çıkar |
| `column "x" must appear in the GROUP BY clause or be used in an aggregate function` | `GROUP BY` kuralı | Sütunu `GROUP BY`'a ekle veya toplama fonksiyonuna al |
| `operator does not exist: integer = character varying` | Farklı tipleri karşılaştırdın | Tür dönüşümü yap: `sutun::INT` |
| `function round(double precision, integer) does not exist` | `ROUND(x, 2)` sadece `NUMERIC` ile çalışır | `ROUND(x::NUMERIC, 2)` |
| `division by zero` | Sıfıra bölme | `NULLIF(sayi, 0)` |
| `duplicate key value violates unique constraint` | Aynı değer zaten var | Farklı değer yaz veya `ON CONFLICT` kullan |
| `insert or update on table ... violates foreign key constraint` | Olmayan bir id'ye bağlamaya çalıştın | Önce ana tabloya kaydı ekle |
| `update or delete on table ... violates foreign key constraint` | Silinen kayda bağlı kayıtlar var | Önce bağlı kayıtları sil veya `ON DELETE CASCADE` kullan |
| `'psql' is not recognized as an internal or external command` | psql PATH'te değil | Başlat menüsünden **SQL Shell (psql)** kullan veya `C:\Program Files\PostgreSQL\18\bin`'i PATH'e ekle |

### postgres şifresini unuttum

1. Not Defteri'ni **yönetici olarak** çalıştır, `C:\Program Files\PostgreSQL\18\data\pg_hba.conf` dosyasını aç.
2. En alttaki satırlarda `scram-sha-256` yazan yerleri `trust` yap, kaydet.
3. `services.msc` > `postgresql-x64-18` > sağ tık > **Yeniden Başlat**.
4. pgAdmin veya psql ile şifresiz bağlan ve şunu çalıştır:
   ```sql
   ALTER USER postgres WITH PASSWORD 'YeniSifre';
   ```
5. `pg_hba.conf`'ta `trust` yazdıklarını tekrar `scram-sha-256` yap, kaydet, servisi yeniden başlat.

> ⚠️ 5. adımı unutma. `trust` açık kalırsa herkes şifresiz bağlanabilir.

---

## 38. Alıştırmalar

Önce kendin dene, sonra cevaba bak. Tüm sorular `magazadb` üzerindedir.

**1.** Fiyatı 50 ile 200 arasında olan ürünlerin adını ve fiyatını, fiyata göre azalan sırada listele.

<details><summary>Cevap</summary>

```sql
SELECT ad, fiyat FROM urunler WHERE fiyat BETWEEN 50 AND 200 ORDER BY fiyat DESC;
```
</details>

**2.** Adında büyük ya da küçük "e" harfi geçen personeli listele.

<details><summary>Cevap</summary>

```sql
SELECT * FROM personel WHERE ad ILIKE '%e%';
```
</details>

**3.** Her kategorideki ürün sayısını, kategori **adı** ile birlikte listele. Ürünü olmayan kategoriler de 0 olarak görünsün.

<details><summary>Cevap</summary>

```sql
SELECT k.ad, COUNT(u.id) AS urun_sayisi
FROM kategoriler k
LEFT JOIN urunler u ON u.kategori_id = k.id
GROUP BY k.ad;
```
</details>

**4.** En çok satılan (toplam adedi en yüksek) 3 ürünü listele.

<details><summary>Cevap</summary>

```sql
SELECT u.ad, SUM(s.adet) AS toplam_adet
FROM siparisler s
JOIN urunler u ON u.id = s.urun_id
GROUP BY u.ad
ORDER BY toplam_adet DESC
LIMIT 3;
```
</details>

**5.** Her personelin adını ve tam yaşını listele.

<details><summary>Cevap</summary>

```sql
SELECT ad, soyad, EXTRACT(YEAR FROM AGE(dogum_tarihi)) AS yas FROM personel;
```
</details>

**6.** Personel tablosuna kendini ekle ve eklenen id'yi aynı komutta göster. Sonra kendini sil.

<details><summary>Cevap</summary>

```sql
INSERT INTO personel (ad, soyad, unvan, dogum_tarihi, maas)
VALUES ('Adın', 'Soyadın', 'Bay', '2000-01-01', 30000)
RETURNING id;

DELETE FROM personel WHERE ad = 'Adın' AND soyad = 'Soyadın';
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
SELECT EXTRACT(MONTH FROM s.tarih) AS ay, COUNT(*) AS siparis, SUM(s.adet * u.fiyat) AS ciro
FROM siparisler s
JOIN urunler u ON u.id = s.urun_id
GROUP BY EXTRACT(MONTH FROM s.tarih)
ORDER BY ay;
```
</details>

**9.** Bir personel id'si alan ve o personelin toplam cirosunu döndüren `personel_ciro` adında bir fonksiyon yaz.

<details><summary>Cevap</summary>

```sql
CREATE OR REPLACE FUNCTION personel_ciro(p_personel_id INT)
RETURNS NUMERIC
LANGUAGE sql
AS $$
    SELECT COALESCE(SUM(s.adet * u.fiyat), 0)
    FROM siparisler s
    JOIN urunler u ON u.id = s.urun_id
    WHERE s.personel_id = p_personel_id;
$$;

SELECT ad, soyad, personel_ciro(id) AS ciro FROM personel;
```
</details>

**10.** `musteriler` adında bir tablo oluştur: `id` (otomatik artan), `ad` (boş olamaz), `email` (tekrar edemez), `kayit_tarihi` (varsayılan bugün).

<details><summary>Cevap</summary>

```sql
CREATE TABLE musteriler (
    id            INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ad            VARCHAR(50) NOT NULL,
    email         VARCHAR(100) UNIQUE,
    kayit_tarihi  DATE DEFAULT CURRENT_DATE
);
```
</details>

---

## 39. Hızlı başvuru tablosu

| İş | Kod |
|---|---|
| Veritabanı oluştur | `CREATE DATABASE ad;` (tek başına çalıştır) |
| Veritabanı değiştir | pgAdmin: yeni Query Tool aç / psql: `\c ad` |
| Tablo oluştur | `CREATE TABLE t (id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, ad VARCHAR(50));` |
| Tablo sil | `DROP TABLE IF EXISTS t;` |
| Sütun ekle / sil | `ALTER TABLE t ADD COLUMN s INT;` / `ALTER TABLE t DROP COLUMN s;` |
| Tip değiştir | `ALTER TABLE t ALTER COLUMN s TYPE VARCHAR(100);` |
| Ad değiştir | `ALTER TABLE t RENAME COLUMN eski TO yeni;` |
| Ekle | `INSERT INTO t (a, b) VALUES (1, 'x') RETURNING id;` |
| Oku | `SELECT a, b FROM t WHERE ... ORDER BY ...;` |
| Güncelle | `UPDATE t SET a = 1 WHERE id = 5;` |
| Sil | `DELETE FROM t WHERE id = 5;` |
| Boşalt | `TRUNCATE TABLE t RESTART IDENTITY;` |
| İlk n satır | `SELECT * FROM t LIMIT 10;` |
| Sayfalama | `LIMIT 10 OFFSET 20` |
| Büyük/küçük harf duyarsız ara | `WHERE ad ILIKE '%ali%'` |
| Birleştir | `SELECT ... FROM a JOIN b ON a.id = b.a_id;` |
| Grupla | `SELECT s, COUNT(*) FROM t GROUP BY s HAVING COUNT(*) > 1;` |
| NULL yerine | `COALESCE(s, 0)` |
| Şimdi / bugün | `NOW()` / `CURRENT_DATE` |
| Tarih ekle | `CURRENT_DATE + INTERVAL '7 days'` |
| Yaş | `EXTRACT(YEAR FROM AGE(dogum_tarihi))` |
| Metin birleştir | `ad \|\| ' ' \|\| soyad` / `CONCAT(ad, ' ', soyad)` |
| Tür çevir | `CAST(s AS INT)` / `s::INT` / `TO_CHAR(tarih, 'DD.MM.YYYY')` |
| Varsa güncelle yoksa ekle | `INSERT ... ON CONFLICT (s) DO UPDATE SET ...` |
| Tablolar | psql: `\dt` |
| Tablo yapısı | psql: `\d t` |

---

**Önceki konu:** [01 - MSSQL](../01-MSSQL/README.md) · **Sonraki konu:** [03 - MySQL](../03-MySQL/README.md)
