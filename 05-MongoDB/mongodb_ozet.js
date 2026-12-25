/* =====================================================================
   MongoDB KONU ÖZETİ  -  çalıştırılabilir örnekler
   Konu anlatımı: README.md

   NASIL KULLANILIR?
   1) Compass'ta alttaki >_MONGOSH sekmesini aç (veya masaüstünden mongosh'u aç).
   2) Komutları bölüm bölüm kopyala, yapıştır, Enter'a bas.
   3) Önce BÖLÜM 0'ı çalıştır: magazadb veritabanı ve örnek veriler kurulur.

   Dosyanın tamamını tek seferde çalıştırmak için mongosh'a şunu yaz:
       load("C:/Users/KULLANICI/Desktop/VeriTabanlari/04-MongoDB/mongodb_ozet.js")

   Not: MongoDB'de büyük/küçük harf ÖNEMLİDİR. db.Urunler ile db.urunler farklıdır.
   Sürüm: MongoDB 9.0, mongosh 2.x
   ===================================================================== */


/* =====================================================================
   BÖLÜM 0: HAZIRLIK (örnek veritabanını kurar)
   ===================================================================== */

// mongosh'a elle yazarken:  use magazadb
// Dosyadan çalıştırırken "use" çalışmaz, onun yerine bu satır kullanılır:
db = db.getSiblingDB("magazadb");

// Veritabanını sıfırla (her şeyi siler, baştan kurar)
db.dropDatabase();

// ---------------- kategoriler ----------------
db.kategoriler.insertMany([
    { _id: 1, ad: "İçecek" },
    { _id: 2, ad: "Atıştırmalık" },
    { _id: 3, ad: "Süt Ürünleri" },
    { _id: 4, ad: "Temizlik" },
    { _id: 5, ad: "Kahvaltılık" },
    { _id: 6, ad: "Dondurulmuş" },
    { _id: 7, ad: "Konserve" },
    { _id: 8, ad: "Baharat" },
    { _id: 9, ad: "Kırtasiye" }
]);

// ---------------- urunler ----------------
// etiketler: dizi (array). Bazı ürünlerde hiç yok, bu MongoDB'de sorun değildir.
db.urunler.insertMany([
    { _id: 1,  ad: "Çay",        kategori_id: 1,    fiyat: 45,  stok: 100, etiketler: ["sıcak", "paket"] },
    { _id: 2,  ad: "Ayran",      kategori_id: 1,    fiyat: 15,  stok: 200, etiketler: ["soğuk"] },
    { _id: 3,  ad: "Cips",       kategori_id: 2,    fiyat: 30,  stok: 150, etiketler: ["paket", "tuzlu"] },
    { _id: 4,  ad: "Bisküvi",    kategori_id: 2,    fiyat: 20,  stok: 300, etiketler: ["paket", "tatlı"] },
    { _id: 5,  ad: "Süt",        kategori_id: 3,    fiyat: 35,  stok: 80,  etiketler: ["soğuk"] },
    { _id: 6,  ad: "Peynir",     kategori_id: 3,    fiyat: 180, stok: 40,  etiketler: ["soğuk", "kahvaltı"] },
    { _id: 7,  ad: "Deterjan",   kategori_id: 4,    fiyat: 250, stok: 25 },
    { _id: 8,  ad: "Bal",        kategori_id: 5,    fiyat: 400, stok: 15,  etiketler: ["kahvaltı", "tatlı"] },
    { _id: 9,  ad: "Zeytin",     kategori_id: 5,    fiyat: 150, stok: 60,  etiketler: ["kahvaltı"] },
    { _id: 10, ad: "Pizza",      kategori_id: 6,    fiyat: 120, stok: 30,  etiketler: ["donuk"] },
    { _id: 11, ad: "Ton Balığı", kategori_id: 7,    fiyat: 90,  stok: 50 },
    { _id: 12, ad: "Kekik",      kategori_id: 8,    fiyat: 20,  stok: 0 },
    { _id: 13, ad: "Defter",     kategori_id: null, fiyat: 40,  stok: 70 }      // kategorisi yok
]);

