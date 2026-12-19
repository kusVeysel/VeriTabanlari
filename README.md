# Veritabanları Konu Anlatımı

**MSSQL**, **PostgreSQL** ve **MySQL** için sıfırdan, Türkçe ve uygulamalı konu anlatımı.

Her veritabanı için:
- Kurulum ve yönetim programının (SSMS, pgAdmin, Workbench) nasıl kullanıldığını gösteren **görseller**,
- Adım adım, sade bir **konu anlatımı** (`README.md`),
- Baştan sona **çalıştırılabilir** bir örnek dosyası (`*_ozet.sql`),
- **Alıştırmalar** (cevaplarıyla) ve **hızlı başvuru tablosu** var.

Üç veritabanında da **aynı örnek veritabanı** (MagazaDB) kullanılıyor.
Böylece aynı sorgunun her veritabanında nasıl yazıldığını yan yana görebilirsin.

---

## Klasör yapısı

```
VeriTabanlari/
├── README.md                      ← bu dosya
│
├── 00-Temel-Kavramlar/            ← ÖNCE BURAYI OKU
│   ├── README.md                  veritabanı, tablo, anahtar, SQL, JOIN mantığı...
│   └── gorseller/
│
├── 01-MSSQL/                      ← Microsoft SQL Server
│   ├── README.md                  konu anlatımı (37 bölüm)
│   ├── mssql_ozet.sql             çalıştırılabilir örnekler
│   └── gorseller/                 SSMS arayüz görselleri
│
├── 02-PostgreSQL/                 ← PostgreSQL
│   ├── README.md                  konu anlatımı (39 bölüm)
│   ├── postgresql_ozet.sql        çalıştırılabilir örnekler + psql kısayolları
│   └── gorseller/                 pgAdmin ve psql görselleri
│
└── 03-MySQL/                      ← MySQL
    ├── README.md                  konu anlatımı (38 bölüm)
    ├── mysql_ozet.sql             çalıştırılabilir örnekler
    └── gorseller/                 MySQL Workbench görselleri
```

---

## Nasıl çalışılır?

1. **[00 - Temel Kavramlar](00-Temel-Kavramlar/README.md)** bölümünü oku. Kod yok, sadece mantık var.
2. Bir veritabanı seç ve klasörüne geç. Hangisinden başlayacağını bilmiyorsan aşağıdaki tabloya bak.
3. `README.md`'deki **kurulum** ve **arayüz** bölümlerini takip ederek programı kur ve aç.
4. `*_ozet.sql` dosyasını yönetim programında aç. **BÖLÜM 0: HAZIRLIK** kısmını çalıştır. Örnek veritabanı kurulur.
5. README'yi bölüm bölüm oku. Her örneği `.sql` dosyasında **kendin çalıştır** ve sonucuna bak.
6. Sondaki **alıştırmaları** önce kendin çöz, sonra cevaba bak.
7. Bir veritabanını bitirdikten sonra diğerine geç. Çoğu komut aynı olduğu için çok hızlı ilerlersin.
   Sadece **farklı** olan kısımlara odaklan.

> Bir sorguyu ezberlemeye çalışma. Çalıştır, değiştir, tekrar çalıştır. Hata al, hatayı oku.
> Her README'nin sonunda **Sık karşılaşılan hatalar** tablosu var.

---

## Hangisinden başlamalıyım?

| Durumun | Öneri |
|---|---|
| C# / .NET öğreniyorum | **MSSQL** |
| Web (PHP, WordPress, Node.js) ile ilgileniyorum | **MySQL** |
| Ücretsiz, güçlü ve standart bir veritabanı istiyorum | **PostgreSQL** |
| Kararsızım | **PostgreSQL** ile başla. SQL standardına en yakın olanıdır |

---

## Üç veritabanı kısaca

| | MSSQL | PostgreSQL | MySQL |
|---|---|---|---|
| Üretici | Microsoft | Açık kaynak topluluk | Oracle |
| Ücretsiz sürüm | Express, Developer | Hepsi ücretsiz | Community |
| Yönetim programı | SSMS | pgAdmin 4 | MySQL Workbench |
| Komut satırı | `sqlcmd` | `psql` | `mysql` |
| Varsayılan port | 1433 | 5432 | 3306 |
| Yönetici kullanıcı | `sa` / Windows hesabı | `postgres` | `root` |
| Otomatik artan id | `IDENTITY(1,1)` | `GENERATED ALWAYS AS IDENTITY` | `AUTO_INCREMENT` |
| İlk n satır | `TOP n` | `LIMIT n` | `LIMIT n` |
| Metin birleştirme | `+`, `CONCAT` | `\|\|`, `CONCAT` | `CONCAT` |
| Şimdiki zaman | `GETDATE()` | `NOW()` | `NOW()` |

