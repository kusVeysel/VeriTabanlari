# 00 - Temel Kavramlar

Bu bölüm üç veritabanı için de ortaktır. MSSQL, PostgreSQL veya MySQL'e başlamadan önce burayı oku.
Burada kod yazmayı değil, **mantığı** öğreneceksin.

## İçindekiler

1. [Veri ve veritabanı nedir?](#1-veri-ve-veritabanı-nedir)
2. [Veritabanı yönetim sistemi (DBMS) nedir?](#2-veritabanı-yönetim-sistemi-dbms-nedir)
3. [Sunucu ve istemci](#3-sunucu-ve-istemci)
4. [Tablo, satır, sütun](#4-tablo-satır-sütun)
5. [Veri tipleri](#5-veri-tipleri)
6. [NULL nedir?](#6-null-nedir)
7. [Anahtarlar: Primary Key ve Foreign Key](#7-anahtarlar-primary-key-ve-foreign-key)
8. [İlişki türleri](#8-ilişki-türleri)
9. [SQL nedir?](#9-sql-nedir)
10. [SQL komut grupları](#10-sql-komut-grupları)
11. [SQL yazım kuralları](#11-sql-yazım-kuralları)
12. [Bir SELECT sorgusu nasıl çalışır?](#12-bir-select-sorgusu-nasıl-çalışır)
13. [GROUP BY mantığı](#13-group-by-mantığı)
14. [JOIN mantığı](#14-join-mantığı)
15. [Transaction mantığı](#15-transaction-mantığı)
16. [Normalizasyon (tabloları doğru bölmek)](#16-normalizasyon-tabloları-doğru-bölmek)
17. [Örnek veritabanı: MagazaDB](#17-örnek-veritabanı-magazadb)
18. [Üç veritabanı arasındaki farklar](#18-üç-veritabanı-arasındaki-farklar)
19. [Sözlük](#19-sözlük)

---

## 1. Veri ve veritabanı nedir?

**Veri**, kaydetmek istediğimiz her bilgidir. Bir öğrencinin adı, bir ürünün fiyatı, bir siparişin tarihi birer veridir.

**Veritabanı**, bu verilerin düzenli şekilde saklandığı yerdir.

Neden Excel yerine veritabanı kullanırız?

| Excel | Veritabanı |
|---|---|
| Birkaç bin satırda yavaşlar | Milyonlarca satırla rahat çalışır |
| Aynı anda tek kişi düzenler | Aynı anda binlerce kişi kullanabilir |
| Yanlış veri girmek kolaydır | Kurallar koyarak yanlış veriyi engeller |
| Programlar zor bağlanır | C#, Python, web siteleri kolayca bağlanır |
| Yetki ayarı zayıftır | Kim neyi görebilir, ayrı ayrı ayarlanır |

---

## 2. Veritabanı yönetim sistemi (DBMS) nedir?

Veritabanını yöneten programa **DBMS** (Database Management System) denir.
Verileri kaydeder, arar, değiştirir ve korur.

Bu derste üç DBMS öğreneceğiz:

| DBMS | Üretici | Ücret | Yönetim programı |
|---|---|---|---|
| **MSSQL** (SQL Server) | Microsoft | Express ve Developer sürümü ücretsiz | SSMS |
| **PostgreSQL** | Açık kaynak topluluk | Tamamen ücretsiz | pgAdmin 4, psql |
| **MySQL** | Oracle | Community sürümü ücretsiz | MySQL Workbench |

Üçü de **ilişkisel** veritabanıdır. Yani veriler birbirine bağlı tablolarda tutulur.
Üçü de **SQL** dilini kullanır. Bir tanesini öğrenen, diğerlerini çok kısa sürede öğrenir.

---

## 3. Sunucu ve istemci

<p align="center">
  <img src="gorseller/sunucu-istemci.svg" alt="Sunucu ve istemci" width="900">
</p>

- **Sunucu (server):** Bilgisayarda arka planda çalışan veritabanı servisidir. Verileri o tutar.
  Kurulumdan sonra Windows açılınca kendiliğinden başlar.
- **İstemci (client):** Sunucuya bağlanıp sorgu gönderen programdır.
  SSMS, pgAdmin, Workbench birer istemcidir. Senin yazdığın C# programı da bir istemcidir.

Bir sunucuya bağlanmak için şu bilgiler gerekir:

| Bilgi | Ne demek? | Örnek |
|---|---|---|
| Sunucu adresi (host) | Sunucunun bulunduğu bilgisayar | `localhost` (kendi bilgisayarın) |
| Port | Sunucunun kapı numarası | MSSQL: 1433, PostgreSQL: 5432, MySQL: 3306 |
| Kullanıcı adı | Kim bağlanıyor? | `sa`, `postgres`, `root` |
| Şifre | Kurulumda belirlediğin şifre | |
| Veritabanı | Hangi veritabanı ile çalışılacak? | `MagazaDB` |

> `localhost` ve `127.0.0.1` aynı şeydir: "bu bilgisayar" demektir.

---

## 4. Tablo, satır, sütun

Veritabanındaki veriler **tablolarda** durur. Tablo, Excel sayfasına benzer.

<p align="center">
  <img src="gorseller/tablo-yapisi.svg" alt="Tablo yapısı" width="900">
</p>

| Kavram | Diğer adı | Anlamı |
|---|---|---|
| **Tablo** (table) | | Aynı türden kayıtların listesi. Örnek: `personel` |
| **Sütun** (column) | alan, field | Bilginin türü. Örnek: `ad`, `soyad` |
| **Satır** (row) | kayıt, record | Tek bir kaydın tüm bilgileri. Örnek: Ahmet Yılmaz'ın bilgileri |
| **Hücre** (cell) | değer | Bir satır ile bir sütunun kesiştiği tek bilgi |

Tablo isimlendirme önerileri:

- Küçük harf ve Türkçe karaktersiz isim kullan: `urunler`, `siparis_detay`
- Boşluk kullanma. Gerekirse alt çizgi kullan: `dogum_tarihi`
- Tablo adını çoğul ver: `urunler`. Sütun adını tekil ver: `fiyat`

---

## 5. Veri tipleri

Her sütunun bir **veri tipi** vardır. Veri tipi, o sütuna ne tür bilgi yazılacağını belirler.
Sayı sütununa yazı yazamazsın. Bu sayede yanlış veri girilmez.

| Ne saklanacak? | MSSQL | PostgreSQL | MySQL |
|---|---|---|---|
| Tam sayı | `INT` | `INTEGER` / `INT` | `INT` |
| Büyük tam sayı | `BIGINT` | `BIGINT` | `BIGINT` |
| Ondalıklı sayı (para) | `DECIMAL(10,2)` | `NUMERIC(10,2)` | `DECIMAL(10,2)` |
| Kısa metin | `NVARCHAR(50)` | `VARCHAR(50)` | `VARCHAR(50)` |
| Uzun metin | `NVARCHAR(MAX)` | `TEXT` | `TEXT` |
| Tarih | `DATE` | `DATE` | `DATE` |
| Tarih ve saat | `DATETIME2` | `TIMESTAMP` | `DATETIME` |
| Doğru / yanlış | `BIT` (1/0) | `BOOLEAN` | `BOOLEAN` (aslında 1/0) |

`DECIMAL(10,2)` ne demek? Toplam 10 basamak, bunun 2'si virgülden sonra. En büyük değer: `99999999.99`

`VARCHAR(50)` ne demek? En fazla 50 karakterlik metin.

---

## 6. NULL nedir?

`NULL`, **"değer yok / bilinmiyor"** demektir.

- `NULL` sıfır değildir.
- `NULL` boş metin (`''`) değildir.
- `NULL` ile yapılan her hesap `NULL` olur: `5 + NULL = NULL`
- `NULL` kontrolü `= NULL` ile yapılmaz, `IS NULL` ile yapılır.

```sql
-- YANLIŞ: hiçbir satır gelmez
SELECT * FROM urunler WHERE kategori_id = NULL;

-- DOĞRU
SELECT * FROM urunler WHERE kategori_id IS NULL;
```

Bir sütunun boş bırakılmasını istemiyorsan, o sütuna `NOT NULL` kuralı koyarsın.

---

## 7. Anahtarlar: Primary Key ve Foreign Key

### Primary Key (Birincil anahtar - PK)

Her satırı **tek başına tanıtan** sütundur. Bir insanın TC kimlik numarası gibidir.

- Değeri her satırda **farklı** olmalıdır.
- **Boş (NULL) olamaz.**
- Genellikle `id` adında, otomatik artan bir sayı kullanılır: 1, 2, 3...

Otomatik artan sayı her veritabanında farklı yazılır:

| MSSQL | PostgreSQL | MySQL |
|---|---|---|
| `id INT IDENTITY(1,1) PRIMARY KEY` | `id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY` | `id INT AUTO_INCREMENT PRIMARY KEY` |

### Foreign Key (Yabancı anahtar - FK)

Bir tablodaki sütunun, **başka bir tablonun Primary Key'ine** bağlanmasıdır.

<p align="center">
  <img src="gorseller/iliski-pk-fk.svg" alt="PK ve FK ilişkisi" width="900">
</p>

Foreign Key şunları sağlar:

- `urunler` tablosuna, `kategoriler` tablosunda **olmayan** bir kategori numarası yazılamaz.
- İçinde ürün olan bir kategori yanlışlıkla silinemez.

Buna **veri bütünlüğü** denir.

---

## 8. İlişki türleri

| İlişki | Anlamı | Örnek |
|---|---|---|
| **Bire bir (1-1)** | Bir kayda karşılık bir kayıt | Bir kişi - bir pasaport |
| **Bire çok (1-N)** | Bir kayda karşılık çok kayıt | Bir kategori - çok ürün |
| **Çoka çok (N-N)** | İki taraf da çok | Bir öğrenci çok ders alır, bir dersi çok öğrenci alır |

Çoka çok ilişki doğrudan kurulamaz. Araya üçüncü bir **bağlantı tablosu** konur:

```
ogrenciler (id, ad)          dersler (id, ad)
        \                        /
         ogrenci_ders (ogrenci_id, ders_id)
```

---

## 9. SQL nedir?

**SQL** (Structured Query Language), veritabanıyla konuşmak için kullanılan dildir.
"Es-Kü-El" ya da "Sikuel" diye okunur.

SQL ile veritabanına ne istediğini söylersin, nasıl yapacağını veritabanı kendisi bulur:

```sql
SELECT ad, fiyat FROM urunler WHERE fiyat > 100;
-- "urunler tablosundan, fiyatı 100'den büyük olanların adını ve fiyatını getir."
```

Her veritabanının SQL'i biraz farklıdır. Bunlara **lehçe** denir:

- MSSQL'in SQL'ine **T-SQL** (Transact-SQL) denir.
- PostgreSQL'in kendi eklemeleriyle SQL'ine **PL/pgSQL** denir (fonksiyonlar için).
- MySQL de kendi eklemelerine sahiptir.

Temel komutlar (`SELECT`, `INSERT`, `UPDATE`, `DELETE`, `CREATE TABLE`) üçünde de **aynıdır**.

---

## 10. SQL komut grupları

<p align="center">
  <img src="gorseller/sql-komut-gruplari.svg" alt="SQL komut grupları" width="900">
</p>

| Grup | Açılımı | Ne yapar? | Komutlar |
|---|---|---|---|
| **DDL** | Data Definition Language | Tablo, veritabanı gibi yapıları kurar | `CREATE`, `ALTER`, `DROP`, `TRUNCATE` |
| **DML** | Data Manipulation Language | Verileri ekler, değiştirir, siler | `INSERT`, `UPDATE`, `DELETE` |
| **DQL** | Data Query Language | Verileri okur | `SELECT` |
| **DCL** | Data Control Language | Kullanıcılara yetki verir | `GRANT`, `REVOKE` |
| **TCL** | Transaction Control Language | İşlemleri onaylar ya da geri alır | `BEGIN`, `COMMIT`, `ROLLBACK` |

Bu gruplar ezberlemek için değildir. Komutları düzenli görmek için kullanılır.

---

## 11. SQL yazım kuralları

1. **Komutlar büyük/küçük harfe duyarlı değildir.** `SELECT` ile `select` aynıdır.
   Okunması kolay olsun diye komutlar genelde büyük yazılır.
2. **Komut sonuna noktalı virgül (`;`) konur.** Birden çok komut yazdığında hangisinin nerede bittiğini gösterir.
3. **Metin ve tarih tek tırnak içine yazılır:** `'Ahmet'`, `'2025-01-15'`. Çift tırnak kullanılmaz.
4. **Sayılar tırnaksız yazılır:** `fiyat > 100`
5. **Yorum satırı:** `--` ile başlar. Birden çok satırlık yorum `/* ... */` arasına yazılır.
6. **Boşluk ve alt satır önemsizdir.** Uzun sorguları alt alta yazmak okumayı kolaylaştırır.

```sql
-- Bu tek satırlık bir yorumdur
/* Bu
   çok satırlık
   bir yorumdur */
SELECT ad, soyad
FROM personel
WHERE unvan = 'Bay';
```

**Tarih formatı:** Tarihleri her zaman `'YYYY-AA-GG'` şeklinde yaz: `'2025-03-15'`. Üç veritabanı da bunu doğru anlar.

---

## 12. Bir SELECT sorgusu nasıl çalışır?

SQL'i yazdığımız sıra ile veritabanının çalıştırdığı sıra **farklıdır**.

<p align="center">
  <img src="gorseller/sorgu-sirasi.svg" alt="Sorgu çalışma sırası" width="900">
</p>

Bunu bilmek bazı hataları anlamanı sağlar:

```sql
-- HATA: "fiyat_kdvli" diye bir sütun yok
SELECT ad, fiyat * 1.20 AS fiyat_kdvli
FROM urunler
WHERE fiyat_kdvli > 100;

-- DOĞRU: WHERE içinde hesabın kendisini yaz
SELECT ad, fiyat * 1.20 AS fiyat_kdvli
FROM urunler
WHERE fiyat * 1.20 > 100;
```

`ORDER BY` ise `SELECT`'ten sonra çalıştığı için takma adı kullanabilir: `ORDER BY fiyat_kdvli`

---

## 13. GROUP BY mantığı

`GROUP BY`, aynı değere sahip satırları **bir grupta toplar**. Sonra her grup için hesap yapar (sayma, toplama, ortalama...).

<p align="center">
  <img src="gorseller/group-by.svg" alt="GROUP BY" width="900">
</p>

Toplama (aggregate) fonksiyonları:

| Fonksiyon | Ne yapar? |
|---|---|
| `COUNT(*)` | Satırları sayar |
| `SUM(sutun)` | Toplar |
| `AVG(sutun)` | Ortalamasını alır |
| `MIN(sutun)` | En küçüğü bulur |
| `MAX(sutun)` | En büyüğü bulur |

**Kural:** `GROUP BY` kullanıyorsan, `SELECT`'te yazdığın her sütun ya `GROUP BY` içinde olmalı ya da bir toplama fonksiyonunun içinde olmalı.

```sql
-- HATA: "ad" ne gruplanmış ne de toplanmış
SELECT unvan, ad, COUNT(*) FROM personel GROUP BY unvan;

-- DOĞRU
SELECT unvan, COUNT(*) FROM personel GROUP BY unvan;
```

**WHERE ile HAVING farkı:**

- `WHERE` → Gruplamadan **önce** satırları süzer.
- `HAVING` → Gruplamadan **sonra** grupları süzer. `COUNT`, `SUM` gibi sonuçlarla çalışır.

---

## 14. JOIN mantığı

Veriler farklı tablolarda durur. Ürünün adı `urunler`'de, kategorinin adı `kategoriler`'dedir.
İkisini aynı sonuçta görmek için tabloları **birleştiririz**. Buna `JOIN` denir.

<p align="center">
  <img src="gorseller/join-turleri.svg" alt="JOIN türleri" width="900">
</p>

| JOIN | Sonuç |
|---|---|
| `INNER JOIN` (ya da sadece `JOIN`) | Sadece iki tabloda da karşılığı olan satırlar |
| `LEFT JOIN` | Soldaki tablonun **tüm** satırları + sağdan eşleşenler. Eşleşmeyen yer `NULL` olur |
| `RIGHT JOIN` | Sağdaki tablonun **tüm** satırları + soldan eşleşenler |
| `FULL OUTER JOIN` | İki tablonun **tüm** satırları |
| `CROSS JOIN` | Her satırı diğer tablonun her satırıyla eşler (nadiren kullanılır) |

Hangi tablo "sol"? `FROM`'dan sonra yazılan soldur, `JOIN`'den sonra yazılan sağdır.

```sql
SELECT u.ad, k.ad
FROM urunler u                 -- sol tablo
LEFT JOIN kategoriler k        -- sağ tablo
       ON u.kategori_id = k.id; -- eşleşme kuralı
```

`u` ve `k` tablolara verilen **kısa adlardır** (alias). Uzun tablo adını her seferinde yazmamak için kullanılır.

---

## 15. Transaction mantığı

Bazı işlemler birlikte yapılmalıdır. Biri olur, diğeri olmazsa veri bozulur.

<p align="center">
  <img src="gorseller/transaction.svg" alt="Transaction" width="900">
</p>

- `BEGIN` → İşlem bloğunu başlatır.
- `COMMIT` → Her şey yolundaysa değişiklikleri **kalıcı** yapar.
- `ROLLBACK` → Sorun varsa **tüm** değişiklikleri geri alır.

Transaction'ın dört özelliğine **ACID** denir:

| Harf | Anlamı | Kısaca |
|---|---|---|
| **A** - Atomicity | Bölünmezlik | Ya hepsi olur ya hiçbiri |
| **C** - Consistency | Tutarlılık | Kurallar hiçbir zaman bozulmaz |
| **I** - Isolation | Yalıtım | Aynı anda çalışan işlemler birbirini bozmaz |
| **D** - Durability | Kalıcılık | COMMIT edilen veri elektrik gitse de kaybolmaz |

---

## 16. Normalizasyon (tabloları doğru bölmek)

Normalizasyon, aynı bilginin **birden çok yerde tekrar yazılmasını** önlemektir.

**Kötü tasarım** (her satırda kategori adı tekrar ediyor):

| id | urun | kategori_adi |
|---|---|---|
| 1 | Çay | İçecek |
| 2 | Ayran | İçecek |
| 3 | Kola | İcecek |

Sorunlar:
- "İçecek" kelimesi defalarca yazılmış. Yer kaplar.
- 3. satırda yazım hatası var ("İcecek"). Artık iki farklı kategori varmış gibi görünür.
- Kategorinin adını değiştirmek için tüm satırları güncellemek gerekir.

**İyi tasarım** (kategori ayrı tabloda, ürün sadece numarasını tutuyor):

| kategoriler.id | kategoriler.ad |
|---|---|
| 1 | İçecek |

| urunler.id | urunler.ad | urunler.kategori_id |
|---|---|---|
| 1 | Çay | 1 |
| 2 | Ayran | 1 |
| 3 | Kola | 1 |

Basit kurallar:

1. Bir hücreye **tek** bilgi yaz. (`"05551112233, 05554445566"` gibi iki telefonu tek hücreye yazma.)
2. Her tablonun bir **Primary Key**'i olsun.
3. Tekrar eden bilgiyi **ayrı tabloya** al, Foreign Key ile bağla.

---

## 17. Örnek veritabanı: MagazaDB

Üç veritabanında da **aynı örnek veritabanını** kullanacağız. Böylece aynı sorgunun her veritabanında nasıl yazıldığını karşılaştırabilirsin.

```
kategoriler                 urunler                      siparisler
-----------                 -------                      ----------
id (PK)   <-------------    kategori_id (FK)             id (PK)
ad                          id (PK)        <----------   urun_id (FK)
                            ad                           personel_id (FK) ---+
                            fiyat                        adet                |
                            stok                         tarih               |
                                                                             |
personel                    kargo                                            |
--------                    -----                                            |
id (PK)   <----------------------------------------------------------------- +
ad, soyad, unvan            id (PK)
dogum_tarihi, maas          firma_adi, telefon
```

| Tablo | Ne tutar? | Satır sayısı |
|---|---|---|
| `kategoriler` | Ürün kategorileri | 9 |
| `urunler` | Ürünler, fiyat ve stok | 13 |
| `personel` | Çalışanlar | 8 |
| `kargo` | Kargo firmaları | 2 |
| `siparisler` | Hangi çalışan hangi üründen kaç adet sattı | 15 |

Bilerek konmuş iki özel durum var:

- **Defter** ürününün kategorisi yok (`NULL`). `LEFT JOIN` örneklerinde görünür.
- **Kırtasiye** kategorisinde hiç ürün yok. `RIGHT JOIN` örneklerinde görünür.

Tabloları oluşturan kodlar her veritabanının kendi `.sql` dosyasının başındadır.

---

## 18. Üç veritabanı arasındaki farklar

| Konu | MSSQL | PostgreSQL | MySQL |
|---|---|---|---|
| Varsayılan port | 1433 | 5432 | 3306 |
| Yönetici kullanıcı | `sa` (veya Windows kullanıcın) | `postgres` | `root` |
| Otomatik artan id | `IDENTITY(1,1)` | `GENERATED ALWAYS AS IDENTITY` | `AUTO_INCREMENT` |
| İlk n satır | `SELECT TOP 5 ...` | `... LIMIT 5` | `... LIMIT 5` |
| Metin birleştirme | `+` veya `CONCAT()` | `\|\|` veya `CONCAT()` | `CONCAT()` |
| Şu anki tarih-saat | `GETDATE()` | `NOW()` | `NOW()` |
| NULL yerine değer | `ISNULL()` / `COALESCE()` | `COALESCE()` | `IFNULL()` / `COALESCE()` |
| Metin uzunluğu | `LEN()` | `LENGTH()` | `CHAR_LENGTH()` |
| Büyük/küçük harf duyarsız arama | Varsayılan duyarsız | `ILIKE` kullanılır | Varsayılan duyarsız |
| Komut grubu ayırıcı | `GO` | yok | yok (`DELIMITER` sadece prosedürde) |
| Türkçe metin | `N'...'` ve `NVARCHAR` | Doğrudan desteklenir (UTF-8) | `utf8mb4` karakter seti |
| Veritabanı seçme | `USE MagazaDB;` | Bağlanırken seçilir (`\c magazadb`) | `USE magazadb;` |
| Tablo listesi | Object Explorer / `sys.tables` | `\dt` | `SHOW TABLES;` |

---

## 19. Sözlük

| Terim | Anlamı |
|---|---|
| **Query** (sorgu) | Veritabanına gönderilen SQL komutu |
| **Schema** (şema) | Tabloları gruplayan klasör. MSSQL'de varsayılanı `dbo`, PostgreSQL'de `public`. MySQL'de şema = veritabanı |
| **Instance** | Bir bilgisayarda çalışan sunucu kopyası. MSSQL'de birden çok olabilir (`MSSQLSERVER`, `SQLEXPRESS`) |
| **Constraint** (kısıt) | Tabloya konan kural: `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `NOT NULL`, `DEFAULT` |
| **Index** | Aramayı hızlandıran yapı. Kitabın sonundaki dizin gibi |
| **View** | Kaydedilmiş bir sorgu. Tablo gibi kullanılır ama veri tutmaz |
| **Stored Procedure** | Sunucuda kayıtlı, adıyla çağrılan SQL kod bloğu |
| **Function** | Değer döndüren, kayıtlı SQL kodu |
| **Trigger** | Bir tabloya ekleme/silme/güncelleme olunca kendiliğinden çalışan kod |
| **Alias** (takma ad) | Sütuna veya tabloya `AS` ile verilen geçici ad |
| **Aggregate** | Birçok satırdan tek sonuç üreten fonksiyon: `COUNT`, `SUM`... |
| **Subquery** (alt sorgu) | Başka bir sorgunun içine yazılan sorgu |
| **CTE** | `WITH` ile yazılan, adı olan geçici sorgu |
| **Backup / Restore** | Yedek almak / yedekten geri yüklemek |
| **CRUD** | Create, Read, Update, Delete: Ekle, Oku, Güncelle, Sil |

---

**Sıradaki adım:** Kullanmak istediğin veritabanının klasörüne geç.

- [01 - MSSQL](../01-MSSQL/README.md)
- [02 - PostgreSQL](../02-PostgreSQL/README.md)
- [03 - MySQL](../03-MySQL/README.md)