// ---------------- personel ----------------
// adres: iç içe doküman (embedded document)
db.personel.insertMany([
    { _id: 1, ad: "Ahmet",  soyad: "Yılmaz", unvan: "Bay",   dogum_tarihi: new Date("1960-03-12"), maas: 45000,
      adres: { il: "İstanbul", ilce: "Kadıköy" }, telefonlar: ["0532 000 00 01", "0216 000 00 01"] },
    { _id: 2, ad: "Ayşe",   soyad: "Demir",  unvan: "Bayan", dogum_tarihi: new Date("1985-07-25"), maas: 38000,
      adres: { il: "Ankara", ilce: "Çankaya" },   telefonlar: ["0533 000 00 02"] },
    { _id: 3, ad: "Mehmet", soyad: "Kaya",   unvan: "Bay",   dogum_tarihi: new Date("1990-01-05"), maas: 32000,
      adres: { il: "İzmir", ilce: "Bornova" } },
    { _id: 4, ad: "Zeynep", soyad: "Çelik",  unvan: "Bayan", dogum_tarihi: new Date("1958-11-30"), maas: 52000,
      adres: { il: "İstanbul", ilce: "Beşiktaş" }, telefonlar: ["0534 000 00 04"] },
    { _id: 5, ad: "Burak",  soyad: "Aydın",  unvan: "Bay",   dogum_tarihi: new Date("1995-06-18"), maas: 28000,
      adres: { il: "Bursa", ilce: "Nilüfer" } },
    { _id: 6, ad: "Elif",   soyad: "Şahin",  unvan: "Bayan", dogum_tarihi: new Date("1988-09-02"), maas: 35000,
      adres: { il: "Ankara", ilce: "Keçiören" } },
    { _id: 7, ad: "Kerem",  soyad: "Arslan", unvan: "Bay",   dogum_tarihi: new Date("1970-04-22"), maas: 41000,
      adres: { il: "İstanbul", ilce: "Üsküdar" } },
    { _id: 8, ad: "Ebru",   soyad: "Koç",    unvan: "Bayan", dogum_tarihi: new Date("1992-12-14"), maas: 30000,
      adres: { il: "İzmir", ilce: "Karşıyaka" } }
]);

// ---------------- kargo ----------------
db.kargo.insertMany([
    { _id: 1, firma_adi: "Hızlı Kargo", telefon: "0212 111 11 11" },
    { _id: 2, firma_adi: "Deniz Kargo", telefon: "0216 222 22 22" }
]);

// ---------------- siparisler ----------------
// personel_id ve urun_id: başka koleksiyondaki dokümanın _id'si (referans)
db.siparisler.insertMany([
    { _id: 1,  personel_id: 1, urun_id: 1,  adet: 10, tarih: new Date("2025-01-05") },
    { _id: 2,  personel_id: 2, urun_id: 3,  adet: 5,  tarih: new Date("2025-01-12") },
    { _id: 3,  personel_id: 1, urun_id: 6,  adet: 2,  tarih: new Date("2025-01-20") },
    { _id: 4,  personel_id: 3, urun_id: 8,  adet: 1,  tarih: new Date("2025-02-03") },
    { _id: 5,  personel_id: 2, urun_id: 7,  adet: 3,  tarih: new Date("2025-02-14") },
    { _id: 6,  personel_id: 4, urun_id: 5,  adet: 12, tarih: new Date("2025-02-20") },
    { _id: 7,  personel_id: 1, urun_id: 10, adet: 4,  tarih: new Date("2025-03-02") },
    { _id: 8,  personel_id: 5, urun_id: 2,  adet: 20, tarih: new Date("2025-03-15") },
    { _id: 9,  personel_id: 3, urun_id: 9,  adet: 2,  tarih: new Date("2025-03-28") },
    { _id: 10, personel_id: 2, urun_id: 1,  adet: 6,  tarih: new Date("2025-04-04") },
    { _id: 11, personel_id: 6, urun_id: 11, adet: 8,  tarih: new Date("2025-04-18") },
    { _id: 12, personel_id: 1, urun_id: 8,  adet: 2,  tarih: new Date("2025-05-09") },
    { _id: 13, personel_id: 4, urun_id: 6,  adet: 3,  tarih: new Date("2025-05-21") },
    { _id: 14, personel_id: 3, urun_id: 4,  adet: 15, tarih: new Date("2025-06-01") },
    { _id: 15, personel_id: 2, urun_id: 12, adet: 10, tarih: new Date("2025-06-11") }
]);