Daha ayrıntılı karşılaştırma: [Temel Kavramlar - 18. bölüm](00-Temel-Kavramlar/README.md#18-üç-veritabanı-arasındaki-farklar)

---

## Konu listesi

Üç anlatımda da aynı sıra izleniyor:

| # | Konu | MSSQL | PostgreSQL | MySQL |
|---|---|:---:|:---:|:---:|
| 1 | Kurulum, bağlanma, arayüz | ✅ | ✅ | ✅ |
| 2 | Veritabanı ve tablo oluşturma (arayüzle ve SQL ile) | ✅ | ✅ | ✅ |
| 3 | Veri tipleri | ✅ | ✅ | ✅ |
| 4 | `SELECT`, `WHERE`, `LIKE`, `IN`, `BETWEEN`, `IS NULL` | ✅ | ✅ | ✅ |
| 5 | `ORDER BY`, `TOP` / `LIMIT`, sayfalama | ✅ | ✅ | ✅ |
| 6 | `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING` | ✅ | ✅ | ✅ |
| 7 | `JOIN` türleri | ✅ | ✅ | ✅ |
| 8 | Alt sorgu, `UNION`, `INTERSECT`, `EXCEPT` | ✅ | ✅ | ✅ |
| 9 | `INSERT`, `UPDATE`, `DELETE`, `TRUNCATE` | ✅ | ✅ | ✅ |
| 10 | `ALTER TABLE` | ✅ | ✅ | ✅ |
| 11 | Kısıtlar: PK, FK, `UNIQUE`, `CHECK`, `DEFAULT` | ✅ | ✅ | ✅ |
| 12 | `CASE`, NULL fonksiyonları, tür dönüşümü | ✅ | ✅ | ✅ |
| 13 | Tarih, metin, matematik fonksiyonları | ✅ | ✅ | ✅ |
| 14 | Pencere fonksiyonları, CTE (`WITH`) | ✅ | ✅ | ✅ |
| 15 | `VIEW`, `INDEX` | ✅ | ✅ | ✅ |
| 16 | Değişkenler, `IF`, döngü | ✅ | ✅ | ✅ |
| 17 | Stored Procedure, Function | ✅ | ✅ | ✅ |
| 18 | Transaction, hata yakalama | ✅ | ✅ | ✅ |
| 19 | Trigger | ✅ | ✅ | ✅ |
| 20 | Kullanıcı ve yetki | ✅ | ✅ | ✅ |
| 21 | Yedekleme ve geri yükleme | ✅ | ✅ | ✅ |
| 22 | Komut satırı | ✅ | ✅ | ✅ |
| 23 | Sık karşılaşılan hatalar | ✅ | ✅ | ✅ |
| 24 | Alıştırmalar (10 soru, cevaplı) | ✅ | ✅ | ✅ |

---

## Örnek veritabanı: MagazaDB

| Tablo | Ne tutar? |
|---|---|
| `kategoriler` | Ürün kategorileri (9 satır) |
| `urunler` | Ürünler, fiyat ve stok (13 satır) |
| `personel` | Çalışanlar (8 satır) |
| `kargo` | Kargo firmaları (2 satır) |
| `siparisler` | Hangi çalışan hangi üründen kaç adet sattı (15 satır) |

Ayrıntılar: [Temel Kavramlar - 17. bölüm](00-Temel-Kavramlar/README.md#17-örnek-veritabanı-magazadb)

---

## Kullanılan sürümler

| Program | Sürüm |
|---|---|
| SQL Server | 2025 (17.x) |
| SSMS | 21 ve sonrası |
| PostgreSQL | 18 |
| pgAdmin | 4 (9.x) |
| MySQL Server | 8.0 |
| MySQL Workbench | 8.0 |

Daha eski sürümlerde de komutların neredeyse hepsi çalışır. Sürüme özel olanlar README'lerde belirtilmiştir.

---

## Görseller hakkında

- Bağlanma ve ana ekran görselleri **gerçek ekran görüntüleridir** (SSMS 21, pgAdmin 4, MySQL Workbench 8.0).
- Kurulum adımları, tablo tasarımı, sağ tık menüleri ve komut satırı görselleri **sade çizimlerdir**.
- Önemli yerler kırmızı numaralarla işaretlenmiş, numaraların anlamı görselin altında yazıyor.
- Program sürümüne göre düğmelerin yeri veya rengi biraz farklı olabilir.

---

## Kısaltmalar

| Kısaltma | Anlamı |
|---|---|
| **DBMS** | Database Management System (Veritabanı Yönetim Sistemi) |
| **SQL** | Structured Query Language |
| **T-SQL** | Transact-SQL (MSSQL'in SQL'i) |
| **PL/pgSQL** | PostgreSQL'in programlama dili |
| **SSMS** | SQL Server Management Studio |
| **PK / FK** | Primary Key / Foreign Key |
| **CRUD** | Create, Read, Update, Delete |
| **CTE** | Common Table Expression (`WITH` ile yazılan sorgu) |
| **DDL / DML / DQL / DCL / TCL** | SQL komut grupları ([açıklama](00-Temel-Kavramlar/README.md#10-sql-komut-grupları)) |
