# Veritabanları Konu Anlatımı

**MSSQL**, **PostgreSQL**, **MySQL** ve **MongoDB** için sıfırdan, Türkçe ve uygulamalı konu anlatımı.

Her veritabanı için:
- Kurulum ve yönetim programının (SSMS, pgAdmin, Workbench, Compass) nasıl kullanıldığını gösteren **görseller**,
- Adım adım, sade bir **konu anlatımı** (`README.md`),
- Baştan sona **çalıştırılabilir** bir örnek dosyası (`*_ozet.sql`, MongoDB'de `mongodb_ozet.js`),
- **Alıştırmalar** (cevaplarıyla) ve **hızlı başvuru tablosu** var.

Dört veritabanında da **aynı örnek veritabanı** (MagazaDB) kullanılıyor.
Böylece aynı sorgunun her veritabanında nasıl yazıldığını yan yana görebilirsin.

> İlk üçü **SQL** veritabanıdır. **MongoDB** ise **NoSQL** bir veritabanıdır: veriyi tablo yerine JSON benzeri dokümanlarda tutar.
> MongoDB'ye en az bir SQL veritabanını bitirdikten sonra geçmen önerilir.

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
├── 03-MySQL/                      ← MySQL
│   ├── README.md                  konu anlatımı (38 bölüm)
│   ├── mysql_ozet.sql             çalıştırılabilir örnekler
│   └── gorseller/                 MySQL Workbench görselleri
│
└── 04-MongoDB/                    ← MongoDB (NoSQL)
    ├── README.md                  konu anlatımı (35 bölüm)
    ├── mongodb_ozet.js            çalıştırılabilir örnekler (mongosh)
    └── gorseller/                 Compass, mongosh ve kavram görselleri
```

---

## Nasıl çalışılır?

1. **[00 - Temel Kavramlar](00-Temel-Kavramlar/README.md)** bölümünü oku. Kod yok, sadece mantık var.
2. Bir veritabanı seç ve klasörüne geç. Hangisinden başlayacağını bilmiyorsan aşağıdaki tabloya bak.
3. `README.md`'deki **kurulum** ve **arayüz** bölümlerini takip ederek programı kur ve aç.
4. `*_ozet.sql` dosyasını yönetim programında aç. **BÖLÜM 0: HAZIRLIK** kısmını çalıştır. Örnek veritabanı kurulur.
   MongoDB'de `mongodb_ozet.js` dosyasındaki BÖLÜM 0'ı mongosh'a yapıştır.
5. README'yi bölüm bölüm oku. Her örneği özet dosyasında **kendin çalıştır** ve sonucuna bak.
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
| Node.js, mobil uygulama veya esnek yapılı veri ile çalışıyorum | Önce bir SQL veritabanı, sonra **MongoDB** |
| Kararsızım | **PostgreSQL** ile başla. SQL standardına en yakın olanıdır |

---

## Dört veritabanı kısaca

| | MSSQL | PostgreSQL | MySQL | MongoDB |
|---|---|---|---|---|
| Tür | SQL | SQL | SQL | NoSQL (doküman) |
| Üretici | Microsoft | Açık kaynak topluluk | Oracle | MongoDB Inc. |
| Ücretsiz sürüm | Express, Developer | Hepsi ücretsiz | Community | Community |
| Yönetim programı | SSMS | pgAdmin 4 | MySQL Workbench | Compass |
| Komut satırı | `sqlcmd` | `psql` | `mysql` | `mongosh` |
| Varsayılan port | 1433 | 5432 | 3306 | 27017 |
| Yönetici kullanıcı | `sa` / Windows hesabı | `postgres` | `root` | Varsayılan olarak şifresiz |
| Otomatik id | `IDENTITY(1,1)` | `GENERATED ALWAYS AS IDENTITY` | `AUTO_INCREMENT` | `_id: ObjectId(...)` |
| İlk n kayıt | `TOP n` | `LIMIT n` | `LIMIT n` | `.limit(n)` |
| Metin birleştirme | `+`, `CONCAT` | `\|\|`, `CONCAT` | `CONCAT` | `$concat` |
| Şimdiki zaman | `GETDATE()` | `NOW()` | `NOW()` | `new Date()` |

Daha ayrıntılı karşılaştırma: [Temel Kavramlar - 18. bölüm](00-Temel-Kavramlar/README.md#18-üç-veritabanı-arasındaki-farklar)

---

## Konu listesi

SQL anlatımlarında aynı sıra izleniyor. MongoDB'de karşılığı olan konular aynı sırayla anlatılıyor:

| # | Konu | MSSQL | PostgreSQL | MySQL | MongoDB |
|---|---|:---:|:---:|:---:|:---:|
| 1 | Kurulum, bağlanma, arayüz | ✅ | ✅ | ✅ | ✅ |
| 2 | Veritabanı ve tablo oluşturma (arayüzle ve SQL ile) | ✅ | ✅ | ✅ | ✅ |
| 3 | Veri tipleri | ✅ | ✅ | ✅ | ✅ |
| 4 | `SELECT`, `WHERE`, `LIKE`, `IN`, `BETWEEN`, `IS NULL` | ✅ | ✅ | ✅ | ✅ |
| 5 | `ORDER BY`, `TOP` / `LIMIT`, sayfalama | ✅ | ✅ | ✅ | ✅ |
| 6 | `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING` | ✅ | ✅ | ✅ | ✅ |
| 7 | `JOIN` türleri | ✅ | ✅ | ✅ | ✅ `$lookup` |
| 8 | Alt sorgu, `UNION`, `INTERSECT`, `EXCEPT` | ✅ | ✅ | ✅ | ➖ |
| 9 | `INSERT`, `UPDATE`, `DELETE`, `TRUNCATE` | ✅ | ✅ | ✅ | ✅ |
| 10 | `ALTER TABLE` | ✅ | ✅ | ✅ | ➖ |
| 11 | Kısıtlar: PK, FK, `UNIQUE`, `CHECK`, `DEFAULT` | ✅ | ✅ | ✅ | ✅ |
| 12 | `CASE`, NULL fonksiyonları, tür dönüşümü | ✅ | ✅ | ✅ | ✅ |
| 13 | Tarih, metin, matematik fonksiyonları | ✅ | ✅ | ✅ | ✅ |
| 14 | Pencere fonksiyonları, CTE (`WITH`) | ✅ | ✅ | ✅ | ✅ |
| 15 | `VIEW`, `INDEX` | ✅ | ✅ | ✅ | ✅ |
| 16 | Değişkenler, `IF`, döngü | ✅ | ✅ | ✅ | ➖ |
| 17 | Stored Procedure, Function | ✅ | ✅ | ✅ | ➖ |
| 18 | Transaction, hata yakalama | ✅ | ✅ | ✅ | ✅ |
| 19 | Trigger | ✅ | ✅ | ✅ | ➖ |
| 20 | Kullanıcı ve yetki | ✅ | ✅ | ✅ | ✅ |
| 21 | Yedekleme ve geri yükleme | ✅ | ✅ | ✅ | ✅ |
| 22 | Komut satırı | ✅ | ✅ | ✅ | ✅ |
| 23 | Sık karşılaşılan hatalar | ✅ | ✅ | ✅ | ✅ |
| 24 | Alıştırmalar (10 soru, cevaplı) | ✅ | ✅ | ✅ | ✅ |

➖ : MongoDB'de bu konunun doğrudan karşılığı yok veya derste anlatılmıyor
(alt sorgu ve UNION yerine aggregation, ALTER TABLE yerine esnek yapı, stored procedure ve trigger yerine uygulama kodu kullanılır).
MongoDB'ye özel konular: doküman yapısı, iç içe doküman ve dizi sorguları, aggregation pipeline, gömme mi referans mı, şema doğrulama.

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
| MongoDB Community Server | 9.0 |
| MongoDB Compass | 1.54 |
| mongosh | 2.x |

Daha eski sürümlerde de komutların neredeyse hepsi çalışır. Sürüme özel olanlar README'lerde belirtilmiştir.

---

## Görseller hakkında

- SQL veritabanlarındaki arayüz görsellerinin çoğu **gerçek ekran görüntüsüdür** (SSMS 21, pgAdmin 4, MySQL Workbench 8.0).
- Kurulum adımları, tablo tasarımı, bazı sağ tık menüleri, `sqlcmd` ve kavram görselleri **çizimdir**.
- MongoDB görselleri (Compass, mongosh, pipeline, `$lookup`) şimdilik **çizimdir**.
- Her veritabanının görselleri kendi renginde: MSSQL kırmızı, PostgreSQL mavi, MySQL turkuaz, MongoDB yeşil.
- Önemli yerler numaralarla işaretlenmiş, numaraların anlamı görselin altında yazıyor.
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
| **NoSQL** | Not only SQL: SQL kullanmayan veritabanlarının genel adı |
| **BSON** | Binary JSON: MongoDB'nin dokümanları sakladığı biçim |
| **URI** | Bağlantı adresi. Örnek: `mongodb://localhost:27017` |
| **DDL / DML / DQL / DCL / TCL** | SQL komut grupları ([açıklama](00-Temel-Kavramlar/README.md#10-sql-komut-grupları)) |