// Kontrol: her koleksiyonda kaç doküman var?
db.kategoriler.countDocuments();   // 9
db.urunler.countDocuments();       // 13
db.personel.countDocuments();      // 8
db.kargo.countDocuments();         // 2
db.siparisler.countDocuments();    // 15


/* =====================================================================
   BÖLÜM 1: OKUMA (find)
   ===================================================================== */

// find(): tüm dokümanlar (SQL: SELECT * FROM urunler)
db.urunler.find();

// findOne(): ilk bulduğu tek doküman
db.urunler.findOne();
db.urunler.findOne({ _id: 3 });

// Projection (2. parametre): hangi alanlar gelsin? 1 = gelsin, 0 = gelmesin
// SQL: SELECT ad, fiyat FROM urunler
db.urunler.find({}, { ad: 1, fiyat: 1 });             // _id her zaman gelir
db.urunler.find({}, { _id: 0, ad: 1, fiyat: 1 });     // _id'yi gizle
db.personel.find({}, { adres: 0, telefonlar: 0 });    // bunlar hariç hepsi

// distinct: tekrar etmeyen değerler (SQL: SELECT DISTINCT unvan FROM personel)
db.personel.distinct("unvan");          // [ 'Bay', 'Bayan' ]
db.personel.distinct("adres.il");


/* =====================================================================
   BÖLÜM 2: FİLTRELEME
   ===================================================================== */

// Eşitlik (SQL: WHERE unvan = 'Bayan')
db.personel.find({ unvan: "Bayan" });

// Karşılaştırma operatörleri: $gt >, $gte >=, $lt <, $lte <=, $ne <>, $eq =
db.urunler.find({ fiyat: { $gt: 100 } });                 // fiyat > 100
db.urunler.find({ stok: { $lte: 30 } });                  // stok <= 30
db.urunler.find({ fiyat: { $ne: 20 } });                  // fiyat <> 20
db.urunler.find({ fiyat: { $gte: 30, $lte: 100 } });      // BETWEEN 30 AND 100

// $in / $nin: listedeki değerlerden biri (SQL: IN / NOT IN)
db.urunler.find({ kategori_id: { $in: [1, 2, 3] } });
db.urunler.find({ kategori_id: { $nin: [1, 2, 3] } });

// AND: virgülle yazmak yeterli
db.urunler.find({ fiyat: { $gt: 30 }, stok: { $gt: 50 } });

// OR: $or bir dizi alır
db.urunler.find({ $or: [{ kategori_id: 1 }, { kategori_id: 2 }] });

// AND + OR birlikte: (kategori 1 VEYA 2) VE fiyat > 20
db.urunler.find({
    $or: [{ kategori_id: 1 }, { kategori_id: 2 }],
    fiyat: { $gt: 20 }
});

// $not ve $nor
db.urunler.find({ fiyat: { $not: { $gt: 100 } } });                // fiyatı 100'den büyük OLMAYANLAR
db.urunler.find({ $nor: [{ kategori_id: 1 }, { stok: 0 }] });      // ikisi de doğru olmayanlar

// null ve $exists
db.urunler.find({ kategori_id: null });                    // null olan VEYA alanı hiç olmayan
db.urunler.find({ etiketler: { $exists: false } });        // etiketler alanı hiç yok
db.urunler.find({ etiketler: { $exists: true } });         // etiketler alanı var

// Regex ile metin arama (SQL: LIKE)
db.personel.find({ ad: /^A/ });          // A ile başlayanlar      (LIKE 'A%')
db.personel.find({ ad: /e/ });           // içinde e geçenler      (LIKE '%e%')
db.personel.find({ ad: /k$/ });          // k ile bitenler         (LIKE '%k')
db.personel.find({ ad: /^a/i });         // i: büyük/küçük harf fark etmez
db.personel.find({ ad: { $regex: "^[AE]" } });   // A veya E ile başlayanlar

