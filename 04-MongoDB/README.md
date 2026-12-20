# 04 - MongoDB Konu Anlatımı

> Başlamadan önce [00 - Temel Kavramlar](../00-Temel-Kavramlar/README.md) bölümünü oku.
> MongoDB bir SQL veritabanı değildir ama veritabanı, kayıt, anahtar, ilişki gibi kavramlar orada anlatılıyor.

Bu dosyadaki tüm örnekler [`mongodb_ozet.js`](mongodb_ozet.js) dosyasında **çalıştırılabilir** halde var.
Okurken bir yandan o dosyayı aç, komutları Compass'taki **>_MONGOSH** ekranına yapıştırıp çalıştır.

## İçindekiler

**Başlangıç**
1. [MongoDB nedir?](#1-mongodb-nedir)
2. [SQL ile MongoDB arasındaki fark](#2-sql-ile-mongodb-arasındaki-fark)
3. [Kurulum](#3-kurulum)
4. [Compass ile sunucuya bağlanma](#4-compass-ile-sunucuya-bağlanma)
5. [Compass arayüzü](#5-compass-arayüzü)
6. [mongosh: komut satırı](#6-mongosh-komut-satırı)
7. [Veritabanı ve koleksiyon oluşturma](#7-veritabanı-ve-koleksiyon-oluşturma)
8. [Doküman yapısı ve veri tipleri](#8-doküman-yapısı-ve-veri-tipleri)
9. [Örnek veritabanını kurma](#9-örnek-veritabanını-kurma)

**Veri okuma**

10. [find: veri okuma](#10-find-veri-okuma)
11. [Karşılaştırma operatörleri](#11-karşılaştırma-operatörleri)
12. [Mantıksal operatörler, null ve $exists](#12-mantıksal-operatörler-null-ve-exists)
13. [Regex: metin içinde arama](#13-regex-metin-içinde-arama)
14. [İç içe doküman ve dizi sorguları](#14-iç-içe-doküman-ve-dizi-sorguları)
15. [sort, limit, skip, sayma](#15-sort-limit-skip-sayma)

**Veri değiştirme**

16. [insertOne ve insertMany](#16-insertone-ve-insertmany)
17. [updateOne ve updateMany](#17-updateone-ve-updatemany)
18. [Dizi güncelleme](#18-dizi-güncelleme)
19. [replaceOne, silme ve drop](#19-replaceone-silme-ve-drop)

**Aggregation (toplama ve birleştirme)**

20. [Aggregation pipeline nedir?](#20-aggregation-pipeline-nedir)
21. [$group: gruplama](#21-group-gruplama)
22. [$project ve ifadeler](#22-project-ve-ifadeler)
23. [$unwind: diziyi açma](#23-unwind-diziyi-açma)
24. [$lookup: koleksiyon birleştirme](#24-lookup-koleksiyon-birleştirme)
25. [$out ve View](#25-out-ve-view)
26. [Pencere işlemleri: $setWindowFields](#26-pencere-işlemleri-setwindowfields)

**Tasarım ve yönetim**

27. [Gömme mi, referans mı?](#27-gömme-mi-referans-mı)
28. [Index](#28-index)
29. [Şema doğrulama](#29-şema-doğrulama)
30. [Transaction](#30-transaction)
31. [Kullanıcı ve yetki](#31-kullanıcı-ve-yetki)
32. [Yedekleme, dışa ve içe aktarma](#32-yedekleme-dışa-ve-içe-aktarma)
33. [Sık karşılaşılan hatalar](#33-sık-karşılaşılan-hatalar)
34. [Alıştırmalar](#34-alıştırmalar)
35. [Hızlı başvuru: SQL ve MongoDB](#35-hızlı-başvuru-sql-ve-mongodb)

---

## 1. MongoDB nedir?

**MongoDB**, en çok kullanılan **NoSQL** veritabanıdır.

- Veriyi tablolarda değil, **doküman** denen JSON benzeri kayıtlarda tutar.
- **Community Server** sürümü ücretsizdir.
- Node.js, Python ve mobil uygulamalarda çok kullanılır.
- Yönetim programları: **MongoDB Compass** (görsel) ve **mongosh** (komut satırı).

> **NoSQL** "Not only SQL" demektir. SQL dili kullanmayan veritabanlarının genel adıdır.
> MongoDB'de sorgular **JavaScript** benzeri bir yazımla yapılır.

Bir doküman şöyle görünür:

```js
{
  _id: 1,
  ad: "Çay",
  fiyat: 45,
  etiketler: ["sıcak", "paket"]
}
```

---

## 2. SQL ile MongoDB arasındaki fark

<p align="center">
  <img src="gorseller/sql-mongodb-karsilastirma.svg" alt="SQL ve MongoDB karşılaştırması" width="900">
</p>

| SQL (MSSQL, PostgreSQL, MySQL) | MongoDB |
|---|---|
| Veritabanı | Veritabanı |
| Tablo | **Koleksiyon** (collection) |
| Satır | **Doküman** (document) |
| Sütun | **Alan** (field) |
| Primary Key | `_id` |
| JOIN | `$lookup` |
| Sütunlar önceden belirlenir | Her doküman farklı alanlara sahip olabilir |
| `SELECT * FROM urunler` | `db.urunler.find()` |

**MongoDB ne zaman seçilir?**
- Verinin yapısı sık değişiyorsa.
- Veri doğal olarak iç içeyse (kullanıcı + adresleri + ayarları gibi).
- Uygulama JavaScript / JSON ile çalışıyorsa.

**SQL ne zaman daha iyidir?**
- Veriler arasında çok fazla ilişki varsa (muhasebe, stok, banka).
- Sıkı kurallar gerekiyorsa (her kayıtta aynı alanlar olmalı).

> İkisi de iyi araçtır. Biri diğerinin yerine geçmez. Birçok projede ikisi birlikte kullanılır.

---

## 3. Kurulum

<p align="center">
  <img src="gorseller/kurulum-adimlari.svg" alt="MongoDB kurulum adımları" width="900">
</p>

Üç parça kurulur:

| Parça | Ne işe yarar? |
|---|---|
| **MongoDB Community Server** | Veritabanı sunucusu. Arka planda servis olarak çalışır |
| **MongoDB Compass** | Görsel yönetim programı. Sunucu kurulumunda kutucuk işaretliyse birlikte gelir |
| **mongosh** | Komut satırı. Sunucuyla **gelmez**, ayrıca indirilir |

1. [mongodb.com/try/download/community](https://www.mongodb.com/try/download/community) adresine git.
   **Platform:** Windows, **Package:** msi seç ve indir.
2. Kurulumda **Complete**'i seç.
3. **Service Configuration** ekranında **Install MongoD as a Service** işaretli kalsın.
   Böylece bilgisayar açılınca sunucu kendiliğinden başlar.
4. **Install MongoDB Compass** kutusu işaretli kalsın.
5. **Install**'a, bitince **Finish**'e bas.
6. [mongodb.com/try/download/shell](https://www.mongodb.com/try/download/shell) adresinden **mongosh**'u indir ve kur.

**Kontrol:** `Windows + R` > `services.msc` yaz > listede **MongoDB Server** satırı **Çalışıyor** olmalı.

> MongoDB'nin varsayılan portu **27017**'dir.
> Varsayılan kurulumda **kullanıcı adı ve şifre yoktur**. Kendi bilgisayarında öğrenirken bu sorun değildir.
> Şifreyi açmak için [31. bölüme](#31-kullanıcı-ve-yetki) bak.

---

## 4. Compass ile sunucuya bağlanma

Compass'ı aç. **Add new connection** düğmesine bas (veya soldaki **CONNECTIONS** yazısının yanındaki **+**).

<p align="center">
  <img src="gorseller/compass-baglanti.svg" alt="Compass bağlantı penceresi" width="900">
</p>

| Alan | Ne yazılır? |
|---|---|
| **URI** | `mongodb://localhost:27017/` (genelde kendiliğinden yazılıdır) |
| **Name** | Bağlantıya bir isim. Örnek: `Yerel MongoDB` |
| **Advanced Connection Options** | Şifre gerekiyorsa **Authentication** sekmesinden girilir |

**Save & Connect**'e bas. Bağlantı soldaki listeye eklenir.
Bir dahaki sefere listedeki isme tıklaman yeterli.

> **URI (connection string)**, bağlantı bilgilerinin tek satırlık halidir.
> Şifreli bir sunucuda şöyle görünür: `mongodb://kullanici:sifre@localhost:27017/?authSource=admin`

---

## 5. Compass arayüzü

<p align="center">
  <img src="gorseller/compass-arayuz.svg" alt="Compass arayüzü" width="900">
</p>

Bir koleksiyon açınca üstte 5 sekme görünür:

| Sekme | Ne işe yarar? |
|---|---|
| **Documents** | Dokümanları listeler. Ekleme, düzenleme, silme burada yapılır |
| **Aggregations** | Aggregation pipeline'ı aşama aşama kurar, her aşamanın sonucunu gösterir |
| **Schema** | Koleksiyondaki alanları ve türlerini analiz eder (**Analyze Schema**) |
| **Indexes** | Index'leri listeler, yeni index oluşturur |
| **Validation** | Dokümanlara kural koyar (bkz. [29. bölüm](#29-şema-doğrulama)) |

**Filter** kutusu, `find()` komutunun ilk parametresidir:

| Filter kutusuna yazılan | mongosh karşılığı |
|---|---|
| `{ fiyat: { $gt: 100 } }` | `db.urunler.find({ fiyat: { $gt: 100 } })` |

**Options**'a basınca **Project** (hangi alanlar gelsin), **Sort**, **Skip** ve **Limit** kutuları da açılır.

**Doküman düzenleme:** Fareyi bir dokümanın üzerine getir. Sağda **kalem** (düzenle), **kopyala**, **çoğalt** ve **çöp kutusu** (sil) düğmeleri çıkar.
Kaleme basınca alanlar değiştirilebilir olur. Bitince **Update**'e bas.

---

## 6. mongosh: komut satırı

**mongosh**, MongoDB'nin komut satırıdır. Üç yoldan açılır:

1. Masaüstündeki **mongosh** kısayoluna çift tıkla.
2. Komut İstemi'ni (cmd) aç ve `mongosh` yaz.
3. Compass'ta pencerenin altındaki **>_MONGOSH** yazısına tıkla. Seçili bağlantıya bağlı bir mongosh açılır.

<p align="center">
  <img src="gorseller/mongosh-terminal.svg" alt="mongosh" width="900">
</p>

> mongosh Başlat menüsünde çıkmaz. Masaüstüne kısayol oluşturmak için:
> Masaüstüne sağ tık > **Yeni > Kısayol** > konum olarak şunu yaz, adını `mongosh` koy:
> ```
> %LOCALAPPDATA%\Programs\mongosh\mongosh.exe
> ```

### En çok kullanılan mongosh komutları

| Komut | Ne yapar? |
|---|---|
| `show dbs` | Veritabanlarını listeler |
| `use magazadb` | Veritabanına geçer. Yoksa ilk kayıt eklenince oluşur |
| `db` | Hangi veritabanında olduğunu gösterir |
| `show collections` | Koleksiyonları listeler |
| `db.urunler.find()` | Koleksiyondaki dokümanları getirir |
| `it` | Sonuç 20'den fazlaysa sonraki 20 dokümanı gösterir |
| `cls` | Ekranı temizler |
| `exit` | Çıkış |

**İpuçları:**
- **Tab** tuşu komutu tamamlar. `db.ur` yazıp Tab'a bas, `db.urunler` olur.
- **Yukarı ok** önceki komutu getirir.
- Komut yarım kalırsa (parantez kapanmadıysa) mongosh `...` ile devam etmeni bekler. Çıkmak için `Ctrl + C`.

---

## 7. Veritabanı ve koleksiyon oluşturma

### 7.1 Compass ile

<p align="center">
  <img src="gorseller/compass-yeni-veritabani.svg" alt="Compass ile veritabanı oluşturma" width="900">
</p>

1. Soldaki ağaçta bağlantının (`localhost:27017`) üzerine gel. Yanında çıkan **+** düğmesine bas.
2. **Database Name**: `magazadb`
3. **Collection Name**: `urunler`
4. **Create Database**'e bas.

Var olan veritabanına koleksiyon eklemek için: veritabanının üzerine gel > **+** (Create collection).

> MongoDB'de **boş veritabanı olmaz**. Bu yüzden Compass ilk koleksiyonun adını da ister.

### 7.2 mongosh ile

```js
use magazadb                       // veritabanına geç (henüz oluşmadı)
db.kategoriler.insertOne({ _id: 1, ad: "İçecek" })   // ilk kayıtla veritabanı ve koleksiyon oluşur
show dbs                           // artık listede görünür
```

Koleksiyonu kayıt eklemeden oluşturmak için:

```js
db.createCollection("kargo")
```

### Silme

```js
db.kargo.drop()        // koleksiyonu siler (SQL: DROP TABLE)
db.dropDatabase()      // içinde bulunduğun veritabanını siler (SQL: DROP DATABASE)
```

> ⚠️ `db.dropDatabase()` onay sormaz. Önce `db` yazıp **doğru veritabanında** olduğunu kontrol et.

---

## 8. Doküman yapısı ve veri tipleri

<p align="center">
  <img src="gorseller/dokuman-yapisi.svg" alt="Bir dokümanın parçaları" width="900">
</p>

| Tür | Örnek | Açıklama |
|---|---|---|
| String | `"Ahmet"` | Metin. Tırnak içinde |
| Number (Int32 / Double) | `45`, `12.5` | Tam veya ondalıklı sayı |
| Decimal128 | `NumberDecimal("19.99")` | Kesin ondalık. Para için |
| Boolean | `true`, `false` | Doğru / yanlış |
| Date | `new Date("2025-01-05")` | Tarih ve saat |
| ObjectId | `ObjectId("6b28...")` | Otomatik üretilen `_id` |
| Array | `["sıcak", "paket"]` | Dizi (liste) |
| Object | `{ il: "İstanbul" }` | İç içe doküman |
| null | `null` | Boş değer |

### `_id` alanı

- Her dokümanda **mutlaka** vardır ve koleksiyonda **eşsizdir** (Primary Key gibi).
- Sen vermezsen MongoDB otomatik bir **ObjectId** üretir: `ObjectId("6b280e37385e95c52f929812")`
- İstersen kendin de verebilirsin: `_id: 1`. Bu derste ilişkiler kolay anlaşılsın diye sayı kullanıyoruz.

### Alan adları ve yazım kuralları

- Alan adlarında tırnak zorunlu değildir: `{ ad: "Çay" }` ile `{ "ad": "Çay" }` aynıdır.
- İç içe alana ulaşırken tırnak **zorunludur**: `{ "adres.il": "İstanbul" }`
- Büyük/küçük harf **önemlidir**: `ad` ile `Ad` farklı alanlardır.

> ⚠️ **Ondalıklı sayılarda küçük hatalar olur.** `45 * 1.1` sonucu `49.50000000000001` çıkar.
> Bu, bilgisayarların ondalıklı sayıyı saklama biçiminden kaynaklanır.
> Para gibi kesin olması gereken değerler için `NumberDecimal("49.50")` kullan veya sonucu `$round` ile yuvarla.

---

## 9. Örnek veritabanını kurma

Bu derste de diğer veritabanlarındaki **magazadb** kullanılıyor. Tablolar burada koleksiyon oldu:

| Koleksiyon | Ne tutar? | Doküman |
|---|---|---|
| `kategoriler` | Ürün kategorileri | 9 |
| `urunler` | Ürünler, fiyat, stok ve **etiketler** dizisi | 13 |
| `personel` | Çalışanlar, iç içe **adres** ve **telefonlar** dizisi | 8 |
| `kargo` | Kargo firmaları | 2 |
| `siparisler` | Hangi çalışan hangi üründen kaç adet sattı | 15 |

MongoDB'ye özel iki şey eklendi: ürünlerde `etiketler` dizisi ve personelde `adres` iç dokümanı.
Bazı ürünlerde `etiketler` alanı **hiç yok**. Bu, MongoDB'nin esnek yapısını göstermek için.

### Kurmanın 2 yolu

**Yol 1: Dosyanın tamamını çalıştır.** mongosh'ta şunu yaz (yolu kendi bilgisayarına göre düzelt, `\` yerine `/` kullan):

```js
load("C:/Users/KULLANICI/Desktop/VeriTabanlari/04-MongoDB/mongodb_ozet.js")
```

Bu, dosyadaki **tüm** örnekleri sırayla çalıştırır. Sonunda alıştırma cevapları da çalışır ve birkaç veri değişir.
Sadece kurmak istiyorsan Yol 2'yi kullan.

**Yol 2: Sadece BÖLÜM 0'ı çalıştır.** `mongodb_ozet.js` dosyasını Not Defteri veya VS Code ile aç.
**BÖLÜM 0: HAZIRLIK** kısmını (ilk `db.getSiblingDB` satırından `countDocuments` satırlarına kadar) kopyala ve mongosh'a yapıştır.

Kontrol:

```js
use magazadb
show collections
db.urunler.countDocuments()      // 13
```

### Compass ile tek doküman ekleme

<p align="center">
  <img src="gorseller/compass-dokuman-ekle.svg" alt="Compass ile doküman ekleme" width="900">
</p>

Koleksiyonu aç > **ADD DATA** > **Insert document** > dokümanı JSON olarak yaz > **Insert**.
Birden çok doküman eklemek için köşeli parantez kullan: `[ { ... }, { ... } ]`

---

## 10. find: veri okuma

`find()`, koleksiyondaki dokümanları **okur**. Veriyi değiştirmez.

```js
db.urunler.find()                       // hepsi (SQL: SELECT * FROM urunler)
db.urunler.findOne()                    // ilk doküman
db.urunler.findOne({ _id: 3 })          // _id'si 3 olan (Cips)
```

### Projection: hangi alanlar gelsin?

`find()`'ın **ikinci** parametresidir. `1` = gelsin, `0` = gelmesin.

```js
db.urunler.find({}, { ad: 1, fiyat: 1 })            // ad, fiyat (+ _id)
db.urunler.find({}, { _id: 0, ad: 1, fiyat: 1 })    // _id gelmesin
db.personel.find({}, { adres: 0, telefonlar: 0 })   // bunlar hariç hepsi
```

- İlk parametre filtredir. Filtre yoksa boş süslü parantez `{}` yazılır.
- `_id` her zaman gelir. İstemiyorsan `_id: 0` yaz.
- `1` ve `0`'ı aynı anda kullanamazsın. Tek istisna `_id: 0`'dır.

### distinct: tekrar etmeyen değerler

```js
db.personel.distinct("unvan")       // [ 'Bay', 'Bayan' ]
db.personel.distinct("adres.il")    // [ 'Ankara', 'Bursa', 'İstanbul', 'İzmir' ]
```

---

## 11. Karşılaştırma operatörleri

Eşitlik için sadece alanı ve değeri yaz:

```js
db.personel.find({ unvan: "Bayan" })      // SQL: WHERE unvan = 'Bayan'
```

Diğer karşılaştırmalar için `$` ile başlayan **operatörler** kullanılır:

| Operatör | Anlamı | SQL | Örnek |
|---|---|---|---|
| `$eq` | Eşit | `=` | `{ fiyat: { $eq: 45 } }` |
| `$ne` | Eşit değil | `<>` | `{ fiyat: { $ne: 20 } }` |
| `$gt` | Büyük | `>` | `{ fiyat: { $gt: 100 } }` |
| `$gte` | Büyük eşit | `>=` | `{ stok: { $gte: 50 } }` |
| `$lt` | Küçük | `<` | `{ stok: { $lt: 30 } }` |
| `$lte` | Küçük eşit | `<=` | `{ stok: { $lte: 30 } }` |
| `$in` | Listedekilerden biri | `IN` | `{ kategori_id: { $in: [1, 2, 3] } }` |
| `$nin` | Listede olmayan | `NOT IN` | `{ kategori_id: { $nin: [1, 2] } }` |

```js
db.urunler.find({ fiyat: { $gt: 100 } })
// Peynir, Deterjan, Bal, Zeytin, Pizza

db.urunler.find({ fiyat: { $gte: 30, $lte: 100 } })     // SQL: BETWEEN 30 AND 100
// Çay, Cips, Süt, Ton Balığı, Defter
```

> İsimleri akılda tutmak kolaydır: **gt** = greater than (büyük), **lt** = less than (küçük), **e** = equal (eşit).

---

## 12. Mantıksal operatörler, null ve $exists

### AND: virgülle yaz

```js
db.urunler.find({ fiyat: { $gt: 30 }, stok: { $gt: 50 } })
// Çay, Süt, Zeytin, Defter
```

### OR: `$or` bir dizi alır

```js
db.urunler.find({ $or: [{ kategori_id: 1 }, { kategori_id: 2 }] })
```

### AND ve OR birlikte

```js
// (kategori 1 VEYA 2) VE fiyat > 20
db.urunler.find({
    $or: [{ kategori_id: 1 }, { kategori_id: 2 }],
    fiyat: { $gt: 20 }
})
// Çay, Cips
```

### $not ve $nor

```js
db.urunler.find({ fiyat: { $not: { $gt: 100 } } })            // fiyatı 100'den büyük OLMAYANLAR
db.urunler.find({ $nor: [{ kategori_id: 1 }, { stok: 0 }] })  // iki şartı da sağlamayanlar
```

### null ve $exists

```js
db.urunler.find({ kategori_id: null })                 // Defter
db.urunler.find({ etiketler: { $exists: false } })     // Deterjan, Ton Balığı, Kekik, Defter
db.urunler.find({ etiketler: { $exists: true } })      // etiketi olanlar
```

| Yazım | Neyi bulur? |
|---|---|
| `{ alan: null }` | Değeri `null` olanları **ve** alanı hiç olmayanları |
| `{ alan: { $exists: false } }` | Sadece alanı **hiç olmayanları** |
| `{ alan: { $exists: true } }` | Alanı olanları (değeri `null` olsa bile) |

---

## 13. Regex: metin içinde arama

SQL'deki `LIKE`'ın karşılığı **regex** (düzenli ifade) ile arama yapmaktır. Regex iki `/` arasına yazılır.

| Regex | Anlamı | SQL `LIKE` |
|---|---|---|
| `/^A/` | A ile başlayan | `'A%'` |
| `/e/` | İçinde e geçen | `'%e%'` |
| `/k$/` | k ile biten | `'%k'` |
| `/^a/i` | a veya A ile başlayan | `'a%'` (büyük/küçük harfe duyarsız) |
| `/^[AE]/` | A veya E ile başlayan | - |

```js
db.personel.find({ ad: /^A/ })      // Ahmet, Ayşe
db.personel.find({ ad: /e/ })       // Ahmet, Ayşe, Mehmet, Zeynep, Kerem
db.personel.find({ ad: /k$/ })      // Burak
db.personel.find({ ad: /^a/i })     // Ahmet, Ayşe
db.personel.find({ ad: { $regex: "^[AE]" } })   // aynı şeyin başka yazımı
```

> ⚠️ Regex varsayılan olarak büyük/küçük harfe **duyarlıdır**.
> `/e/` sorgusunda **Ebru** gelmez, çünkü adındaki E büyük harftir. Duyarsız arama için sona `i` ekle: `/e/i`

`^`: başlangıç, `$`: bitiş, `[AE]`: A veya E, `i`: büyük/küçük harf fark etmez.

---

## 14. İç içe doküman ve dizi sorguları

### İç içe doküman: nokta ile ulaş

```js
db.personel.find({ "adres.il": "İstanbul" })
// Ahmet, Zeynep, Kerem

db.personel.find({ "adres.il": "Ankara" }, { _id: 0, ad: 1, "adres.ilce": 1 })
```

> ⚠️ Noktalı alan adında **tırnak zorunludur**. `{ adres.il: "İstanbul" }` yazarsan `SyntaxError` alırsın.

### Dizi sorguları

```js
db.urunler.find({ etiketler: "soğuk" })                        // dizide "soğuk" geçen: Ayran, Süt, Peynir
db.urunler.find({ etiketler: { $all: ["paket", "tatlı"] } })   // ikisi de geçen: Bisküvi
db.urunler.find({ etiketler: { $size: 2 } })                   // tam 2 etiketi olan
db.personel.find({ "telefonlar.1": { $exists: true } })        // en az 2 telefonu olan: Ahmet
```

| Yazım | Anlamı |
|---|---|
| `{ etiketler: "soğuk" }` | Dizide bu değer **var mı?** |
| `{ etiketler: { $all: [a, b] } }` | Dizide **hepsi** var mı? |
| `{ etiketler: { $in: [a, b] } }` | Dizide **en az biri** var mı? |
| `{ etiketler: { $size: 2 } }` | Dizide tam 2 eleman mı var? |
| `{ "telefonlar.0": ... }` | Dizinin **ilk** elemanı (sıra 0'dan başlar) |

---

## 15. sort, limit, skip, sayma

Bu komutlar `find()`'ın arkasına **nokta ile** eklenir.

```js
db.urunler.find().sort({ fiyat: 1 })                  // ucuzdan pahalıya (ASC)
db.urunler.find().sort({ fiyat: -1 })                 // pahalıdan ucuza (DESC)
db.urunler.find().sort({ kategori_id: 1, fiyat: -1 }) // önce kategori, sonra fiyat
```

`1` = artan, `-1` = azalan.

### limit ve skip

```js
// En pahalı 3 ürün (SQL: ORDER BY fiyat DESC LIMIT 3)
db.urunler.find({}, { _id: 0, ad: 1, fiyat: 1 }).sort({ fiyat: -1 }).limit(3)
// Bal 400, Deterjan 250, Peynir 180

// Sayfalama: sayfa başına 5 ürün, 2. sayfa
db.urunler.find().sort({ _id: 1 }).skip(5).limit(5)
// Peynir, Deterjan, Bal, Zeytin, Pizza
```

Sayfa formülü: `skip((sayfa - 1) * adet).limit(adet)`

### Sayma

```js
db.urunler.countDocuments()                          // 13
db.urunler.countDocuments({ fiyat: { $gt: 100 } })   // 5
```

> Sıra önemli değildir. `.limit(3).sort(...)` yazsan da MongoDB **önce sıralar, sonra sınırlar**.

---

## 16. insertOne ve insertMany

Ekleme, silme ve güncelleme örnekleri için ayrı bir `musteriler` koleksiyonu kullanıyoruz. Böylece örnek veriler bozulmaz.

```js
db.musteriler.insertOne({ ad: "Ali", sehir: "Ankara", puan: 10 })

db.musteriler.insertMany([
    { ad: "Veli",  sehir: "İzmir",    puan: 5 },
    { ad: "Selin", sehir: "İstanbul", puan: 20, vip: true },
    { ad: "Can",   sehir: "Ankara" }        // puan alanı yok: sorun değil
])
```

Sonuç:

```js
{ acknowledged: true, insertedId: ObjectId('6b280e37385e95c52f929812') }
```

- Koleksiyon yoksa ilk eklemede **kendiliğinden oluşur**.
- `_id` vermezsen MongoDB otomatik bir **ObjectId** ekler.
- Aynı `_id` ile ikinci kez eklersen **E11000 duplicate key** hatası alırsın.

---

## 17. updateOne ve updateMany

```js
db.koleksiyon.updateOne(  { filtre },  { $operatör: { alan: değer } }  )
```

- `updateOne`: şarta uyan **ilk** dokümanı günceller.
- `updateMany`: şarta uyan **tüm** dokümanları günceller.

| Operatör | Ne yapar? | Örnek |
|---|---|---|
| `$set` | Değeri değiştirir. Alan yoksa ekler | `{ $set: { sehir: "Bursa" } }` |
| `$unset` | Alanı siler | `{ $unset: { bolge: "" } }` |
| `$inc` | Sayıyı artırır / azaltır | `{ $inc: { puan: 5 } }` |
| `$mul` | Sayıyı çarpar | `{ $mul: { puan: 2 } }` |
| `$rename` | Alanın adını değiştirir | `{ $rename: { sehir: "il" } }` |

```js
db.musteriler.updateOne({ ad: "Ali" }, { $set: { sehir: "Bursa", telefon: "0555 555 55 55" } })
db.musteriler.updateMany({ sehir: "Ankara" }, { $set: { bolge: "İç Anadolu" } })
db.musteriler.updateOne({ ad: "Veli" }, { $inc: { puan: 5 } })     // 5 -> 10
db.musteriler.updateOne({ ad: "Veli" }, { $inc: { puan: -2 } })    // 10 -> 8
db.musteriler.updateMany({ vip: true }, { $mul: { puan: 2 } })
db.musteriler.updateMany({}, { $unset: { bolge: "" } })
db.musteriler.updateMany({}, { $rename: { sehir: "il" } })
```

Sonuç:

```js
{ acknowledged: true, insertedId: null, matchedCount: 1, modifiedCount: 1, upsertedCount: 0 }
```

`matchedCount`: şarta uyan doküman sayısı. `modifiedCount`: gerçekten değişen doküman sayısı.

> ⚠️ **`$set`'i unutma!** `updateOne({ _id: 1 }, { fiyat: 50 })` yazarsan şu hatayı alırsın:
> `Update document requires atomic operators`

### upsert: yoksa ekle

```js
// Deniz varsa güncelle, yoksa yeni doküman olarak ekle
db.musteriler.updateOne({ ad: "Deniz" }, { $set: { il: "Antalya", puan: 0 } }, { upsert: true })
```

---

## 18. Dizi güncelleme

| Operatör | Ne yapar? |
|---|---|
| `$push` | Dizinin sonuna ekler |
| `$addToSet` | Dizide yoksa ekler (tekrar etmez) |
| `$pull` | Diziden çıkarır |

```js
db.musteriler.updateOne({ ad: "Selin" }, { $set: { ilgi: ["kitap"] } })
db.musteriler.updateOne({ ad: "Selin" }, { $push: { ilgi: "müzik" } })       // ["kitap", "müzik"]
db.musteriler.updateOne({ ad: "Selin" }, { $addToSet: { ilgi: "kitap" } })   // zaten var, eklenmez
db.musteriler.updateOne({ ad: "Selin" }, { $pull: { ilgi: "kitap" } })       // ["müzik"]
```

---

## 19. replaceOne, silme ve drop

### replaceOne: dokümanı tamamen değiştir

```js
db.musteriler.replaceOne({ ad: "Can" }, { ad: "Can", il: "Konya", puan: 1 })
```

> `replaceOne` eski dokümandaki **tüm alanları siler**, sadece yeni yazdıklarını koyar. `_id` aynı kalır.
> Tek bir alanı değiştirmek istiyorsan `updateOne` + `$set` kullan.

### Silme

```js
db.musteriler.deleteOne({ ad: "Deniz" })            // ilk eşleşeni sil
db.musteriler.deleteMany({ puan: { $lt: 5 } })      // eşleşenlerin hepsini sil
db.musteriler.deleteMany({})                        // HEPSİNİ sil (SQL: DELETE FROM / TRUNCATE)
db.musteriler.drop()                                // koleksiyonu tamamen kaldır (SQL: DROP TABLE)
```

> ⚠️ `deleteMany({})` onay sormaz ve geri alınamaz. Önce aynı filtreyle `find()` çalıştır, ne silineceğini gör.

| SQL | MongoDB |
|---|---|
| `INSERT INTO ... VALUES` | `insertOne` / `insertMany` |
| `UPDATE ... SET ... WHERE` | `updateOne` / `updateMany` + `$set` |
| `DELETE FROM ... WHERE` | `deleteOne` / `deleteMany` |
| `DELETE FROM` (hepsi) / `TRUNCATE` | `deleteMany({})` |
| `DROP TABLE` | `drop()` |

---

## 20. Aggregation pipeline nedir?

`find()` basit sorgular içindir. Gruplama, hesaplama ve birleştirme için **aggregate** kullanılır.

**Pipeline** (boru hattı), sırayla çalışan **aşamalardan** oluşur. Her aşama bir öncekinin sonucunu alır.

<p align="center">
  <img src="gorseller/aggregation-pipeline.svg" alt="Aggregation pipeline" width="900">
</p>

```js
db.urunler.aggregate([
    { $match: { fiyat: { $gt: 30 } } },          // 1) süz
    { $sort: { fiyat: -1 } },                    // 2) sırala
    { $limit: 3 },                               // 3) ilk 3
    { $project: { _id: 0, ad: 1, fiyat: 1 } }    // 4) alanları seç
])
// Bal 400, Deterjan 250, Peynir 180
```

| Aşama | Ne yapar? | SQL |
|---|---|---|
| `$match` | Süzer | `WHERE` / `HAVING` |
| `$group` | Gruplar ve hesaplar | `GROUP BY` |
| `$sort` | Sıralar | `ORDER BY` |
| `$limit` / `$skip` | Sınırlar / atlar | `LIMIT` / `OFFSET` |
| `$project` | Alanları seçer, hesaplar | `SELECT` listesi |
| `$lookup` | Başka koleksiyonla birleştirir | `JOIN` |
| `$unwind` | Diziyi açar | - |
| `$count` | Sayar | `COUNT(*)` |

> Compass'ta **Aggregations** sekmesinde pipeline'ı aşama aşama kurabilirsin.
> Her aşamanın yanında o aşamadan sonraki sonuç görünür. Öğrenirken çok işe yarar.

---

## 21. $group: gruplama

```js
// SQL: SELECT unvan, COUNT(*) AS toplam FROM personel GROUP BY unvan
db.personel.aggregate([
    { $group: { _id: "$unvan", toplam: { $sum: 1 } } }
])
// { _id: 'Bay', toplam: 4 }, { _id: 'Bayan', toplam: 4 }
```

- `_id`: **neye göre** gruplanacağı. Alan adının başına `$` konur: `"$unvan"`
- `$` ile başlayan değer "bu alanın değeri" demektir. `"$fiyat"` → dokümanın fiyatı.
- `{ $sum: 1 }`: her doküman için 1 ekle, yani **say**.

### Toplama operatörleri

| Operatör | Anlamı |
|---|---|
| `$sum: 1` | Say |
| `$sum: "$alan"` | Topla |
| `$avg` | Ortalama |
| `$min` / `$max` | En küçük / en büyük |
| `$push` | Değerleri diziye topla |
| `$first` / `$last` | İlk / son değer |

```js
db.urunler.aggregate([
    { $group: {
        _id: "$kategori_id",
        urun_sayisi: { $sum: 1 },
        ortalama_fiyat: { $avg: "$fiyat" },
        en_ucuz: { $min: "$fiyat" },
        en_pahali: { $max: "$fiyat" },
        toplam_stok: { $sum: "$stok" }
    } },
    { $sort: { _id: 1 } }
])
```

### Tüm koleksiyon için tek sonuç: `_id: null`

```js
db.personel.aggregate([
    { $group: { _id: null, toplam_maas: { $sum: "$maas" }, ortalama: { $avg: "$maas" } } }
])
// { _id: null, toplam_maas: 301000, ortalama: 37625 }
```

### Gruplamadan sonra süzme (HAVING)

`$group`'tan **sonra** gelen `$match`, SQL'deki `HAVING` gibi çalışır:

```js
// 3 veya daha fazla siparişi olan personel
db.siparisler.aggregate([
    { $group: { _id: "$personel_id", siparis_sayisi: { $sum: 1 } } },
    { $match: { siparis_sayisi: { $gte: 3 } } },
    { $sort: { siparis_sayisi: -1 } }
])
// personel 1: 4, personel 2: 4, personel 3: 3
```

### Aylara göre gruplama

```js
db.siparisler.aggregate([
    { $group: { _id: { $month: "$tarih" }, siparis: { $sum: 1 }, toplam_adet: { $sum: "$adet" } } },
    { $sort: { _id: 1 } }
])
// 1. ay: 3 sipariş, 17 adet ...
```

---

## 22. $project ve ifadeler

`$project` ile alan seçilir, yeni alan hesaplanır.

```js
db.urunler.aggregate([
    { $project: {
        _id: 0,
        ad: 1,
        fiyat: 1,
        kdvli: { $round: [{ $multiply: ["$fiyat", 1.2] }, 2] },
        durum: { $cond: { if: { $eq: ["$stok", 0] }, then: "Tükendi", else: "Var" } }
    } }
])
// { ad: 'Çay', fiyat: 45, kdvli: 54, durum: 'Var' } ...
```

### Sık kullanılan ifadeler

| İfade | Ne yapar? | SQL karşılığı |
|---|---|---|
| `{ $concat: ["$ad", " ", "$soyad"] }` | Metin birleştirir | `CONCAT` |
| `{ $toUpper: "$ad" }` / `$toLower` | Büyük / küçük harf | `UPPER` / `LOWER` |
| `{ $substrCP: ["$ad", 0, 3] }` | Metnin bir kısmı | `SUBSTRING` |
| `{ $strLenCP: "$ad" }` | Metin uzunluğu | `LEN` / `LENGTH` |
| `{ $add: [a, b] }`, `$subtract`, `$multiply`, `$divide` | Dört işlem | `+ - * /` |
| `{ $round: [sayı, 2] }` | Yuvarlar | `ROUND` |
| `{ $ifNull: ["$alan", "yerine"] }` | Boşsa başka değer | `COALESCE` |
| `{ $cond: { if, then, else } }` | Koşul | `CASE WHEN` / `IF` |
| `{ $switch: { branches, default } }` | Çok koşul | `CASE WHEN ... WHEN ...` |

### Metin birleştirme

```js
db.personel.aggregate([
    { $project: { _id: 0, ad_soyad: { $concat: ["$ad", " ", "$soyad"] }, il: "$adres.il" } }
])
// { ad_soyad: 'Ahmet Yılmaz', il: 'İstanbul' } ...
```

> ⚠️ `$toUpper` Türkçe harfleri doğru çevirmez: `Ayşe` → `AYşE`, `Elif` → `ELIF`.
> Türkçe büyük harf gerekiyorsa bu işi uygulama tarafında (C#, JavaScript) yap.

### Çok koşul: $switch

```js
db.urunler.aggregate([
    { $project: { _id: 0, ad: 1, fiyat: 1, seviye: { $switch: {
        branches: [
            { case: { $lt: ["$fiyat", 50] },  then: "Ucuz" },
            { case: { $lt: ["$fiyat", 200] }, then: "Orta" }
        ],
        default: "Pahalı"
    } } } }
])
```

### Tarih ifadeleri

```js
db.personel.aggregate([
    { $project: {
        _id: 0, ad: 1,
        dogum_yili: { $year: "$dogum_tarihi" },
        tarih_metin: { $dateToString: { format: "%d.%m.%Y", date: "$dogum_tarihi" } },
        yas: { $dateDiff: { startDate: "$dogum_tarihi", endDate: "$$NOW", unit: "year" } }
    } }
])
// { ad: 'Ahmet', dogum_yili: 1960, tarih_metin: '12.03.1960', yas: 66 } ...
```

| İfade | Sonuç |
|---|---|
| `$year`, `$month`, `$dayOfMonth` | Yıl, ay, gün |
| `$dateToString` | Tarihi metne çevirir. `%d` gün, `%m` ay, `%Y` yıl |
| `$dateDiff` | İki tarih arasındaki fark (`year`, `month`, `day`...) |
| `$$NOW` | Şu anki tarih ve saat (SQL: `GETDATE()` / `NOW()`) |

---

## 23. $unwind: diziyi açma

`$unwind`, bir dizideki **her eleman için ayrı bir doküman** üretir.

```js
// Önce: { ad: "Çay", etiketler: ["sıcak", "paket"] }
// Sonra: { ad: "Çay", etiketler: "sıcak" } ve { ad: "Çay", etiketler: "paket" }
```

Her etikette kaç ürün var?

```js
db.urunler.aggregate([
    { $unwind: "$etiketler" },
    { $group: { _id: "$etiketler", urun_sayisi: { $sum: 1 } } },
    { $sort: { urun_sayisi: -1 } }
])
// kahvaltı: 3, paket: 3, soğuk: 3, tatlı: 2, donuk: 1, sıcak: 1, tuzlu: 1
```

> Dizisi olmayan dokümanlar (Deterjan gibi) `$unwind`'dan sonra **kaybolur**.
> Kalsınlar istiyorsan: `{ $unwind: { path: "$etiketler", preserveNullAndEmptyArrays: true } }`

---

## 24. $lookup: koleksiyon birleştirme

`$lookup`, SQL'deki **LEFT JOIN**'in karşılığıdır.

<p align="center">
  <img src="gorseller/lookup.svg" alt="$lookup" width="900">
</p>

```js
db.urunler.aggregate([
    { $lookup: {
        from: "kategoriler",          // hangi koleksiyonla
        localField: "kategori_id",    // bu koleksiyondaki alan
        foreignField: "_id",          // diğer koleksiyondaki alan
        as: "kategori"                // sonucun yazılacağı alan
    } },
    { $project: { _id: 0, ad: 1, fiyat: 1, kategori: "$kategori.ad" } }
])
// { ad: 'Çay', fiyat: 45, kategori: [ 'İçecek' ] } ...
```

Sonuç **dizi** olarak gelir: `[ 'İçecek' ]`. Diziyi tek değere çevirmek için arkasına `$unwind` eklenir:

```js
db.urunler.aggregate([
    { $lookup: { from: "kategoriler", localField: "kategori_id", foreignField: "_id", as: "kategori" } },
    { $unwind: { path: "$kategori", preserveNullAndEmptyArrays: true } },
    { $project: { _id: 0, urun: "$ad", kategori: "$kategori.ad", fiyat: 1 } }
])
```

| `$unwind` ayarı | Sonuç | SQL |
|---|---|---|
| `preserveNullAndEmptyArrays: true` | 13 ürün (Defter de gelir) | `LEFT JOIN` |
| Varsayılan (yazılmazsa) | 12 ürün (Defter gelmez) | `INNER JOIN` |

### Üç koleksiyon birleştirme

```js
// Hangi personel, hangi tarihte, hangi üründen, kaç liralık sattı?
db.siparisler.aggregate([
    { $lookup: { from: "personel", localField: "personel_id", foreignField: "_id", as: "p" } },
    { $lookup: { from: "urunler",  localField: "urun_id",     foreignField: "_id", as: "u" } },
    { $unwind: "$p" },
    { $unwind: "$u" },
    { $project: {
        _id: 0,
        tarih: { $dateToString: { format: "%Y-%m-%d", date: "$tarih" } },
        personel: { $concat: ["$p.ad", " ", "$p.soyad"] },
        urun: "$u.ad",
        adet: 1,
        tutar: { $multiply: ["$adet", "$u.fiyat"] }
    } },
    { $sort: { tarih: 1 } }
])
// { adet: 10, tarih: '2025-01-05', personel: 'Ahmet Yılmaz', urun: 'Çay', tutar: 450 } ...
```

### Personel başına toplam satış

```js
db.siparisler.aggregate([
    { $lookup: { from: "urunler", localField: "urun_id", foreignField: "_id", as: "u" } },
    { $unwind: "$u" },
    { $group: { _id: "$personel_id", ciro: { $sum: { $multiply: ["$adet", "$u.fiyat"] } } } },
    { $lookup: { from: "personel", localField: "_id", foreignField: "_id", as: "p" } },
    { $unwind: "$p" },
    { $project: { _id: 0, personel: { $concat: ["$p.ad", " ", "$p.soyad"] }, ciro: 1 } },
    { $sort: { ciro: -1 } }
])
// Ahmet Yılmaz 2090, Ayşe Demir 1370, Mehmet Kaya 1000 ...
```

### Hiç satılmamış ürünler

```js
db.urunler.aggregate([
    { $lookup: { from: "siparisler", localField: "_id", foreignField: "urun_id", as: "s" } },
    { $match: { s: { $size: 0 } } },          // eşleşen sipariş dizisi boş olanlar
    { $project: { _id: 0, ad: 1 } }
])
// Defter
```

> `$lookup` çok kullanılıyorsa veriyi **gömmeyi** düşün. Bkz. [27. bölüm](#27-gömme-mi-referans-mı).

---

## 25. $out ve View

### $out: sonucu koleksiyona kaydet

```js
db.urunler.aggregate([
    { $group: { _id: "$kategori_id", urun_sayisi: { $sum: 1 } } },
    { $out: "kategori_ozet" }           // sonuç kategori_ozet koleksiyonuna yazılır
])
db.kategori_ozet.find()
```

`$out` her zaman **en son** aşamadır. Koleksiyon varsa **üzerine yazar**.

### View

View, kayıtlı bir aggregate'tir. Veri tutmaz, her açılışta yeniden çalışır.

```js
db.createView("urun_kategori", "urunler", [
    { $lookup: { from: "kategoriler", localField: "kategori_id", foreignField: "_id", as: "k" } },
    { $unwind: { path: "$k", preserveNullAndEmptyArrays: true } },
    { $project: { _id: 0, urun: "$ad", kategori: "$k.ad", fiyat: 1 } }
])

db.urun_kategori.find()                          // koleksiyon gibi okunur
db.urun_kategori.find({ kategori: "İçecek" })
db.urun_kategori.drop()                          // view'i siler
```

> View'e veri eklenemez, sadece okunur. Compass'ta view'ler sol ağaçta farklı bir simgeyle görünür.

---

## 26. Pencere işlemleri: $setWindowFields

SQL'deki `RANK() OVER (...)` ve `SUM() OVER (...)` gibi işlemler içindir.

```js
// Her kategoride ürünleri fiyata göre sırala, sıra numarası ver
db.urunler.aggregate([
    { $match: { kategori_id: { $ne: null } } },
    { $setWindowFields: {
        partitionBy: "$kategori_id",      // SQL: PARTITION BY
        sortBy: { fiyat: -1 },            // SQL: ORDER BY
        output: { sira: { $rank: {} } }   // SQL: RANK()
    } },
    { $project: { _id: 0, kategori_id: 1, ad: 1, fiyat: 1, sira: 1 } }
])
// kategori 2: Cips 1, Bisküvi 2 | kategori 3: Peynir 1, Süt 2 ...
```

Birikimli toplam:

```js
db.siparisler.aggregate([
    { $setWindowFields: {
        sortBy: { tarih: 1 },
        output: { birikimli_adet: { $sum: "$adet", window: { documents: ["unbounded", "current"] } } }
    } },
    { $project: { _id: 1, adet: 1, birikimli_adet: 1 } }
])
// adet 10 -> 10, adet 5 -> 15, adet 2 -> 17, adet 1 -> 18 ...
```

---

## 27. Gömme mi, referans mı?

MongoDB'de en önemli tasarım kararı budur.

<p align="center">
  <img src="gorseller/gomme-referans.svg" alt="Gömme ve referans" width="900">
</p>

| | Gömme (embedding) | Referans |
|---|---|---|
| Nasıl? | Veri dokümanın içinde | Başka koleksiyondaki dokümanın `_id`'si tutulur |
| Örnek | `personel.adres` | `siparisler.personel_id` |
| Okuma | Tek sorgu, hızlı | `$lookup` gerekir |
| Ne zaman? | Veri birlikte okunuyor, küçük ve az değişiyor | Veri paylaşılıyor, büyüyor veya ayrı güncelleniyor |

**Örnekler:**
- Kişinin adresi, telefonları → **göm**. Hep kişiyle birlikte okunur.
- Siparişin ürünü → **referans**. Aynı ürün yüzlerce siparişte geçer. Fiyat değişince tek yerden güncellenir.
- Blog yazısının yorumları → az yorum varsa **göm**, binlerce yorum olabilirse **referans**.

> Bir dokümanın en büyük boyutu **16 MB**'dır. Sınırsız büyüyebilecek diziler gömülmemelidir.

---

## 28. Index

Index, aramaları hızlandırır. Kitabın sonundaki **dizin** gibidir.

```js
db.urunler.getIndexes()                                // index'leri listele (_id index'i hep vardır)

db.urunler.createIndex({ ad: 1 })                      // ad alanına artan index
db.urunler.createIndex({ kategori_id: 1, fiyat: -1 })  // birleşik index
db.kategoriler.createIndex({ ad: 1 }, { unique: true, name: "ux_kategori_ad" })   // aynı ad 2 kez olamaz

db.urunler.dropIndex("ad_1")                           // index'i sil
```

Otomatik index adı alan adı ve yönden oluşur: `{ ad: 1 }` → `ad_1`

### Unique index

```js
db.kategoriler.insertOne({ _id: 99, ad: "İçecek" })
// E11000 duplicate key error ... index: ux_kategori_ad dup key: { ad: "İçecek" }
```

### explain: index kullanılıyor mu?

```js
db.urunler.find({ ad: "Süt" }).explain().queryPlanner.winningPlan
```

| Sonuçta görünen | Anlamı |
|---|---|
| `IXSCAN` | Index kullanıldı (hızlı) |
| `COLLSCAN` | Tüm koleksiyon tek tek tarandı (büyük veride yavaş) |

> Compass'ta **Indexes** sekmesinden **Create Index** ile de index oluşturabilirsin.
> Filtre kutusunun yanındaki **Explain** düğmesi de aynı bilgiyi görsel olarak gösterir.

---

## 29. Şema doğrulama

MongoDB normalde **her dokümanı kabul eder**. Yanlış yazılmış bir alan adı bile hata vermez.
Kural koymak için koleksiyona **validator** eklenir.

```js
db.createCollection("ogrenciler", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["ad", "yas"],                               // zorunlu alanlar
            properties: {
                ad:  { bsonType: "string" },
                yas: { bsonType: "int", minimum: 0, maximum: 120 },
                email: { bsonType: "string", pattern: "@" }
            }
        }
    }
})

db.ogrenciler.insertOne({ ad: "Ali", yas: 20 })      // başarılı
db.ogrenciler.insertOne({ ad: "Veli" })              // HATA: Document failed validation (yas yok)
db.ogrenciler.insertOne({ ad: "Ayşe", yas: 150 })    // HATA: Document failed validation (120'den büyük)
```

| `$jsonSchema` | SQL karşılığı |
|---|---|
| `required` | `NOT NULL` |
| `bsonType` | Veri tipi |
| `minimum` / `maximum` | `CHECK` |
| `pattern` | Metin kalıbı (regex) |
| `enum: ["Bay", "Bayan"]` | `CHECK (unvan IN (...))` |

> Compass'ta koleksiyonun **Validation** sekmesinden kuralları görebilir ve değiştirebilirsin.

---

## 30. Transaction

**Tek bir dokümandaki** değişiklik MongoDB'de zaten "ya hep ya hiç" çalışır.
Bu yüzden iç içe doküman kullanan tasarımlarda transaction'a daha az ihtiyaç olur.

**Birden çok dokümanı** birlikte değiştirmek için transaction kullanılır:

```js
const session = db.getMongo().startSession();
const s = session.getDatabase("magazadb");

session.startTransaction();
try {
    s.urunler.updateOne({ _id: 1 }, { $inc: { stok: -10 } });
    s.siparisler.insertOne({ _id: 16, personel_id: 1, urun_id: 1, adet: 10, tarih: new Date() });
    session.commitTransaction();          // ikisi de kalıcı olur
} catch (e) {
    session.abortTransaction();           // ikisi de geri alınır
    print("Geri alındı: " + e.message);
} finally {
    session.endSession();
}
```

> ⚠️ **Transaction, tek sunucuyla (standalone) kurulan MongoDB'de çalışmaz.**
> Varsayılan Windows kurulumu standalone'dur. Bu kodu çalıştırırsan şu hatayı alırsın:
> `This MongoDB deployment does not support retryable writes.`
>
> Transaction için sunucunun **replica set** (yedekli küme) olarak çalışması gerekir.
> Gerçek projelerde kullanılan **MongoDB Atlas** (bulut) her zaman replica set'tir.
> Ders için kodun mantığını anlaman yeterli.

---

## 31. Kullanıcı ve yetki

Varsayılan kurulumda **şifre yoktur**. mongosh açılışındaki
`Access control is not enabled for the database` uyarısı bunu söyler.

### Kullanıcı oluşturma

```js
use magazadb
db.createUser({
    user: "okuyucu",
    pwd: "Okuyucu123!",
    roles: [{ role: "read", db: "magazadb" }]
})

db.getUsers()                                                              // kullanıcıları listele
db.grantRolesToUser("okuyucu", [{ role: "readWrite", db: "magazadb" }])    // yetki ver
db.revokeRolesFromUser("okuyucu", [{ role: "readWrite", db: "magazadb" }]) // yetki al
db.changeUserPassword("okuyucu", "YeniSifre456!")                          // şifre değiştir
db.dropUser("okuyucu")                                                     // sil
```

| Rol | Ne yapabilir? |
|---|---|
| `read` | Sadece okur |
| `readWrite` | Okur, ekler, günceller, siler |
| `dbAdmin` | Index, istatistik gibi yönetim işleri |
| `userAdmin` | Kullanıcı ve rol yönetimi |
| `root` | Her şey (sadece `admin` veritabanında) |

### Şifreyi zorunlu yapma (isteğe bağlı)

Kullanıcı oluşturmak tek başına şifreyi zorunlu yapmaz. Zorunlu yapmak için:

1. Önce **yönetici** kullanıcı oluştur. Bu adımı atlarsan sunucuya giremezsin.
   ```js
   use admin
   db.createUser({ user: "yonetici", pwd: passwordPrompt(), roles: ["root"] })
   ```
   `passwordPrompt()` şifreyi ekranda göstermeden sorar.
2. `C:\Program Files\MongoDB\Server\9.0\bin\mongod.cfg` dosyasını **yönetici olarak** Not Defteri ile aç. Sonuna ekle:
   ```yaml
   security:
     authorization: enabled
   ```
3. `services.msc` > **MongoDB Server** > sağ tık > **Yeniden Başlat**.
4. Artık şifreyle bağlanılır:
   - mongosh: `mongosh -u yonetici -p --authenticationDatabase admin`
   - Compass URI: `mongodb://yonetici:SIFRE@localhost:27017/?authSource=admin`

> ⚠️ Yönetici şifresini unutursan 2. adımdaki satırları silip servisi yeniden başlatman gerekir.
> Kendi bilgisayarında öğrenirken şifreyi açmak zorunda değilsin.

---

## 32. Yedekleme, dışa ve içe aktarma

### Compass ile (en kolay)

**Dışa aktarma:** Koleksiyonu aç > **EXPORT DATA** > **Export the full collection** > **JSON** veya **CSV** seç > **Export**.

**İçe aktarma:** Koleksiyonu aç > **ADD DATA** > **Import JSON or CSV file** > dosyayı seç > **Import**.

> Filtre kutusuna bir sorgu yazdıysan, **Export query results** ile sadece o sonuçları dışa aktarabilirsin.

### Komut satırı araçları

Bu araçlar sunucuyla **gelmez**. [MongoDB Database Tools](https://www.mongodb.com/try/download/database-tools) adresinden ayrıca indirilir.
Komutlar **mongosh içine değil**, Komut İstemi'ne (cmd) yazılır.

```bash
# Tüm veritabanını yedekle (klasör olarak)
mongodump --db magazadb --out C:\yedek

# Yedeği geri yükle
mongorestore --db magazadb C:\yedek\magazadb

# Tek koleksiyonu JSON olarak dışa aktar
mongoexport --db magazadb --collection urunler --out urunler.json --jsonArray

# JSON dosyasını içe aktar
mongoimport --db magazadb --collection urunler --file urunler.json --jsonArray
```

| Araç | Ne için? |
|---|---|
| `mongodump` / `mongorestore` | Yedekleme ve geri yükleme (tüm veritabanı, tür bilgisi korunur) |
| `mongoexport` / `mongoimport` | JSON / CSV ile veri alışverişi (Excel'e aktarmak gibi) |

---

## 33. Sık karşılaşılan hatalar

| Hata / durum | Sebep | Çözüm |
|---|---|---|
| `connect ECONNREFUSED 127.0.0.1:27017` | Sunucu çalışmıyor | `services.msc` > **MongoDB Server** > Başlat |
| `'mongosh' is not recognized...` | mongosh kurulu değil veya PATH'te yok | mongosh'u kur, Komut İstemi'ni kapatıp yeniden aç |
| `ReferenceError: Ahmet is not defined` | Metin tırnaksız yazıldı | `{ ad: "Ahmet" }` |
| `SyntaxError: Unexpected token, expected ","` | Noktalı alan tırnaksız yazıldı | `{ "adres.il": "İstanbul" }` |
| `E11000 duplicate key error` | Aynı `_id` veya unique alan ikinci kez eklendi | Farklı değer ver veya `_id`'yi hiç yazma |
| `Update document requires atomic operators` | `updateOne`'da `$set` unutuldu | `{ $set: { fiyat: 50 } }` |
| `Document failed validation` | Şema kuralına uymayan doküman | Eksik veya hatalı alanı düzelt |
| `does not support retryable writes` | Standalone sunucuda transaction | Replica set gerekir ([30. bölüm](#30-transaction)) |
| Sorgu **hata vermiyor ama boş** dönüyor | Koleksiyon veya alan adı yanlış yazıldı: `db.urunlr.find()` | `show collections` ile adı kontrol et. MongoDB yanlış adda hata vermez |
| `find({ _id: "1" })` boş dönüyor | `_id` sayı ama metin olarak arandı | Tırnaksız yaz: `{ _id: 1 }` |
| Türkçe harfler `$toUpper` ile bozuk | `$toUpper` sadece İngilizce harfleri çevirir | Büyük harf işini uygulamada yap |
| mongosh `...` gösterip bekliyor | Parantez veya tırnak kapanmadı | Eksik `)`, `}` veya `]`'yi yaz ya da `Ctrl + C` |

> En sinsi hata, **yazım hatasının hata vermemesidir.** `db.Urunler.find()` boş döner, çünkü `Urunler` diye bir koleksiyon yoktur.
> `insertOne` ile yanlış adlı bir koleksiyona yazarsan MongoDB o adla **yeni koleksiyon oluşturur**.

---

## 34. Alıştırmalar

Önce kendin dene, sonra cevaba bak. Tüm sorular `magazadb` üzerindedir.

**1.** Fiyatı 50 ile 200 arasında olan ürünlerin adını ve fiyatını, ucuzdan pahalıya listele.

<details><summary>Cevap</summary>

```js
db.urunler.find({ fiyat: { $gte: 50, $lte: 200 } }, { _id: 0, ad: 1, fiyat: 1 }).sort({ fiyat: 1 })
// Ton Balığı 90, Pizza 120, Zeytin 150, Peynir 180
```
</details>

**2.** Adı "e" harfiyle biten personeli listele.

<details><summary>Cevap</summary>

```js
db.personel.find({ ad: /e$/ }, { _id: 0, ad: 1, soyad: 1 })
// Ayşe
```
</details>

**3.** İstanbul'da oturan personelin adını, soyadını ve ilçesini listele.

<details><summary>Cevap</summary>

```js
db.personel.find({ "adres.il": "İstanbul" }, { _id: 0, ad: 1, soyad: 1, "adres.ilce": 1 })
// Ahmet (Kadıköy), Zeynep (Beşiktaş), Kerem (Üsküdar)
```
</details>

**4.** Stoğu biten (0) ürünleri ve etiketi hiç olmayan ürünleri ayrı ayrı listele.

<details><summary>Cevap</summary>

```js
db.urunler.find({ stok: 0 })                         // Kekik
db.urunler.find({ etiketler: { $exists: false } })   // Deterjan, Ton Balığı, Kekik, Defter
```
</details>

**5.** "kahvaltı" etiketli kaç ürün var?

<details><summary>Cevap</summary>

```js
db.urunler.countDocuments({ etiketler: "kahvaltı" })
// 3
```
</details>

**6.** Her ildeki personel sayısını ve ortalama maaşı, kişi sayısına göre azalan sırada listele.

<details><summary>Cevap</summary>

```js
db.personel.aggregate([
    { $group: { _id: "$adres.il", kisi: { $sum: 1 }, ort_maas: { $avg: "$maas" } } },
    { $sort: { kisi: -1 } }
])
// İstanbul 3 kişi 46000, Ankara 2 kişi 36500, İzmir 2 kişi 31000, Bursa 1 kişi 28000
```
</details>

**7.** Ürünleri kategori adıyla birlikte listele. Kategorisi olmayan ürün de gelsin, kategorisi "Yok" yazsın.

<details><summary>Cevap</summary>

```js
db.urunler.aggregate([
    { $lookup: { from: "kategoriler", localField: "kategori_id", foreignField: "_id", as: "k" } },
    { $unwind: { path: "$k", preserveNullAndEmptyArrays: true } },
    { $project: { _id: 0, ad: 1, kategori: { $ifNull: ["$k.ad", "Yok"] } } }
])
```
</details>

**8.** Toplamda 10 adetten fazla satılan ürünlerin adını ve toplam adedini listele.

<details><summary>Cevap</summary>

```js
db.siparisler.aggregate([
    { $group: { _id: "$urun_id", toplam_adet: { $sum: "$adet" } } },
    { $match: { toplam_adet: { $gt: 10 } } },
    { $lookup: { from: "urunler", localField: "_id", foreignField: "_id", as: "u" } },
    { $unwind: "$u" },
    { $project: { _id: 0, urun: "$u.ad", toplam_adet: 1 } },
    { $sort: { toplam_adet: -1 } }
])
// Ayran 20, Çay 16, Bisküvi 15, Süt 12
```
</details>

**9.** Kekik'in stoğunu 25 yap. Sonra İçecek kategorisindeki (kategori_id: 1) tüm ürünlerin fiyatını 5 TL artır.

<details><summary>Cevap</summary>

```js
db.urunler.updateOne({ ad: "Kekik" }, { $set: { stok: 25 } })
db.urunler.updateMany({ kategori_id: 1 }, { $inc: { fiyat: 5 } })
```
</details>

**10.** Tüm personele `aktif: true` alanı ekle. Sonra 1965'ten önce doğanları `aktif: false` yap.

<details><summary>Cevap</summary>

```js
db.personel.updateMany({}, { $set: { aktif: true } })
db.personel.updateMany({ dogum_tarihi: { $lt: new Date("1965-01-01") } }, { $set: { aktif: false } })
db.personel.find({}, { _id: 0, ad: 1, aktif: 1 })
// Ahmet ve Zeynep false, diğerleri true
```
</details>

> 9 ve 10. sorular veriyi değiştirir. Örnek verileri baştan kurmak için `mongodb_ozet.js` dosyasındaki **BÖLÜM 0**'ı tekrar çalıştır.

---

## 35. Hızlı başvuru: SQL ve MongoDB

| İş | SQL | MongoDB |
|---|---|---|
| Hepsini getir | `SELECT * FROM urunler` | `db.urunler.find()` |
| Alan seç | `SELECT ad, fiyat FROM urunler` | `db.urunler.find({}, { ad: 1, fiyat: 1 })` |
| Eşitlik | `WHERE unvan = 'Bay'` | `find({ unvan: "Bay" })` |
| Büyük | `WHERE fiyat > 100` | `find({ fiyat: { $gt: 100 } })` |
| Arasında | `WHERE fiyat BETWEEN 30 AND 100` | `find({ fiyat: { $gte: 30, $lte: 100 } })` |
| IN | `WHERE id IN (1, 2)` | `find({ _id: { $in: [1, 2] } })` |
| AND | `WHERE a = 1 AND b = 2` | `find({ a: 1, b: 2 })` |
| OR | `WHERE a = 1 OR b = 2` | `find({ $or: [{ a: 1 }, { b: 2 }] })` |
| LIKE | `WHERE ad LIKE 'A%'` | `find({ ad: /^A/ })` |
| IS NULL | `WHERE kategori_id IS NULL` | `find({ kategori_id: null })` |
| Sırala | `ORDER BY fiyat DESC` | `.sort({ fiyat: -1 })` |
| İlk n | `LIMIT 3` / `TOP 3` | `.limit(3)` |
| Say | `SELECT COUNT(*) FROM urunler` | `db.urunler.countDocuments()` |
| DISTINCT | `SELECT DISTINCT unvan FROM personel` | `db.personel.distinct("unvan")` |
| GROUP BY | `SELECT unvan, COUNT(*) ... GROUP BY unvan` | `aggregate([{ $group: { _id: "$unvan", n: { $sum: 1 } } }])` |
| HAVING | `HAVING COUNT(*) > 2` | `$group`'tan sonra `{ $match: { n: { $gt: 2 } } }` |
| JOIN | `LEFT JOIN kategoriler k ON ...` | `{ $lookup: { from, localField, foreignField, as } }` |
| Ekle | `INSERT INTO ... VALUES (...)` | `insertOne({ ... })` |
| Güncelle | `UPDATE ... SET fiyat = 50 WHERE id = 1` | `updateOne({ _id: 1 }, { $set: { fiyat: 50 } })` |
| Artır | `SET stok = stok + 5` | `{ $inc: { stok: 5 } }` |
| Sil | `DELETE FROM ... WHERE id = 1` | `deleteOne({ _id: 1 })` |
| Tablo sil | `DROP TABLE urunler` | `db.urunler.drop()` |
| Index | `CREATE INDEX ix ON urunler(ad)` | `db.urunler.createIndex({ ad: 1 })` |
| View | `CREATE VIEW v AS SELECT ...` | `db.createView("v", "urunler", [ ... ])` |
| Şimdiki zaman | `GETDATE()` / `NOW()` | `new Date()` / `$$NOW` |
