# 03 - MySQL Konu Anlatımı

> Başlamadan önce [00 - Temel Kavramlar](../00-Temel-Kavramlar/README.md) bölümünü oku.
> Tablo, satır, sütun, Primary Key gibi kavramlar orada anlatılıyor.

Bu dosyadaki tüm örnekler [`mysql_ozet.sql`](mysql_ozet.sql) dosyasında **çalıştırılabilir** halde var.
Okurken bir yandan o dosyayı MySQL Workbench'te açıp örnekleri çalıştır.

## İçindekiler

**Başlangıç**
1. [MySQL nedir?](#1-mysql-nedir)
2. [Kurulum](#2-kurulum)
3. [Workbench ile sunucuya bağlanma](#3-workbench-ile-sunucuya-bağlanma)
4. [Workbench arayüzü](#4-workbench-arayüzü)
5. [Veritabanı (schema) oluşturma](#5-veritabanı-schema-oluşturma)
6. [Karakter seti: Türkçe karakterler](#6-karakter-seti-türkçe-karakterler)
7. [Veri tipleri](#7-veri-tipleri)
8. [Tablo oluşturma](#8-tablo-oluşturma)
9. [Örnek veritabanını kurma](#9-örnek-veritabanını-kurma)

**Veri okuma**

10. [SELECT: veri seçme](#10-select-veri-seçme)
11. [WHERE: filtreleme](#11-where-filtreleme)
12. [ORDER BY ve LIMIT: sıralama ve sınırlama](#12-order-by-ve-limit-sıralama-ve-sınırlama)
13. [Toplama fonksiyonları ve GROUP BY](#13-toplama-fonksiyonları-ve-group-by)
14. [JOIN: tablo birleştirme](#14-join-tablo-birleştirme)
15. [Alt sorgu (subquery)](#15-alt-sorgu-subquery)
16. [UNION, INTERSECT, EXCEPT](#16-union-intersect-except)

**Veri değiştirme ve tablo yönetimi**

17. [INSERT, UPDATE, DELETE, TRUNCATE](#17-insert-update-delete-truncate)
18. [ALTER TABLE: tabloyu değiştirme](#18-alter-table-tabloyu-değiştirme)
19. [Kısıtlar (constraint)](#19-kısıtlar-constraint)

**Fonksiyonlar**

20. [CASE ve IF](#20-case-ve-if)
21. [NULL işlemleri](#21-null-işlemleri)
22. [Tür dönüşümü](#22-tür-dönüşümü)
23. [Tarih fonksiyonları](#23-tarih-fonksiyonları)
24. [Metin ve matematik fonksiyonları](#24-metin-ve-matematik-fonksiyonları)
25. [Pencere fonksiyonları ve CTE](#25-pencere-fonksiyonları-ve-cte)

**Veritabanı nesneleri ve programlama**

26. [VIEW](#26-view)
27. [INDEX](#27-index)
28. [Değişkenler](#28-değişkenler)
29. [Stored Procedure ve DELIMITER](#29-stored-procedure-ve-delimiter)
30. [Fonksiyon (Function)](#30-fonksiyon-function)
31. [Transaction ve hata yakalama](#31-transaction-ve-hata-yakalama)
32. [Trigger](#32-trigger)

**Yönetim**

33. [Kullanıcı ve yetki](#33-kullanıcı-ve-yetki)
34. [Yedekleme ve geri yükleme](#34-yedekleme-ve-geri-yükleme)
35. [Komut satırı: MySQL Command Line Client](#35-komut-satırı-mysql-command-line-client)
36. [Sık karşılaşılan hatalar](#36-sık-karşılaşılan-hatalar)
37. [Alıştırmalar](#37-alıştırmalar)
38. [Hızlı başvuru tablosu](#38-hızlı-başvuru-tablosu)

---

## 1. MySQL nedir?

**MySQL**, dünyada en çok kullanılan açık kaynak veritabanlarından biridir. Bugün **Oracle** şirketine aittir.

- **Community** sürümü ücretsizdir.
- Web sitelerinde çok kullanılır. WordPress, birçok PHP sitesi MySQL kullanır.
- Kurulumu ve kullanımı kolaydır.
- Yönetim programları: **MySQL Workbench** (görsel) ve **MySQL Command Line Client** (komut satırı).

> **MariaDB**, MySQL'den türetilmiş ücretsiz bir veritabanıdır. Komutların çoğu aynıdır.
> Burada öğrendiklerin MariaDB'de de büyük ölçüde çalışır.

---

## 2. Kurulum

<p align="center">
  <img src="gorseller/kurulum-adimlari.svg" alt="MySQL kurulum adımları" width="900">
</p>

Kurulumda karşına çıkan önemli bilgiler:

| Bilgi | Varsayılan | Açıklama |
|---|---|---|
| Yönetici kullanıcı | `root` | Her şeyi yapabilen ana kullanıcı |
| Şifre | (sen belirlersin) | **Unutma!** Her bağlantıda sorulur |
| Port | `3306` | Sunucunun kapı numarası |
| Windows servis adı | `MySQL80` | Arka planda çalışan servis |

> MySQL 8.0 için **MySQL Installer** kullanılır. 8.4 ve sonraki sürümlerde sunucu ayrı kurulur, ayarlar **MySQL Configurator** ile yapılır. Adımlar ve sorular aynıdır.

### Servis kontrolü

Workbench'te bağlantı hatası alırsan önce servisin çalıştığından emin ol:

1. `Win + R` bas, `services.msc` yaz, Enter.
2. `MySQL80` satırını bul.
3. Durumu **Çalışıyor** değilse sağ tıkla > **Başlat**.
4. Bilgisayar açılınca kendisi başlasın istiyorsan: sağ tık > Özellikler > Başlangıç türü: **Otomatik**.

---

## 3. Workbench ile sunucuya bağlanma

**Başlat menüsü > MySQL Workbench 8.0 CE**'yi aç. Karşına ana ekran gelir.

<p align="center">
  <img src="gorseller/workbench-ana-ekran.svg" alt="Workbench ana ekranı" width="900">
</p>

Kurulumla gelen **Local instance MySQL80** kutusuna tıkla. Şifre sorulur, `root` şifreni yaz.
**Save password in vault** işaretlersen bir daha sorulmaz.

### Yeni bağlantı ekleme

**MySQL Connections** yazısının yanındaki **(+)** düğmesine bas. **Setup New Connection** penceresi açılır:

<p align="center">
  <img src="gorseller/workbench-baglanti.svg" alt="Workbench bağlantı ayarları" width="900">
</p>

---

## 4. Workbench arayüzü

Bağlantıya tıklayınca SQL editörü açılır:

<p align="center">
  <img src="gorseller/workbench-arayuz.svg" alt="Workbench arayüzü" width="900">
</p>

Navigator'da bir veritabanının yanındaki oka basınca içindekiler görünür:

<p align="center">
  <img src="gorseller/workbench-navigator.svg" alt="Workbench Navigator" width="900">
</p>

### 4.1 İlk sorgunu çalıştır

1. **Query 1** sekmesine şunu yaz:
   ```sql
   SELECT VERSION();
   ```
2. İmleç bu satırdayken `Ctrl + Enter` bas (veya üstteki ⚡ düğmesi).
3. Alttaki **Result Grid**'de MySQL sürümünü görürsün.

### 4.2 Çalıştırma düğmeleri

| Düğme | Kısayol | Ne çalıştırır? |
|---|---|---|
| ⚡ (şimşek) | `Ctrl + Shift + Enter` | Seçili kısmı. Hiçbir şey seçili değilse **tüm sayfayı** |
| ⚡ (imleçli şimşek) | `Ctrl + Enter` | Sadece **imlecin bulunduğu** sorguyu |

> Sorgu çalıştıktan sonra alttaki **Output** paneline bak. Yeşil tik ✔ başarılı, kırmızı çarpı ✖ hatalı demektir.
> Hatanın açıklaması **Message** sütununda yazar.

### 4.3 Bilmen gereken davranışlar

- **Varsayılan veritabanı:** Navigator'da **kalın yazılan** veritabanı aktif olandır. Bir veritabanını aktif yapmak için çift tıkla veya sağ tık > **Set as Default Schema**. SQL ile: `USE magazadb;`
- **Limit to 1000 rows:** `SELECT` sonuçları varsayılan olarak en fazla 1000 satır gösterilir. Daha fazlası için bu kutudan değiştir (görselde 200 seçili).
- **Birden çok SELECT:** Her biri Result Grid'de ayrı sekmede açılır (Result 1, Result 2...).
- **Yeni tablo Navigator'da görünmüyorsa:** **Tables**'a sağ tık > **Refresh All**.
- **Result Grid'de düzenleme:** Tablonun tüm sütunları ve Primary Key'i seçiliyse hücreye çift tıklayıp değiştirebilirsin. Kaydetmek için sağ alttaki **Apply**'a bas.

### 4.4 Safe Updates (güvenli güncelleme) modu

Workbench, varsayılan olarak **WHERE'inde anahtar sütun olmayan** `UPDATE` ve `DELETE` komutlarını engeller.
Amacı, yanlışlıkla tüm tabloyu değiştirmeni önlemektir. Şu hatayı görürsün:

```
Error Code: 1175. You are using safe update mode and you tried to update a table
without a WHERE that uses a KEY column.
```

Kapatmanın iki yolu var:

1. **Sadece o oturum için:** `SET SQL_SAFE_UPDATES = 0;` çalıştır.
2. **Kalıcı olarak:** **Edit > Preferences > SQL Editor** > en alttaki **Safe Updates** işaretini kaldır > OK.
   Sonra **Query > Reconnect to Server**.

Örnek dosyada 1. yöntem kullanılıyor.

### 4.5 Klavye kısayolları

| Kısayol | Ne yapar? |
|---|---|
| `Ctrl + Shift + Enter` | Seçili kısmı / tüm sayfayı çalıştırır |
| `Ctrl + Enter` | İmlecin olduğu sorguyu çalıştırır |
| `Ctrl + T` | Yeni sorgu sekmesi |
| `Ctrl + Shift + O` | `.sql` dosyası açar |
| `Ctrl + S` | Sorguyu dosyaya kaydeder |
| `Ctrl + /` | Seçili satırları yorum yapar / yorumu kaldırır |
| `Ctrl + B` | Sorguyu düzenli biçime getirir (Beautify) |
| `Ctrl + Space` | Otomatik tamamlama |

### 4.6 Sık kullanılan sağ tık menüleri

**Bir tabloya sağ tık:**

| Menü | Ne yapar? |
|---|---|
| **Select Rows - Limit 1000** | Tablonun ilk 1000 satırını gösterir |
| **Table Inspector** | Tablonun yapısı, index'leri, boyutu |
| **Copy to Clipboard > Create Statement** | Tablonun `CREATE TABLE` kodunu kopyalar |
| **Send to SQL Editor > Insert Statement** | Hazır `INSERT` kalıbını editöre yazar |
| **Alter Table...** | Tablo tasarım ekranını açar |
| **Truncate Table...** | Tabloyu boşaltır |
| **Drop Table...** | Tabloyu siler |

**Bir veritabanına (schema) sağ tık:**

| Menü | Ne yapar? |
|---|---|
| **Set as Default Schema** | Aktif veritabanı yapar (kalın yazılır) |
| **Create Table...** | Yeni tablo |
| **Alter Schema...** | Karakter setini değiştirir |
| **Drop Schema...** | Veritabanını siler |

---

## 5. Veritabanı (schema) oluşturma

> **MySQL'de "schema" ve "database" aynı şeydir.** Workbench "schema" der, SQL'de ikisi de yazılabilir:
> `CREATE DATABASE magazadb;` ile `CREATE SCHEMA magazadb;` aynı işi yapar.

### 5.1 Arayüzle

1. Araç çubuğundaki **Create a new schema** düğmesine bas (silindir ve artı işareti).
2. **Name**: `magazadb` yaz.
3. **Charset/Collation**: `utf8mb4` ve `utf8mb4_turkish_ci` seç.
4. **Apply**'a bas. Workbench oluşturacağı SQL kodunu gösterir. Tekrar **Apply**, sonra **Finish**.
5. Navigator'da `magazadb`'ye çift tıkla. Kalın yazılırsa aktif olmuştur.

### 5.2 SQL ile

```sql
CREATE DATABASE magazadb
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_turkish_ci;

USE magazadb;                         -- bundan sonraki komutlar magazadb içinde çalışır

CREATE DATABASE IF NOT EXISTS magazadb;   -- zaten varsa hata vermez
DROP DATABASE magazadb;                    -- veritabanını siler
SHOW DATABASES;                            -- tüm veritabanları
```

### 5.3 Hazır gelen veritabanları

| Ad | Görevi |
|---|---|
| `mysql` | Kullanıcılar, yetkiler ve sunucu ayarları. **Dokunma** |
| `information_schema` | Tablolar ve sütunlar hakkında bilgi (sadece okunur) |
| `performance_schema` | Performans ölçümleri |
| `sys` | Performans bilgilerini kolay okumak için hazır view'lar |
| `sakila`, `world` | Kurulumda seçildiyse gelen örnek veritabanları. Pratik için kullanılabilir |

---

## 6. Karakter seti: Türkçe karakterler

**Karakter seti (charset)**, hangi harflerin saklanabileceğini belirler.
**Collation**, harflerin nasıl **sıralanıp karşılaştırılacağını** belirler.

| Ayar | Önerilen | Neden? |
|---|---|---|
| Charset | `utf8mb4` | Türkçe dahil tüm diller ve emoji |
| Collation | `utf8mb4_turkish_ci` | Türkçe sıralama (Ç, C'den sonra gelir). `ci` = büyük/küçük harf duyarsız |

> ⚠️ `utf8` adındaki eski karakter seti bazı karakterleri (emoji gibi) saklayamaz. Her zaman **`utf8mb4`** kullan.

MySQL 8.0'da varsayılan karakter seti zaten `utf8mb4`'tür. Varsayılan collation ise `utf8mb4_0900_ai_ci`'dir.
Türkçe sıralama istiyorsan veritabanını oluştururken `utf8mb4_turkish_ci` seç.

---

## 7. Veri tipleri

| Tip | Ne saklar? | Örnek |
|---|---|---|
| `TINYINT` | -128 ile 127 | Yaş, not |
| `INT` | Tam sayı (±2 milyar) | `42` |
| `BIGINT` | Çok büyük tam sayı | `9000000000` |
| `DECIMAL(p,s)` | Ondalıklı sayı. `p`: toplam basamak, `s`: virgülden sonra | `DECIMAL(8,2)` → `123456.78` |
| `FLOAT`, `DOUBLE` | Yaklaşık ondalıklı sayı. **Para için kullanma** | `3.14159` |
| `BOOLEAN` | Aslında `TINYINT(1)`. `TRUE` = 1, `FALSE` = 0 | Aktif mi? |
| `CHAR(n)` | Tam `n` karakter | `'TR'` |
| `VARCHAR(n)` | En fazla `n` karakter metin | `'Ahmet'` |
| `TEXT` | Uzun metin (65 bin karaktere kadar) | Makale |
| `ENUM('a','b')` | Sadece listedeki değerlerden biri | `ENUM('Bay','Bayan')` |
| `DATE` | Tarih | `'2025-03-15'` |
| `TIME` | Saat | `'14:30:00'` |
| `DATETIME` | Tarih ve saat | `'2025-03-15 14:30:00'` |
| `JSON` | JSON verisi | `'{"ad": "Ali"}'` |

**UNSIGNED:** Sayı tiplerinin sonuna yazılırsa eksi değer alamaz, pozitif aralık iki katına çıkar.
`TINYINT UNSIGNED` → 0 ile 255 arası.

---

## 8. Tablo oluşturma

### 8.1 Arayüzle

<p align="center">
  <img src="gorseller/workbench-tablo-olustur.svg" alt="Workbench tablo oluşturma" width="900">
</p>

### 8.2 SQL ile

```sql
CREATE TABLE kategoriler (
    id  INT AUTO_INCREMENT PRIMARY KEY,
    ad  VARCHAR(30) NOT NULL
);

CREATE TABLE urunler (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    ad           VARCHAR(40) NOT NULL,
    kategori_id  INT NULL,
    fiyat        DECIMAL(8,2) NOT NULL,
    stok         INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_urunler_kategori FOREIGN KEY (kategori_id) REFERENCES kategoriler(id),
    CONSTRAINT ck_urunler_stok CHECK (stok >= 0)
);
```

| Kod | Anlamı |
|---|---|
| `AUTO_INCREMENT` | Değer otomatik verilir: 1, 2, 3... |
| `PRIMARY KEY` | Birincil anahtar. Eşsiz ve boş olamaz |
| `NOT NULL` | Boş bırakılamaz |
| `DEFAULT 0` | Değer yazılmazsa 0 kabul edilir |
| `FOREIGN KEY (kategori_id) REFERENCES kategoriler(id)` | Foreign Key |
| `CHECK (stok >= 0)` | Stok eksi olamaz |

> ⚠️ **MySQL 8.0'da Foreign Key'i sütunun yanına yazma!**
> ```sql
> kategori_id INT REFERENCES kategoriler(id)   -- MySQL 8.0 bunu hata vermeden YOK SAYAR
> ```
> Foreign Key'i her zaman ayrı bir satırda `FOREIGN KEY (...) REFERENCES ...` şeklinde yaz.
> (MSSQL ve PostgreSQL'de iki yazım da çalışır.)

### Depolama motoru (engine)

MySQL'de tabloların nasıl saklanacağını **engine** belirler. Varsayılan ve önerilen motor **InnoDB**'dir.
Transaction ve Foreign Key desteği vardır. Ayrıca bir şey yazmana gerek yoktur.

### Tabloyu silme ve yapısına bakma

```sql
DROP TABLE urunler;
DROP TABLE IF EXISTS urunler;        -- tablo yoksa hata vermez

DESCRIBE urunler;                    -- sütunlar ve tipleri (kısaca: DESC urunler;)
SHOW CREATE TABLE urunler;           -- tabloyu oluşturan tam SQL kodu
SHOW TABLES;                         -- veritabanındaki tablolar
```

---

## 9. Örnek veritabanını kurma

Bu dersteki örnekler **magazadb** veritabanını kullanır. Yapısı [Temel Kavramlar - 17. bölümde](../00-Temel-Kavramlar/README.md#17-örnek-veritabanı-magazadb) anlatılıyor.

1. Workbench'te bağlantıya tıkla.
2. **File > Open SQL Script...** (`Ctrl + Shift + O`) ile [`mysql_ozet.sql`](mysql_ozet.sql) dosyasını aç.
3. **BÖLÜM 0: HAZIRLIK** kısmını seç, `Ctrl + Shift + Enter`'a bas.
4. Navigator'da **SCHEMAS** başlığının yanındaki yenile düğmesine bas. `magazadb` görünür.
5. `magazadb > Tables` altında 5 tablo olmalı.

> Hazırlık kısmı veritabanını kendisi oluşturur (`CREATE DATABASE IF NOT EXISTS`). Önceden oluşturmana gerek yok.

Kontrol et:

```sql
USE magazadb;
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

### Metin birleştirme: sadece CONCAT

```sql
SELECT CONCAT(ad, ' ', soyad) AS ad_soyad FROM personel;
SELECT CONCAT_WS(' - ', ad, soyad, unvan) AS bilgi FROM personel;   -- Ahmet - Yılmaz - Bay
```

> ⚠️ **MySQL'de `+` ve `||` metin birleştirmez!**
> - `'Ahmet' + 'Yılmaz'` → `0` (metinleri sayıya çevirmeye çalışır)
> - `'a' || 'b'` → `0` (`||`, MySQL'de **OR** demektir)
>
> Metin birleştirmek için her zaman **`CONCAT`** kullan.
>
> `CONCAT` ile parçalardan biri `NULL` ise sonuç `NULL` olur. `CONCAT_WS` ise `NULL`'ları atlar.

### DISTINCT

```sql
SELECT DISTINCT unvan FROM personel;  -- Bay, Bayan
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

### AND, OR, NOT, BETWEEN, IN

```sql
SELECT * FROM urunler WHERE fiyat > 30 AND stok > 50;
SELECT * FROM urunler WHERE (kategori_id = 1 OR kategori_id = 2) AND fiyat > 20;
SELECT * FROM personel WHERE id BETWEEN 2 AND 5;
SELECT * FROM urunler  WHERE kategori_id IN (1, 2, 3);
```

### LIKE

| Joker | Anlamı | Örnek | Bulduğu |
|---|---|---|---|
| `%` | Herhangi sayıda karakter | `'A%'` | A ile başlayanlar |
| `_` | Tam olarak bir karakter | `'_e%'` | 2. harfi e olanlar |

```sql
SELECT * FROM personel WHERE ad LIKE 'A%';      -- Ahmet, Ayşe
SELECT * FROM personel WHERE ad LIKE '%e%';     -- içinde e geçenler
SELECT * FROM personel WHERE ad NOT LIKE '%e%';
```

> MySQL'de `LIKE` varsayılan olarak büyük/küçük harfe **duyarsızdır**. `'a%'` yazsan da Ahmet gelir.

### REGEXP: düzenli ifade

Daha karmaşık aramalar için:

```sql
SELECT * FROM personel WHERE ad REGEXP '^[AE]';    -- A veya E ile başlayanlar
SELECT * FROM personel WHERE ad REGEXP 'k$';       -- k ile bitenler
```

`^`: başlangıç, `$`: bitiş, `[AE]`: A veya E.

### IS NULL

```sql
SELECT * FROM urunler WHERE kategori_id IS NULL;       -- Defter
SELECT * FROM urunler WHERE kategori_id IS NOT NULL;
```

---

## 12. ORDER BY ve LIMIT: sıralama ve sınırlama

### ORDER BY

```sql
SELECT * FROM urunler ORDER BY fiyat;                     -- küçükten büyüğe
SELECT * FROM urunler ORDER BY fiyat DESC;                -- büyükten küçüğe
SELECT * FROM urunler ORDER BY kategori_id, fiyat DESC;   -- önce kategori, sonra fiyat
```

> MySQL'de `NULL` değerler küçükten büyüğe sıralamada **en başta** görünür.

### LIMIT

```sql
SELECT ad, fiyat FROM urunler ORDER BY fiyat DESC LIMIT 3;   -- en pahalı 3 ürün
SELECT id, ad FROM kategoriler ORDER BY id LIMIT 3 OFFSET 5;  -- 5 satır atla, 3 getir
SELECT id, ad FROM kategoriler ORDER BY id LIMIT 5, 3;        -- aynısı, kısa yazım
```

`LIMIT 5, 3` yazımında **önce atlanacak** sayı, **sonra getirilecek** sayı yazılır. Karıştırma!

Sayfalama: Sayfa başına 10 kayıt için `LIMIT (sayfa_no - 1) * 10, 10`

### MySQL'de olmayanlar ve çözümleri

MySQL'de `TOP 50 PERCENT` ve `WITH TIES` yoktur. Ayrıca `LIMIT` içine sorgu yazılamaz.
Pencere fonksiyonlarıyla ([25. bölüm](#25-pencere-fonksiyonları-ve-cte)) aynı iş yapılır:

```sql
-- Satırların %50'si
SELECT ad FROM (
    SELECT ad, ROW_NUMBER() OVER (ORDER BY id) AS sira, COUNT(*) OVER () AS toplam
    FROM kategoriler
) t
WHERE sira <= CEIL(toplam * 0.5);

-- En ucuz 2 ürün + son ürünle aynı fiyattakiler (WITH TIES gibi)
SELECT ad, fiyat FROM (
    SELECT ad, fiyat, RANK() OVER (ORDER BY fiyat) AS sira FROM urunler
) t
WHERE sira <= 2;
```

| ad | fiyat |
|---|---|
| Ayran | 15.00 |
| Bisküvi | 20.00 |
| Kekik | 20.00 |

---

## 13. Toplama fonksiyonları ve GROUP BY

<p align="center">
  <img src="../00-Temel-Kavramlar/gorseller/group-by.svg" alt="GROUP BY" width="900">
</p>

```sql
SELECT COUNT(*)           FROM urunler;   -- satır sayısı: 13
SELECT COUNT(kategori_id) FROM urunler;   -- NULL olmayanları sayar: 12
SELECT SUM(stok)          FROM urunler;
SELECT AVG(fiyat)         FROM urunler;   -- 107.307692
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

### Koşullu sayma

```sql
SELECT COUNT(CASE WHEN unvan = 'Bay' THEN 1 END) AS bay FROM personel;   -- her veritabanında çalışır
SELECT SUM(unvan = 'Bay') AS bay FROM personel;                         -- MySQL kısayolu
```

MySQL'de bir şart **doğruysa 1, yanlışsa 0** değerini alır. Bu yüzden `SUM(şart)` şartı sağlayanları sayar.

### GROUP_CONCAT: metinleri yan yana birleştirme

```sql
SELECT kategori_id, GROUP_CONCAT(ad ORDER BY ad SEPARATOR ', ') AS urunler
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
```

### FULL OUTER JOIN: MySQL'de yok

MySQL'de `FULL OUTER JOIN` yoktur. `LEFT JOIN` ve `RIGHT JOIN` sonuçları `UNION` ile birleştirilir:

```sql
SELECT u.ad AS urun, k.ad AS kategori
FROM urunler u LEFT JOIN kategoriler k ON u.kategori_id = k.id
UNION
SELECT u.ad, k.ad
FROM urunler u RIGHT JOIN kategoriler k ON u.kategori_id = k.id;
```

### Üç tablo birleştirme

```sql
SELECT CONCAT(p.ad, ' ', p.soyad) AS personel, u.ad AS urun, s.adet, s.tarih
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
| `INTERSECT` | Sadece **iki sorguda da** olanlar (MySQL 8.0.31 ve sonrası) |
| `EXCEPT` | İlk sorguda olup **ikincide olmayanlar** (MySQL 8.0.31 ve sonrası) |

```sql
SELECT ad FROM personel UNION SELECT firma_adi FROM kargo;
SELECT id FROM kategoriler EXCEPT SELECT kategori_id FROM urunler;   -- 9 (Kırtasiye)
```

Kural: İki sorguda **sütun sayısı aynı** olmalı.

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

Eklenen satırın `id`'sini öğrenmek:

```sql
INSERT INTO tablo (a) VALUES ('yeni');
SELECT LAST_INSERT_ID();
```

### UPDATE

```sql
UPDATE kargo   SET telefon = '111111' WHERE telefon = '000000';
UPDATE urunler SET fiyat = fiyat + 5 WHERE id = 1;
UPDATE urunler SET fiyat = fiyat + 5, stok = stok - 1 WHERE id = 2;
UPDATE urunler SET fiyat = fiyat * 1.10 WHERE kategori_id = 3;   -- %10 zam
```

> ⚠️ **`WHERE` yazmayı unutursan tablodaki TÜM satırlar değişir!**
> Önce aynı `WHERE` ile `SELECT` çalıştır, hangi satırların değişeceğini gör.
> Workbench'te **Error 1175** alırsan [4.4 bölüme](#44-safe-updates-güvenli-güncelleme-modu) bak.

### DELETE ve TRUNCATE

```sql
DELETE FROM tablo WHERE a = 'yeni';   -- şarta uyanları siler
DELETE FROM tablo;                    -- tüm satırları siler, id kaldığı yerden devam eder
TRUNCATE TABLE tablo;                 -- tüm satırları hızlıca siler, id 1'den başlar
```

### DELETE, TRUNCATE, DROP farkı

| | `DELETE` | `TRUNCATE` | `DROP` |
|---|---|---|---|
| Ne siler? | Satırları | Tüm satırları | Tabloyu tamamen |
| `WHERE` kullanılır mı? | Evet | Hayır | Hayır |
| `AUTO_INCREMENT` sıfırlanır mı? | Hayır | Evet | Tablo yok olur |
| Hız | Yavaş | Çok hızlı | Çok hızlı |
| Geri alınabilir mi? (`ROLLBACK`) | Evet | Hayır | Hayır |

---

## 18. ALTER TABLE: tabloyu değiştirme

```sql
ALTER TABLE altertablo ADD COLUMN d VARCHAR(10);            -- sütun ekle (en sona)
ALTER TABLE altertablo ADD COLUMN x INT AFTER a;            -- a sütunundan sonraya ekle
ALTER TABLE altertablo MODIFY COLUMN a VARCHAR(10);         -- veri tipini değiştir
ALTER TABLE altertablo RENAME COLUMN d TO e;                -- sütun adını değiştir
ALTER TABLE altertablo CHANGE COLUMN e f VARCHAR(20);       -- adı ve tipi birlikte değiştir
ALTER TABLE altertablo ALTER COLUMN f SET DEFAULT 'yok';    -- varsayılan değer ver
ALTER TABLE altertablo DROP COLUMN f;                       -- sütunu sil
RENAME TABLE altertablo TO yeni_ad;                         -- tablo adını değiştir
```

| Komut | Ne zaman kullanılır? |
|---|---|
| `MODIFY COLUMN` | Sadece tipi veya kuralı (`NOT NULL` gibi) değişecekse |
| `RENAME COLUMN` | Sadece ad değişecekse |
| `CHANGE COLUMN` | Hem ad hem tip değişecekse |

> `MODIFY` ve `CHANGE` sütunu **baştan tanımlar**. Örneğin `NOT NULL` kuralını tekrar yazmazsan kural kalkar.

---

## 19. Kısıtlar (constraint)

| Kısıt | Ne yapar? | Örnek |
|---|---|---|
| `PRIMARY KEY` | Eşsiz ve boş olamaz | `id INT PRIMARY KEY` |
| `FOREIGN KEY` | Başka tablodaki değere bağlar | `FOREIGN KEY (k_id) REFERENCES kategoriler(id)` |
| `UNIQUE` | Aynı değer iki kez yazılamaz | `email VARCHAR(50) UNIQUE` |
| `CHECK` | Şarta uymayan değer yazılamaz | `CHECK (puan BETWEEN 0 AND 100)` |
| `DEFAULT` | Değer verilmezse bu kullanılır | `DEFAULT 0`, `DEFAULT (CURRENT_DATE)` |
| `NOT NULL` | Boş bırakılamaz | `ad VARCHAR(30) NOT NULL` |

> `CHECK` kısıtı MySQL **8.0.16**'dan itibaren çalışır. Daha eski sürümler `CHECK`'i yazarsın ama kontrol etmez.

```sql
CREATE TABLE checktablo (
    a INT CONSTRAINT chk_sutuna CHECK (a > 20)
);
INSERT INTO checktablo (a) VALUES (21);   -- çalışır
INSERT INTO checktablo (a) VALUES (15);   -- HATA: Check constraint 'chk_sutuna' is violated
```

### Sonradan ekleme ve kaldırma

MySQL'de kısıt türüne göre kaldırma komutu değişir:

```sql
ALTER TABLE checktablo ADD CONSTRAINT uq_sutuna UNIQUE (a);    -- ekle
ALTER TABLE checktablo DROP INDEX uq_sutuna;                   -- UNIQUE kaldır
ALTER TABLE checktablo DROP CHECK chk_sutuna;                  -- CHECK kaldır
ALTER TABLE urunler DROP FOREIGN KEY fk_urunler_kategori;      -- FOREIGN KEY kaldır
ALTER TABLE checktablo MODIFY COLUMN a INT NOT NULL;           -- NOT NULL ekle
```

### Fonksiyonlu DEFAULT

Varsayılan değer bir fonksiyon ise **parantez içinde** yazılır:

```sql
kayit DATE DEFAULT (CURRENT_DATE)
```

### Foreign Key seçenekleri

```sql
CREATE TABLE notlar (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    ogrenci_id  INT NOT NULL,
    puan        TINYINT CHECK (puan BETWEEN 0 AND 100),
    CONSTRAINT fk_notlar_ogrenci FOREIGN KEY (ogrenci_id)
        REFERENCES ogrenciler(id) ON DELETE CASCADE
);
```

| Seçenek | Ana kayıt silinince bağlı kayıtlara ne olur? |
|---|---|
| (hiçbir şey yazmamak) | Silme **hata verir** |
| `ON DELETE CASCADE` | Bağlı kayıtlar da **otomatik silinir** |
| `ON DELETE SET NULL` | Bağlı kayıtlardaki değer `NULL` yapılır |

### Varsa güncelle, yoksa ekle

```sql
-- No'su 102 olan öğrenci varsa sınıfını güncelle, yoksa ekle
INSERT INTO ogrenciler (no, ad, sinif) VALUES (102, 'Can', 12) AS yeni
ON DUPLICATE KEY UPDATE sinif = yeni.sinif;

-- Aynı kayıt varsa hata verme, atla
INSERT IGNORE INTO ogrenciler (no, ad, sinif) VALUES (101, 'Ali', 10);
```

`AS yeni`: Eklenmeye çalışılan satıra verilen ad. `yeni.sinif` ile değerine ulaşılır.

---

## 20. CASE ve IF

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

MySQL'de tek şart için kısa yazım: **`IF(şart, doğruysa, yanlışsa)`**

```sql
SELECT ad, IF(stok = 0, 'Tükendi', 'Var') AS durum FROM urunler;
```

---

## 21. NULL işlemleri

| Fonksiyon | Ne yapar? | Örnek | Sonuç |
|---|---|---|---|
| `IFNULL(a, b)` | `a` NULL ise `b`'yi döndürür | `IFNULL(NULL, 0)` | `0` |
| `COALESCE(a, b, c...)` | İlk NULL olmayanı döndürür | `COALESCE(NULL, NULL, 5)` | `5` |
| `NULLIF(a, b)` | `a = b` ise NULL döndürür | `NULLIF(0, 0)` | `NULL` |

```sql
SELECT u.ad, COALESCE(k.ad, 'Kategorisiz') AS kategori
FROM urunler u LEFT JOIN kategoriler k ON u.kategori_id = k.id;
```

> MySQL'de `SELECT` içinde sıfıra bölmek **hata vermez**, `NULL` döndürür (ve bir uyarı üretir).
> Diğer veritabanlarında hata verir. Alışkanlık olarak `NULLIF(sayi, 0)` kullan.

---

## 22. Tür dönüşümü

### CAST

```sql
SELECT CAST('42' AS SIGNED) + 8;      -- 50  (tam sayı için INT değil SIGNED yazılır)
SELECT CAST(25.99 AS SIGNED);         -- 26  (yuvarlar)
SELECT TRUNCATE(25.99, 0);            -- 25  (keser)
SELECT CAST(NOW() AS DATE);           -- sadece tarih
SELECT CAST(123 AS CHAR);             -- '123' (metin)
SELECT '42' + 8;                      -- 50  (MySQL metni kendisi sayıya çevirir)
```

`CAST` ile kullanılabilen tipler: `SIGNED`, `UNSIGNED`, `DECIMAL(p,s)`, `CHAR`, `DATE`, `DATETIME`, `TIME`.

### DATE_FORMAT: tarihi metne çevirme

```sql
SELECT DATE_FORMAT(NOW(), '%d.%m.%Y');          -- 15.03.2025
SELECT DATE_FORMAT(NOW(), '%d/%m/%Y %H:%i');    -- 15/03/2025 14:30
```

| Kod | Anlamı |
|---|---|
| `%d` | Gün (01-31) |
| `%m` | Ay (01-12) |
| `%Y` | Yıl (4 basamak) |
| `%H` | Saat (00-23) |
| `%i` | Dakika |
| `%s` | Saniye |
| `%M` | Ay adı |
| `%W` | Gün adı |

Ay ve gün adlarını Türkçe yazdırmak için:

```sql
SET lc_time_names = 'tr_TR';
SELECT DATE_FORMAT(NOW(), '%d %M %Y %W');      -- 15 Mart 2025 Cumartesi
```

### FORMAT: sayı biçimlendirme

```sql
SELECT FORMAT(1250.5, 2);              -- 1,250.50
SELECT FORMAT(1250.5, 2, 'tr_TR');     -- 1.250,50
```

### STR_TO_DATE: metni tarihe çevirme

```sql
SELECT STR_TO_DATE('15.03.2025', '%d.%m.%Y');   -- 2025-03-15
```

---

## 23. Tarih fonksiyonları

| Fonksiyon | Ne yapar? |
|---|---|
| `NOW()` | Şu anki tarih ve saat |
| `CURDATE()` | Bugünün tarihi |
| `CURTIME()` | Şu anki saat |
| `YEAR(t)`, `MONTH(t)`, `DAY(t)` | Yıl, ay, gün |
| `DAYNAME(t)`, `MONTHNAME(t)` | Gün adı, ay adı |
| `DATE_ADD(t, INTERVAL 30 DAY)` | Tarihe ekleme |
| `DATE_SUB(t, INTERVAL 1 MONTH)` | Tarihten çıkarma |
| `DATEDIFF(t1, t2)` | İki tarih arası gün (`t1 - t2`) |
| `TIMESTAMPDIFF(YEAR, t1, t2)` | İki tarih arası fark (yıl, ay, gün...) |
| `LAST_DAY(t)` | Ayın son günü |

```sql
SELECT DATE_ADD(CURDATE(), INTERVAL 30 DAY);     -- 30 gün sonra
SELECT CURDATE() + INTERVAL 7 DAY;               -- kısa yazım
SELECT DATEDIFF('2025-12-31', '2025-01-01');     -- 364
```

> ⚠️ `DATEDIFF`'te **büyük tarih önce** yazılır. MSSQL'deki `DATEDIFF`'in tersidir.

```sql
-- Yaşı 60'tan büyük olan veya unvanı Bay olan personel (tam yaş)
SELECT ad, soyad, TIMESTAMPDIFF(YEAR, dogum_tarihi, CURDATE()) AS yas
FROM personel
WHERE unvan = 'Bay' OR TIMESTAMPDIFF(YEAR, dogum_tarihi, CURDATE()) > 60;
```

Aylık rapor:

```sql
SELECT MONTH(tarih) AS ay, SUM(adet) AS toplam_adet
FROM siparisler
GROUP BY MONTH(tarih)
ORDER BY ay;
```

---

## 24. Metin ve matematik fonksiyonları

### Metin

| Fonksiyon | Örnek | Sonuç |
|---|---|---|
| `CHAR_LENGTH` | `CHAR_LENGTH('Çay')` | `3` |
| `LENGTH` | `LENGTH('Çay')` | `4` (byte sayar!) |
| `UPPER` / `LOWER` | `UPPER('deniz')` | `DENIZ` |
| `LEFT` / `RIGHT` | `LEFT('Denizcilik', 5)` | `Deniz` |
| `SUBSTRING` | `SUBSTRING('Denizcilik', 6, 5)` | `cilik` |
| `TRIM` | `TRIM('  a  ')` | `a` |
| `REPLACE` | `REPLACE('deneme', 'e', 'a')` | `danama` |
| `LOCATE` | `LOCATE('z', 'Deniz')` | `5` |
| `REVERSE` | `REVERSE('kitap')` | `patik` |
| `REPEAT` | `REPEAT('*', 3)` | `***` |
| `LPAD` | `LPAD('7', 3, '0')` | `007` |

> Türkçe karakterler birden çok byte yer kaplar. Karakter sayısı için **`CHAR_LENGTH`** kullan, `LENGTH` değil.

### Matematik

| Fonksiyon | Örnek | Sonuç |
|---|---|---|
| `ROUND` | `ROUND(123.456, 2)` | `123.46` |
| `CEIL` | `CEIL(4.1)` | `5` |
| `FLOOR` | `FLOOR(4.9)` | `4` |
| `TRUNCATE` | `TRUNCATE(4.99, 1)` | `4.9` |
| `ABS` | `ABS(-7)` | `7` |
| `POW` | `POW(2, 10)` | `1024` |
| `SQRT` | `SQRT(144)` | `12` |
| `%` veya `MOD` | `17 % 5` | `2` |
| `RAND` | `RAND()` | 0 - 1 arası rastgele |

> MySQL'de bölme farklıdır: `7 / 2` → `3.5000` (ondalıklı). Tam sayı bölmesi için `7 DIV 2` → `3`.

---

## 25. Pencere fonksiyonları ve CTE

> Pencere fonksiyonları ve CTE, **MySQL 8.0** ile geldi. MySQL 5.7'de çalışmaz.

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

- Navigator'da **magazadb > Views** altında görünür.
- Silmek: `DROP VIEW v_urun_kategori;`

---

## 27. INDEX

**Index**, aramayı hızlandırır. Kitabın sonundaki dizin gibidir.

```sql
CREATE INDEX idx_personel_soyad ON personel (soyad);
CREATE UNIQUE INDEX ux_kargo_firma ON kargo (firma_adi);
DROP INDEX idx_personel_soyad ON personel;
SHOW INDEX FROM kargo;
```

- `PRIMARY KEY`, `UNIQUE` ve `FOREIGN KEY` olan sütunlarda MySQL otomatik index oluşturur.
- Sorgunun index kullanıp kullanmadığını görmek için başına `EXPLAIN` yaz:

```sql
EXPLAIN SELECT * FROM kargo WHERE firma_adi = 'Hızlı Kargo';
```

Sonuçtaki `key` sütununda index adı yazıyorsa index kullanılmıştır. `type` sütunu `ALL` ise tablonun tamamı okunmuştur.

---

## 28. Değişkenler

MySQL'de `@` ile başlayan değişkenler **oturum boyunca** yaşar. Bağlantıyı kapatınca silinir.

```sql
SET @kdv = 0.20;
SELECT ad, fiyat, fiyat * (1 + @kdv) AS kdvli FROM urunler;

SELECT MAX(fiyat) INTO @en_pahali FROM urunler;   -- sorgu sonucunu değişkene ata
SELECT @en_pahali;

SET @kategori = (SELECT id FROM kategoriler WHERE ad = 'İçecek');
SELECT * FROM urunler WHERE kategori_id = @kategori;
```

> `IF`, `WHILE` gibi yapılar ve `DECLARE` ile tanımlanan değişkenler sadece **prosedür ve fonksiyon içinde** kullanılabilir. Bir sonraki bölüme bak.

---

## 29. Stored Procedure ve DELIMITER

### DELIMITER nedir?

MySQL, `;` görünce komutun bittiğini düşünür. Ama prosedürün **içinde** de `;` vardır.
Bu yüzden prosedürü yazarken bitiş işaretini geçici olarak başka bir şey yaparız (genelde `//`):

```sql
DELIMITER //          -- artık komutlar // ile bitiyor

CREATE PROCEDURE kategori_urunleri(IN p_kategori_id INT)
BEGIN
    SELECT ad, fiyat, stok FROM urunler WHERE kategori_id = p_kategori_id;   -- bu ; komutu bitirmez
END //                -- prosedür burada bitti

DELIMITER ;           -- bitiş işaretini tekrar ; yap

CALL kategori_urunleri(1);
```

### IN ve OUT parametreleri

| Tür | Anlamı |
|---|---|
| `IN` | Prosedüre değer **gönderilir** (varsayılan) |
| `OUT` | Prosedür dışarıya değer **döndürür** |
| `INOUT` | İkisi birden |

```sql
DELIMITER //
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
DELIMITER ;

CALL urun_ekle('Kalem', 10, 9, 500, @yeni_id);
SELECT @yeni_id;               -- eklenen ürünün id'si
```

> MySQL prosedürlerinde parametreye **varsayılan değer verilemez**. Her parametre çağırırken yazılmalıdır. Boş geçmek için `NULL` yaz.

### Değişken, IF ve WHILE

```sql
DELIMITER //
CREATE PROCEDURE ornek_program()
BEGIN
    DECLARE v_biten INT;                      -- değişken tanımı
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
    SELECT v_metin AS sayac;                  -- 1 2 3 4 5
END //
DELIMITER ;

CALL ornek_program();
```

| Parça | Anlamı |
|---|---|
| `DECLARE v INT DEFAULT 1;` | Değişken tanımı. `BEGIN`'den hemen sonra yazılmalı |
| `SET v = 5;` | Değer atama |
| `SELECT ... INTO v` | Sorgu sonucunu değişkene atama |
| `IF ... THEN ... ELSEIF ... ELSE ... END IF;` | Şart |
| `WHILE ... DO ... END WHILE;` | Döngü |

- Navigator'da **Stored Procedures** altında görünür.
- MySQL'de `CREATE OR REPLACE PROCEDURE` **yoktur**. Değiştirmek için önce sil: `DROP PROCEDURE IF EXISTS kategori_urunleri;`
- Workbench'te prosedüre sağ tık > **Alter Stored Procedure...** ile de düzenleyebilirsin.

---

## 30. Fonksiyon (Function)

Fonksiyon bir **değer döndürür** ve `SELECT` içinde kullanılır.

```sql
DELIMITER //
CREATE FUNCTION kdvli_fiyat(p_fiyat DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN ROUND(p_fiyat * 1.20, 2);
END //
DELIMITER ;

SELECT ad, fiyat, kdvli_fiyat(fiyat) AS kdvli FROM urunler;
```

Tablodan okuyan fonksiyon:

```sql
DELIMITER //
CREATE FUNCTION stok_durumu(p_urun_id INT)
RETURNS VARCHAR(20)
READS SQL DATA
BEGIN
    DECLARE v_stok INT;
    SELECT stok INTO v_stok FROM urunler WHERE id = p_urun_id;
    IF v_stok IS NULL THEN RETURN 'Ürün bulunamadı';
    ELSEIF v_stok = 0 THEN RETURN 'Tükendi';
    ELSEIF v_stok < 30 THEN RETURN 'Azaldı';
    ELSE RETURN 'Yeterli';
    END IF;
END //
DELIMITER ;

SELECT ad, stok, stok_durumu(id) AS durum FROM urunler;
```

> ⚠️ MySQL fonksiyonlarına şu kelimelerden biri yazılmalıdır, yoksa **Error 1418** alırsın:
> - `DETERMINISTIC`: Aynı girdi her zaman aynı sonucu verir (hesaplama fonksiyonları).
> - `READS SQL DATA`: Tablodan veri okur.

- MySQL'de tablo döndüren fonksiyon **yoktur**. Tablo döndürmek için prosedür kullanılır.
- Silmek: `DROP FUNCTION kdvli_fiyat;`

| | Stored Procedure | Function |
|---|---|---|
| Çağırma | `CALL ad(...)` | `SELECT ad(...)` |
| `SELECT` içinde kullanılır mı? | Hayır | Evet |
| Tablo (sonuç kümesi) döndürür mü? | Evet | Hayır, tek değer |
| Veri değiştirebilir mi? | Evet | Önerilmez |

---

## 31. Transaction ve hata yakalama

<p align="center">
  <img src="../00-Temel-Kavramlar/gorseller/transaction.svg" alt="Transaction" width="900">
</p>

MySQL'de her komut normalde **kendiliğinden kalıcı** olur (autocommit).
Birkaç komutu birlikte yönetmek için `START TRANSACTION` kullanılır.

```sql
START TRANSACTION;
    UPDATE urunler SET fiyat = 0;     -- tüm fiyatlar 0 oldu
    SELECT ad, fiyat FROM urunler;    -- 0 görünür
ROLLBACK;                             -- geri alındı
SELECT ad, fiyat FROM urunler;        -- eski fiyatlar geri geldi
```

`ROLLBACK` yerine `COMMIT` yazsaydık değişiklik kalıcı olurdu.

> ⚠️ **Geri alınamayan komutlar:** `CREATE TABLE`, `DROP TABLE`, `ALTER TABLE`, `TRUNCATE` gibi yapı komutları
> çalıştığı anda transaction'ı kendiliğinden **COMMIT** eder. Bunlar `ROLLBACK` ile geri alınamaz.

### Hata yakalama: HANDLER

Hata yakalama sadece prosedür içinde yapılabilir:

```sql
DELIMITER //
CREATE PROCEDURE satis_yap(IN p_personel_id INT, IN p_urun_id INT, IN p_adet INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION      -- hata olursa bu blok çalışır
    BEGIN
        GET DIAGNOSTICS CONDITION 1 @hata = MESSAGE_TEXT;   -- hata mesajını al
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

CALL satis_yap(1, 8, 1000);   -- stok yetmez → CHECK hatası → her şey geri alınır
```

Ne oldu?
1. Sipariş eklendi.
2. Stok güncellenirken `CHECK (stok >= 0)` kuralı bozuldu.
3. `HANDLER` devreye girdi ve `ROLLBACK` yaptı.
4. Sonuç: Sipariş de **eklenmedi**.

---

## 32. Trigger

**Trigger**, tabloya `INSERT`, `UPDATE` veya `DELETE` yapılınca **kendiliğinden** çalışan koddur.

```sql
DELIMITER //
CREATE TRIGGER trg_siparis_stok_dus
AFTER INSERT ON siparisler
FOR EACH ROW
BEGIN
    UPDATE urunler SET stok = stok - NEW.adet WHERE id = NEW.urun_id;
END //
DELIMITER ;
```

Dene:

```sql
SELECT ad, stok FROM urunler WHERE id = 1;    -- 100
INSERT INTO siparisler (personel_id, urun_id, adet, tarih) VALUES (2, 1, 5, CURDATE());
SELECT ad, stok FROM urunler WHERE id = 1;    -- 95
```

| Değişken | İçinde ne var? |
|---|---|
| `NEW` | Eklenen satır. `UPDATE`'te satırın **yeni** hali |
| `OLD` | Silinen satır. `UPDATE`'te satırın **eski** hali |

| Zaman | Ne zaman çalışır? |
|---|---|
| `BEFORE` | İşlemden **önce**. `NEW` değerleri değiştirilebilir |
| `AFTER` | İşlemden **sonra** |

- `SHOW TRIGGERS;` ile tüm trigger'ları görebilirsin.
- Workbench'te tabloya sağ tık > **Alter Table...** > **Triggers** sekmesinde de görünür.
- Silmek: `DROP TRIGGER trg_siparis_stok_dus;`

---

## 33. Kullanıcı ve yetki

MySQL'de kullanıcı, **kullanıcı adı + nereden bağlanacağı** ile tanımlanır: `'ad'@'host'`

| Yazım | Anlamı |
|---|---|
| `'ogrenci'@'localhost'` | Sadece bu bilgisayardan bağlanabilir |
| `'ogrenci'@'%'` | Her yerden bağlanabilir |
| `'ogrenci'@'192.168.1.%'` | Sadece yerel ağdan bağlanabilir |

### Arayüzle

**Navigator > Administration** sekmesi > **Users and Privileges** > **Add Account**.

- **Login** sekmesi: Kullanıcı adı, `Limit to Hosts Matching` (genelde `localhost`) ve şifre.
- **Schema Privileges** sekmesi: **Add Entry...** ile veritabanını seç, yetkileri işaretle.
- **Apply**.

### SQL ile

```sql
CREATE USER 'ogrenci'@'localhost' IDENTIFIED BY 'Guclu.Sifre123';

GRANT SELECT ON magazadb.urunler TO 'ogrenci'@'localhost';           -- sadece urunler'i okuyabilir
GRANT SELECT ON magazadb.* TO 'ogrenci'@'localhost';                 -- tüm tabloları okuyabilir
GRANT INSERT, UPDATE ON magazadb.urunler TO 'ogrenci'@'localhost';
REVOKE INSERT, UPDATE ON magazadb.urunler FROM 'ogrenci'@'localhost';
GRANT ALL PRIVILEGES ON magazadb.* TO 'ogrenci'@'localhost';         -- her şey

SHOW GRANTS FOR 'ogrenci'@'localhost';                               -- yetkileri göster
ALTER USER 'ogrenci'@'localhost' IDENTIFIED BY 'Yeni.Sifre456';      -- şifre değiştir
DROP USER 'ogrenci'@'localhost';                                     -- kullanıcıyı sil
```

`magazadb.*`: magazadb'deki **tüm** tablolar. `*.*`: **tüm** veritabanlarındaki tüm tablolar.

---

## 34. Yedekleme ve geri yükleme

### Arayüzle (Workbench)

**Yedek alma:**
1. Üst menüden **Server > Data Export**.
2. Soldaki listeden `magazadb`'yi işaretle.
3. **Export Options**: **Export to Self-Contained File** seç, dosya yolunu belirle.
4. Prosedür ve trigger'ları da almak için **Dump Stored Procedures and Functions** ve **Dump Triggers** işaretle.
5. **Start Export**.

**Geri yükleme:**
1. **Server > Data Import**.
2. **Import from Self-Contained File** seç, dosyayı bul.
3. **Default Target Schema**: Hedef veritabanını seç veya **New...** ile oluştur.
4. **Start Import**.

### Komut satırıyla

Komut İstemi'nde (cmd) çalıştırılır:

```
cd "C:\Program Files\MySQL\MySQL Server 8.0\bin"

mysqldump -u root -p magazadb > C:\Yedek\magazadb.sql                      (yedek al)
mysqldump -u root -p --routines --triggers magazadb > C:\Yedek\magazadb.sql  (prosedürlerle birlikte)
mysql -u root -p magazadb < C:\Yedek\magazadb.sql                          (geri yükle)
```

`-p` yazınca şifre sorulur. Geri yüklemeden önce hedef veritabanı oluşturulmuş olmalıdır.

---

## 35. Komut satırı: MySQL Command Line Client

**MySQL 8.0 Command Line Client**'ı aç ve `root` şifresini yaz.

> Bazı kurulumlarda bu program Başlat menüsünde çıkmaz. O zaman masaüstüne kısayol oluşturabilirsin:
> Masaüstüne sağ tık > **Yeni > Kısayol** > konum olarak şunu yaz, adını `MySQL 8.0 Command Line Client` koy:
> ```
> "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p
> ```

<p align="center">
  <img src="gorseller/mysql-komut-satiri.svg" alt="MySQL Command Line Client" width="900">
</p>

Komut İstemi'nden bağlanmak için:

```
cd "C:\Program Files\MySQL\MySQL Server 8.0\bin"
mysql -u root -p
mysql -u root -p magazadb          (doğrudan veritabanına bağlan)
```

### En çok kullanılan komutlar

| Komut | Ne yapar? |
|---|---|
| `SHOW DATABASES;` | Veritabanlarını listeler |
| `USE magazadb;` | Veritabanını seçer |
| `SHOW TABLES;` | Tabloları listeler |
| `DESCRIBE urunler;` | Tablonun yapısını gösterir |
| `SHOW CREATE TABLE urunler\G` | Tablonun kodunu gösterir (`\G` satırları alt alta yazar) |
| `SELECT DATABASE();` | Hangi veritabanındayım? |
| `SOURCE C:/yol/dosya.sql` | Dosyadaki komutları çalıştırır |
| `\c` | Yazmakta olduğun komutu iptal eder |
| `exit` veya `\q` | Çıkış |

**Kurallar:**
- Her komut `;` ile biter. `;` yazmazsan `->` görünür, MySQL komutun devam ettiğini düşünür.
- Satır sonuna `;` yerine `\G` yazarsan sonuç sütunlar yerine alt alta gösterilir.
- `SOURCE` komutunda dosya yolunu `/` ile yaz: `C:/Users/...`

---

## 36. Sık karşılaşılan hatalar

| Hata | Sebebi | Çözümü |
|---|---|---|
| `Error 2003: Can't connect to MySQL server on 'localhost:3306'` | Servis çalışmıyor | `services.msc` > `MySQL80` > Başlat |
| `Error 1045: Access denied for user 'root'@'localhost'` | Şifre yanlış | Kurulumdaki şifreyi gir. Unuttuysan aşağıya bak |
| `Error 1046: No database selected` | Veritabanı seçilmemiş | `USE magazadb;` veya Navigator'da çift tıkla |
| `Error 1146: Table 'magazadb.xyz' doesn't exist` | Tablo adı yanlış veya yanlış veritabanı | `SHOW TABLES;` ile kontrol et |
| `Error 1054: Unknown column 'xyz'` | Sütun adı yanlış | `DESCRIBE tablo;` ile kontrol et |
| `Error 1064: You have an error in your SQL syntax ... near '...'` | Yazım hatası | `near` yazan kısmın **hemen öncesine** bak. Virgül, tırnak, parantez eksik olabilir |
| `Error 1175: You are using safe update mode` | Safe Updates açık | [4.4 bölüm](#44-safe-updates-güvenli-güncelleme-modu) |
| `Error 1062: Duplicate entry '...' for key` | Aynı değer zaten var | Farklı değer yaz veya `ON DUPLICATE KEY UPDATE` kullan |
| `Error 1452: Cannot add or update a child row: a foreign key constraint fails` | Olmayan bir id'ye bağlamaya çalıştın | Önce ana tabloya kaydı ekle |
| `Error 1451: Cannot delete or update a parent row` | Silinen kayda bağlı kayıtlar var | Önce bağlı kayıtları sil veya `ON DELETE CASCADE` kullan |
| `Error 3819: Check constraint '...' is violated` | Değer `CHECK` kuralına uymuyor | Değeri kurala uygun yaz |
| `Error 1055: ... isn't in GROUP BY` / `only_full_group_by` | `GROUP BY` kuralı | Sütunu `GROUP BY`'a ekle veya toplama fonksiyonuna al |
| `Error 1418: This function has none of DETERMINISTIC, NO SQL, or READS SQL DATA` | Fonksiyon türü yazılmamış | `DETERMINISTIC` veya `READS SQL DATA` ekle |
| `Error 1366: Incorrect string value` | Türkçe karakter, karakter seti uyumsuz | Tabloyu `utf8mb4` ile oluştur |
| `Error 1822 / 3780: Failed to add the foreign key constraint` | İki sütunun tipi farklı (`INT` - `BIGINT` gibi) | İki sütunu aynı tipte yap |
| `Error 1205: Lock wait timeout exceeded` | Başka bir yerde açık kalmış transaction var | O sekmede `COMMIT;` veya `ROLLBACK;` çalıştır |
| `'mysql' is not recognized as an internal or external command` | mysql PATH'te değil | **MySQL 8.0 Command Line Client** kısayolunu kullan veya `bin` klasörüne `cd` ile geç |

### root şifresini unuttum

1. `services.msc` > `MySQL80` > **Durdur**.
2. `C:\mysql-init.txt` adında bir dosya oluştur, içine şunu yaz:
   ```sql
   ALTER USER 'root'@'localhost' IDENTIFIED BY 'YeniSifre';
   ```
3. Komut İstemi'ni **yönetici olarak** aç ve şunu çalıştır:
   ```
   cd "C:\Program Files\MySQL\MySQL Server 8.0\bin"
   mysqld --defaults-file="C:\ProgramData\MySQL\MySQL Server 8.0\my.ini" --init-file=C:\\mysql-init.txt --console
   ```
4. Ekranda `ready for connections` yazınca `Ctrl + C` ile kapat.
5. `services.msc` > `MySQL80` > **Başlat**. Yeni şifreyle bağlan.
6. `C:\mysql-init.txt` dosyasını **sil**.

---

## 37. Alıştırmalar

Önce kendin dene, sonra cevaba bak. Tüm sorular `magazadb` üzerindedir.

**1.** Fiyatı 50 ile 200 arasında olan ürünlerin adını ve fiyatını, fiyata göre azalan sırada listele.

<details><summary>Cevap</summary>

```sql
SELECT ad, fiyat FROM urunler WHERE fiyat BETWEEN 50 AND 200 ORDER BY fiyat DESC;
```
</details>

**2.** Personelin adını ve soyadını "Yılmaz, Ahmet" biçiminde tek sütunda listele.

<details><summary>Cevap</summary>

```sql
SELECT CONCAT(soyad, ', ', ad) AS isim FROM personel;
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
SELECT ad, soyad, TIMESTAMPDIFF(YEAR, dogum_tarihi, CURDATE()) AS yas FROM personel;
```
</details>

**6.** Personel tablosuna kendini ekle, eklenen id'yi göster, sonra kendini sil.

<details><summary>Cevap</summary>

```sql
INSERT INTO personel (ad, soyad, unvan, dogum_tarihi, maas)
VALUES ('Adın', 'Soyadın', 'Bay', '2000-01-01', 30000);

SELECT LAST_INSERT_ID();

DELETE FROM personel WHERE id = LAST_INSERT_ID();
```
</details>

**7.** Ortalama maaşın altında maaş alan personeli listele.

<details><summary>Cevap</summary>

```sql
SELECT ad, soyad, maas FROM personel
WHERE maas < (SELECT AVG(maas) FROM personel);
```
</details>

**8.** Her kategorideki ürünlerin adlarını tek satırda, virgülle ayrılmış olarak listele.

<details><summary>Cevap</summary>

```sql
SELECT k.ad, GROUP_CONCAT(u.ad ORDER BY u.ad SEPARATOR ', ') AS urunler
FROM kategoriler k
JOIN urunler u ON u.kategori_id = k.id
GROUP BY k.ad;
```
</details>

**9.** Bir personel id'si alan ve o personelin siparişlerini (ürün adı, adet, tarih) listeleyen `personel_siparisleri` adında bir prosedür yaz.

<details><summary>Cevap</summary>

```sql
DELIMITER //
CREATE PROCEDURE personel_siparisleri(IN p_personel_id INT)
BEGIN
    SELECT u.ad AS urun, s.adet, s.tarih
    FROM siparisler s
    JOIN urunler u ON u.id = s.urun_id
    WHERE s.personel_id = p_personel_id
    ORDER BY s.tarih;
END //
DELIMITER ;

CALL personel_siparisleri(1);
```
</details>

**10.** `musteriler` adında bir tablo oluştur: `id` (otomatik artan), `ad` (boş olamaz), `email` (tekrar edemez), `cinsiyet` (sadece 'E' veya 'K'), `kayit_tarihi` (varsayılan bugün).

<details><summary>Cevap</summary>

```sql
CREATE TABLE musteriler (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    ad            VARCHAR(50) NOT NULL,
    email         VARCHAR(100) UNIQUE,
    cinsiyet      ENUM('E', 'K'),
    kayit_tarihi  DATE DEFAULT (CURRENT_DATE)
);
```
</details>

---

## 38. Hızlı başvuru tablosu

| İş | Kod |
|---|---|
| Veritabanı oluştur / seç | `CREATE DATABASE ad;` / `USE ad;` |
| Veritabanları / tablolar | `SHOW DATABASES;` / `SHOW TABLES;` |
| Tablo oluştur | `CREATE TABLE t (id INT AUTO_INCREMENT PRIMARY KEY, ad VARCHAR(50));` |
| Tablo yapısı | `DESCRIBE t;` |
| Tablo sil | `DROP TABLE IF EXISTS t;` |
| Sütun ekle / sil | `ALTER TABLE t ADD COLUMN s INT;` / `ALTER TABLE t DROP COLUMN s;` |
| Tip değiştir | `ALTER TABLE t MODIFY COLUMN s VARCHAR(100);` |
| Ad değiştir | `ALTER TABLE t RENAME COLUMN eski TO yeni;` |
| Ekle | `INSERT INTO t (a, b) VALUES (1, 'x');` |
| Son eklenen id | `SELECT LAST_INSERT_ID();` |
| Oku | `SELECT a, b FROM t WHERE ... ORDER BY ...;` |
| Güncelle | `UPDATE t SET a = 1 WHERE id = 5;` |
| Sil | `DELETE FROM t WHERE id = 5;` |
| Boşalt | `TRUNCATE TABLE t;` |
| İlk n satır / sayfalama | `LIMIT 10` / `LIMIT 20, 10` |
| Birleştir | `SELECT ... FROM a JOIN b ON a.id = b.a_id;` |
| Grupla | `SELECT s, COUNT(*) FROM t GROUP BY s HAVING COUNT(*) > 1;` |
| Grup metinlerini birleştir | `GROUP_CONCAT(ad SEPARATOR ', ')` |
| NULL yerine | `IFNULL(s, 0)` / `COALESCE(s, 0)` |
| Kısa şart | `IF(stok = 0, 'Yok', 'Var')` |
| Şimdi / bugün | `NOW()` / `CURDATE()` |
| Tarih ekle | `DATE_ADD(CURDATE(), INTERVAL 7 DAY)` |
| Yaş | `TIMESTAMPDIFF(YEAR, dogum_tarihi, CURDATE())` |
| Metin birleştir | `CONCAT(ad, ' ', soyad)` |
| Tür çevir | `CAST(s AS SIGNED)` / `DATE_FORMAT(tarih, '%d.%m.%Y')` |
| Varsa güncelle yoksa ekle | `INSERT ... AS yeni ON DUPLICATE KEY UPDATE s = yeni.s;` |
| Prosedür | `DELIMITER //` ... `END //` `DELIMITER ;` → `CALL ad();` |

---

**Önceki konu:** [02 - PostgreSQL](../02-PostgreSQL/README.md) · **Ana sayfa:** [README](../README.md)