// İç içe doküman: nokta ile ulaşılır. Tırnak ZORUNLU.
db.personel.find({ "adres.il": "İstanbul" });
db.personel.find({ "adres.il": "Ankara" }, { _id: 0, ad: 1, "adres.ilce": 1 });

// Dizi sorguları
db.urunler.find({ etiketler: "soğuk" });                         // dizide "soğuk" geçen
db.urunler.find({ etiketler: { $all: ["paket", "tatlı"] } });    // ikisi de geçen
db.urunler.find({ etiketler: { $size: 2 } });                    // tam 2 etiketi olan
db.personel.find({ "telefonlar.1": { $exists: true } });         // en az 2 telefonu olan


/* =====================================================================
   BÖLÜM 3: SIRALAMA, SINIRLAMA, SAYMA
   ===================================================================== */

// sort: 1 = küçükten büyüğe (ASC), -1 = büyükten küçüğe (DESC)
db.urunler.find().sort({ fiyat: 1 });
db.urunler.find().sort({ fiyat: -1 });
db.urunler.find().sort({ kategori_id: 1, fiyat: -1 });

// limit: ilk n doküman (SQL: LIMIT / TOP)
db.urunler.find({}, { _id: 0, ad: 1, fiyat: 1 }).sort({ fiyat: -1 }).limit(3);   // en pahalı 3

// skip: atla. Sayfalama: sayfa 2, sayfada 5 ürün
db.urunler.find().sort({ _id: 1 }).skip(5).limit(5);

// countDocuments: sayma (SQL: COUNT(*))
db.urunler.countDocuments();
db.urunler.countDocuments({ fiyat: { $gt: 100 } });


/* =====================================================================
   BÖLÜM 4: EKLEME, GÜNCELLEME, SİLME
   Bu bölümde ayrı bir "musteriler" koleksiyonu kullanılır.
   Böylece magazadb'deki örnek veriler bozulmaz.
   ===================================================================== */

// Koleksiyon ilk eklemede kendiliğinden oluşur
db.musteriler.insertOne({ ad: "Ali", sehir: "Ankara", puan: 10 });

// _id vermezsen MongoDB otomatik ObjectId üretir
db.musteriler.insertMany([
    { ad: "Veli",  sehir: "İzmir",    puan: 5 },
    { ad: "Selin", sehir: "İstanbul", puan: 20, vip: true },
    { ad: "Can",   sehir: "Ankara" }                        // puan alanı yok: sorun değil
]);

db.musteriler.find();

// updateOne: şarta uyan İLK dokümanı günceller
// $set: alanı değiştirir, alan yoksa ekler
db.musteriler.updateOne({ ad: "Ali" }, { $set: { sehir: "Bursa", telefon: "0555 555 55 55" } });

// updateMany: şarta uyan TÜM dokümanları günceller
db.musteriler.updateMany({ sehir: "Ankara" }, { $set: { bolge: "İç Anadolu" } });

// $inc: sayıyı artırır / azaltır
db.musteriler.updateOne({ ad: "Veli" }, { $inc: { puan: 5 } });      // 5 -> 10
db.musteriler.updateOne({ ad: "Veli" }, { $inc: { puan: -2 } });     // 10 -> 8

// $mul: çarpar
db.musteriler.updateMany({ vip: true }, { $mul: { puan: 2 } });

// $unset: alanı siler
db.musteriler.updateMany({}, { $unset: { bolge: "" } });

// $rename: alanın adını değiştirir
db.musteriler.updateMany({}, { $rename: { sehir: "il" } });

// Dizi işlemleri
db.musteriler.updateOne({ ad: "Selin" }, { $set: { ilgi: ["kitap"] } });
db.musteriler.updateOne({ ad: "Selin" }, { $push: { ilgi: "müzik" } });            // sona ekle
db.musteriler.updateOne({ ad: "Selin" }, { $addToSet: { ilgi: "kitap" } });        // zaten varsa ekleme
db.musteriler.updateOne({ ad: "Selin" }, { $pull: { ilgi: "kitap" } });            // çıkar

// upsert: bulursa güncelle, bulamazsa ekle
db.musteriler.updateOne({ ad: "Deniz" }, { $set: { il: "Antalya", puan: 0 } }, { upsert: true });

// replaceOne: dokümanın tamamını değiştirir (_id hariç). Eski alanlar SİLİNİR.
db.musteriler.replaceOne({ ad: "Can" }, { ad: "Can", il: "Konya", puan: 1 });

db.musteriler.find();

// deleteOne / deleteMany
db.musteriler.deleteOne({ ad: "Deniz" });
db.musteriler.deleteMany({ puan: { $lt: 5 } });
db.musteriler.deleteMany({});            // hepsini sil (SQL: DELETE FROM / TRUNCATE)

// drop: koleksiyonu tamamen kaldırır (SQL: DROP TABLE)
db.musteriler.drop();


/* =====================================================================
   BÖLÜM 5: AGGREGATION (toplama, gruplama, birleştirme)
   aggregate([ aşama1, aşama2, ... ])  Her aşama bir öncekinin sonucunu alır.
   ===================================================================== */

// $match = WHERE, $sort = ORDER BY, $limit = LIMIT, $project = SELECT alanları
db.urunler.aggregate([
    { $match: { fiyat: { $gt: 30 } } },
    { $sort: { fiyat: -1 } },
    { $limit: 3 },
    { $project: { _id: 0, ad: 1, fiyat: 1 } }
]);

// $group: gruplama. _id: neye göre gruplanacak
// SQL: SELECT unvan, COUNT(*) FROM personel GROUP BY unvan
db.personel.aggregate([
    { $group: { _id: "$unvan", toplam: { $sum: 1 } } }
]);

// Toplama operatörleri: $sum, $avg, $min, $max, $count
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
]);

// Tüm koleksiyon için tek satır: _id: null
db.personel.aggregate([
    { $group: { _id: null, toplam_maas: { $sum: "$maas" }, ortalama: { $avg: "$maas" } } }
]);

// Gruplamadan sonra filtre (SQL: HAVING) -> $group'tan SONRA $match
db.siparisler.aggregate([
    { $group: { _id: "$personel_id", siparis_sayisi: { $sum: 1 } } },
    { $match: { siparis_sayisi: { $gte: 3 } } },
    { $sort: { siparis_sayisi: -1 } }
]);

// $count: sonuçtaki doküman sayısı
db.urunler.aggregate([{ $match: { stok: { $lt: 50 } } }, { $count: "az_stoklu" }]);

// $project içinde hesaplama ve ifadeler
db.urunler.aggregate([
    { $project: {
        _id: 0,
        ad: 1,
        fiyat: 1,
        kdvli: { $round: [{ $multiply: ["$fiyat", 1.2] }, 2] },
        buyuk_ad: { $toUpper: "$ad" },
        durum: { $cond: { if: { $eq: ["$stok", 0] }, then: "Tükendi", else: "Var" } }
    } }
]);

// Metin birleştirme: $concat
db.personel.aggregate([
    { $project: { _id: 0, ad_soyad: { $concat: ["$ad", " ", "$soyad"] }, il: "$adres.il" } }
]);

// $ifNull: null ise yerine başka değer (SQL: COALESCE / ISNULL / IFNULL)
db.urunler.aggregate([
    { $project: { _id: 0, ad: 1, kategori: { $ifNull: ["$kategori_id", "Kategorisiz"] } } }
]);

// $switch: çok koşullu (SQL: CASE WHEN)
db.urunler.aggregate([
    { $project: { _id: 0, ad: 1, fiyat: 1, seviye: { $switch: {
        branches: [
            { case: { $lt: ["$fiyat", 50] },  then: "Ucuz" },
            { case: { $lt: ["$fiyat", 200] }, then: "Orta" }
        ],
        default: "Pahalı"
    } } } }
]);

// Tarih ifadeleri
db.personel.aggregate([
    { $project: {
        _id: 0, ad: 1,
        dogum_yili: { $year: "$dogum_tarihi" },
        tarih_metin: { $dateToString: { format: "%d.%m.%Y", date: "$dogum_tarihi" } },
        yas: { $dateDiff: { startDate: "$dogum_tarihi", endDate: "$$NOW", unit: "year" } }
    } }
]);

// Aylara göre sipariş sayısı
db.siparisler.aggregate([
    { $group: { _id: { $month: "$tarih" }, siparis: { $sum: 1 }, toplam_adet: { $sum: "$adet" } } },
    { $sort: { _id: 1 } }
]);

// $unwind: diziyi açar, her eleman ayrı doküman olur
db.urunler.aggregate([
    { $unwind: "$etiketler" },
    { $group: { _id: "$etiketler", urun_sayisi: { $sum: 1 } } },
    { $sort: { urun_sayisi: -1 } }
]);


/* =====================================================================
   BÖLÜM 6: $lookup (JOIN)
   ===================================================================== */

// Ürünlere kategori adını ekle (SQL: LEFT JOIN kategoriler)
db.urunler.aggregate([
    { $lookup: {
        from: "kategoriler",          // hangi koleksiyonla birleşsin
        localField: "kategori_id",    // bu koleksiyondaki alan
        foreignField: "_id",          // diğer koleksiyondaki alan
        as: "kategori"                // sonuç bu adla DİZİ olarak eklenir
    } },
    { $project: { _id: 0, ad: 1, fiyat: 1, kategori: "$kategori.ad" } }
]);

// $unwind ile diziyi tek değere çevir
// preserveNullAndEmptyArrays: true -> eşleşmeyenler de gelsin (LEFT JOIN)
// false (varsayılan)               -> eşleşmeyenler gelmesin (INNER JOIN)
db.urunler.aggregate([
    { $lookup: { from: "kategoriler", localField: "kategori_id", foreignField: "_id", as: "kategori" } },
    { $unwind: { path: "$kategori", preserveNullAndEmptyArrays: true } },
    { $project: { _id: 0, urun: "$ad", kategori: "$kategori.ad", fiyat: 1 } }
]);

// Üç koleksiyon: sipariş + personel + ürün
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
]);

// Personel başına toplam satış tutarı (en çok satandan aza)
db.siparisler.aggregate([
    { $lookup: { from: "urunler", localField: "urun_id", foreignField: "_id", as: "u" } },
    { $unwind: "$u" },
    { $group: { _id: "$personel_id", ciro: { $sum: { $multiply: ["$adet", "$u.fiyat"] } } } },
    { $lookup: { from: "personel", localField: "_id", foreignField: "_id", as: "p" } },
    { $unwind: "$p" },
    { $project: { _id: 0, personel: { $concat: ["$p.ad", " ", "$p.soyad"] }, ciro: 1 } },
    { $sort: { ciro: -1 } }
]);

// Hiç satılmamış ürünler (SQL: LEFT JOIN ... WHERE s.id IS NULL)
db.urunler.aggregate([
    { $lookup: { from: "siparisler", localField: "_id", foreignField: "urun_id", as: "s" } },
    { $match: { s: { $size: 0 } } },
    { $project: { _id: 0, ad: 1 } }
]);


/* =====================================================================
   BÖLÜM 7: SONUCU KAYDETME, VIEW, PENCERE İŞLEMLERİ
   ===================================================================== */

// $out: aggregate sonucunu yeni bir koleksiyona yazar (varsa üzerine yazar)
db.urunler.aggregate([
    { $group: { _id: "$kategori_id", urun_sayisi: { $sum: 1 } } },
    { $out: "kategori_ozet" }
]);
db.kategori_ozet.find();
db.kategori_ozet.drop();

// View: kayıtlı aggregate. Veri tutmaz, her açılışta yeniden çalışır.
db.createView("urun_kategori", "urunler", [
    { $lookup: { from: "kategoriler", localField: "kategori_id", foreignField: "_id", as: "k" } },
    { $unwind: { path: "$k", preserveNullAndEmptyArrays: true } },
    { $project: { _id: 0, urun: "$ad", kategori: "$k.ad", fiyat: 1 } }
]);
db.urun_kategori.find();                         // normal koleksiyon gibi okunur
db.urun_kategori.find({ kategori: "İçecek" });
db.urun_kategori.drop();                         // view'i sil

// $setWindowFields: pencere işlemleri (SQL: RANK() OVER, SUM() OVER)
// Her kategoride ürünleri fiyata göre sırala ve sıra numarası ver
db.urunler.aggregate([
    { $match: { kategori_id: { $ne: null } } },
    { $setWindowFields: {
        partitionBy: "$kategori_id",
        sortBy: { fiyat: -1 },
        output: { sira: { $rank: {} } }
    } },
    { $project: { _id: 0, kategori_id: 1, ad: 1, fiyat: 1, sira: 1 } }
]);

// Tarihe göre birikimli toplam adet
db.siparisler.aggregate([
    { $setWindowFields: {
        sortBy: { tarih: 1 },
        output: { birikimli_adet: { $sum: "$adet", window: { documents: ["unbounded", "current"] } } }
    } },
    { $project: { _id: 1, adet: 1, birikimli_adet: 1 } }
]);


/* =====================================================================
   BÖLÜM 8: INDEX
   ===================================================================== */

db.urunler.getIndexes();                              // _id index'i hep vardır

db.urunler.createIndex({ ad: 1 });                    // ad alanına artan index
db.urunler.createIndex({ kategori_id: 1, fiyat: -1 }); // birleşik index
db.kategoriler.createIndex({ ad: 1 }, { unique: true, name: "ux_kategori_ad" });   // aynı ad 2 kez olamaz

// Unique index varken aynı adı eklemeyi dene -> E11000 duplicate key hatası
try {
    db.kategoriler.insertOne({ _id: 99, ad: "İçecek" });
} catch (e) {
    print("Beklenen hata: " + e.message);
}

// explain: sorgu index kullanıyor mu? (IXSCAN = index, COLLSCAN = tüm koleksiyonu taradı)
db.urunler.find({ ad: "Süt" }).explain("executionStats").queryPlanner.winningPlan;

db.urunler.dropIndex("ad_1");
db.urunler.dropIndex("kategori_id_1_fiyat_-1");
db.kategoriler.dropIndex("ux_kategori_ad");


/* =====================================================================
   BÖLÜM 9: ŞEMA DOĞRULAMA (validation)
   MongoDB normalde her dokümanı kabul eder. Kural koymak için $jsonSchema.
   ===================================================================== */

db.createCollection("ogrenciler", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["ad", "yas"],                              // zorunlu alanlar (NOT NULL)
            properties: {
                ad:  { bsonType: "string", description: "ad metin olmalı" },
                yas: { bsonType: "int", minimum: 0, maximum: 120 },  // CHECK
                email: { bsonType: "string", pattern: "@" }
            }
        }
    }
});

db.ogrenciler.insertOne({ ad: "Ali", yas: 20 });          // başarılı

try {
    db.ogrenciler.insertOne({ ad: "Veli" });              // yas yok -> hata
} catch (e) {
    print("Beklenen hata: " + e.message);
}

try {
    db.ogrenciler.insertOne({ ad: "Ayşe", yas: 150 });    // 120'den büyük -> hata
} catch (e) {
    print("Beklenen hata: " + e.message);
}

db.ogrenciler.drop();


/* =====================================================================
   BÖLÜM 10: KULLANICI VE YETKİ
   Not: Varsayılan kurulumda MongoDB şifresizdir. Kullanıcı oluşturmak tek başına
   şifreyi zorunlu yapmaz. Zorunlu yapmak için README'deki "authorization" adımına bak.
   ===================================================================== */

// magazadb için sadece okuma yetkisi olan kullanıcı
db.createUser({
    user: "okuyucu",
    pwd: "Okuyucu123!",
    roles: [{ role: "read", db: "magazadb" }]
});

db.getUsers();                                                       // kullanıcıları listele
db.grantRolesToUser("okuyucu", [{ role: "readWrite", db: "magazadb" }]);   // yetki ver
db.revokeRolesFromUser("okuyucu", [{ role: "readWrite", db: "magazadb" }]); // yetki al
db.changeUserPassword("okuyucu", "YeniSifre456!");                   // şifre değiştir
db.dropUser("okuyucu");                                              // kullanıcıyı sil


/* =====================================================================
   BÖLÜM 11: YARDIMCI KOMUTLAR
   ===================================================================== */

db.getName();                          // hangi veritabanındayım?
db.getCollectionNames();               // koleksiyonlar (show collections)
db.stats().collections;                // koleksiyon sayısı
db.urunler.stats().count;              // urunler'deki doküman sayısı
db.version();                          // sunucu sürümü

// mongosh'a elle yazılan kısa komutlar (dosyada çalışmaz):
//   show dbs            -> veritabanlarını listeler
//   use magazadb        -> veritabanına geçer (yoksa ilk eklemede oluşur)
//   show collections    -> koleksiyonları listeler
//   cls                 -> ekranı temizler
//   exit                -> çıkış


/* =====================================================================
   BÖLÜM 12: ALIŞTIRMA CEVAPLARI (README'deki 10 soru)
   ===================================================================== */

// 1) Fiyatı 50 ile 200 arasında olan ürünlerin adı ve fiyatı, ucuzdan pahalıya
db.urunler.find({ fiyat: { $gte: 50, $lte: 200 } }, { _id: 0, ad: 1, fiyat: 1 }).sort({ fiyat: 1 });

// 2) Adı "e" harfiyle biten personel
db.personel.find({ ad: /e$/ }, { _id: 0, ad: 1, soyad: 1 });

// 3) İstanbul'da oturan personelin ad, soyad ve ilçesi
db.personel.find({ "adres.il": "İstanbul" }, { _id: 0, ad: 1, soyad: 1, "adres.ilce": 1 });

// 4) Stoğu biten (0) ürünler ve etiketi olmayan ürünler
db.urunler.find({ stok: 0 });
db.urunler.find({ etiketler: { $exists: false } });

// 5) "kahvaltı" etiketli ürünlerin sayısı
db.urunler.countDocuments({ etiketler: "kahvaltı" });

// 6) Her ildeki personel sayısı ve ortalama maaş
db.personel.aggregate([
    { $group: { _id: "$adres.il", kisi: { $sum: 1 }, ort_maas: { $avg: "$maas" } } },
    { $sort: { kisi: -1 } }
]);

// 7) Ürünleri kategori adıyla birlikte listele; kategorisi olmayan da gelsin
db.urunler.aggregate([
    { $lookup: { from: "kategoriler", localField: "kategori_id", foreignField: "_id", as: "k" } },
    { $unwind: { path: "$k", preserveNullAndEmptyArrays: true } },
    { $project: { _id: 0, ad: 1, kategori: { $ifNull: ["$k.ad", "Yok"] } } }
]);

// 8) Toplam adedi 10'dan fazla satılan ürünler
db.siparisler.aggregate([
    { $group: { _id: "$urun_id", toplam_adet: { $sum: "$adet" } } },
    { $match: { toplam_adet: { $gt: 10 } } },
    { $lookup: { from: "urunler", localField: "_id", foreignField: "_id", as: "u" } },
    { $unwind: "$u" },
    { $project: { _id: 0, urun: "$u.ad", toplam_adet: 1 } },
    { $sort: { toplam_adet: -1 } }
]);

// 9) Kekik'in stoğunu 25 yap, tüm İçecek (kategori 1) fiyatlarını 5 TL artır
db.urunler.updateOne({ ad: "Kekik" }, { $set: { stok: 25 } });
db.urunler.updateMany({ kategori_id: 1 }, { $inc: { fiyat: 5 } });

// 10) Personele "aktif: true" alanı ekle, sonra 1965'ten önce doğanlarda false yap
db.personel.updateMany({}, { $set: { aktif: true } });
db.personel.updateMany({ dogum_tarihi: { $lt: new Date("1965-01-01") } }, { $set: { aktif: false } });
db.personel.find({}, { _id: 0, ad: 1, dogum_tarihi: 1, aktif: 1 });

// Örnek verileri baştan kurmak için BÖLÜM 0'ı tekrar çalıştır.
