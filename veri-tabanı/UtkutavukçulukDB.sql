USE UtkuTavukculukDB;
GO

CREATE TABLE Kategoriler (
    KategoriID INT IDENTITY(1,1) PRIMARY KEY,
    KategoriAdi NVARCHAR(60) NOT NULL
);

CREATE TABLE Urunler (
    UrunID INT IDENTITY(1,1) PRIMARY KEY,
    UrunKodu NVARCHAR(10) NOT NULL UNIQUE,
    UrunAdi NVARCHAR(100) NOT NULL,
    KategoriID INT NOT NULL,
    DokmeFiyat DECIMAL(10,2) NULL,
    TabakliFiyat DECIMAL(10,2) NULL,
    StokKg DECIMAL(10,2) NOT NULL DEFAULT 0,
    CONSTRAINT FK_Urunler_Kategoriler FOREIGN KEY (KategoriID) REFERENCES Kategoriler(KategoriID)
);

CREATE TABLE Musteriler (
    MusteriID INT IDENTITY(1,1) PRIMARY KEY,
    FirmaAdi NVARCHAR(100) NOT NULL,
    YetkiliAd NVARCHAR(60) NOT NULL,
    Telefon NVARCHAR(20) NOT NULL,
    Sehir NVARCHAR(30) NOT NULL,
    KayitTarihi DATE NOT NULL DEFAULT GETDATE()
);

CREATE TABLE Siparisler (
    SiparisID INT IDENTITY(1,1) PRIMARY KEY,
    MusteriID INT NOT NULL,
    SiparisTarihi DATE NOT NULL,
    TeslimTarihi DATE NULL,
    Durum NVARCHAR(25) NOT NULL,
    CONSTRAINT FK_Siparisler_Musteriler FOREIGN KEY (MusteriID) REFERENCES Musteriler(MusteriID)
);

CREATE TABLE SiparisDetay (
    DetayID INT IDENTITY(1,1) PRIMARY KEY,
    SiparisID INT NOT NULL,
    UrunID INT NOT NULL,
    PaketTipi NVARCHAR(15) NOT NULL,
    MiktarKg DECIMAL(10,2) NOT NULL,
    BirimFiyat DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_Detay_Siparis FOREIGN KEY (SiparisID) REFERENCES Siparisler(SiparisID),
    CONSTRAINT FK_Detay_Urun FOREIGN KEY (UrunID) REFERENCES Urunler(UrunID)
);
GO

INSERT INTO Kategoriler (KategoriAdi) VALUES
('Poşetli Bütün Piliç Ürünler'),
('But Grubu'),
('Göğüs Grubu'),
('Kanat Grubu'),
('Sakatat ve Diğer Ürünler Grubu');

INSERT INTO Urunler (UrunKodu, UrunAdi, KategoriID, DokmeFiyat, TabakliFiyat, StokKg) VALUES
('19179', 'DÖKME KUTULU BÜTÜN PİLİÇ', 1, 96.00, NULL, 450),
('19173', 'POŞETLİ KUTULU BÜTÜN PİLİÇ', 1, 97.00, NULL, 380),
('19033', 'POŞETLİ KUTULU BÜTÜN PİLİÇ 1000-1300 GR ARASI', 1, 103.00, NULL, 260),
('32036', 'POŞETLİ 1400 - 1500 GR ARASI', 1, 103.00, NULL, 210),
('N001', 'ŞOKLUN ANAÇ PİLİÇ', 1, 92.00, NULL, 180),
('19101', 'PİLİÇ BUT', 2, 69.00, 69.00, 520),
('19103', 'PİLİÇ BAGET', 2, 78.00, 78.00, 490),
('19027', 'PİLİÇ SIRTSIZ BUT', 2, 135.00, 135.00, 190),
('19130', 'PİLİÇ BUT İNCİK DERİLİ (SARMA)', 2, 95.00, 95.00, 240),
('33856', 'PİLİÇ BUT İNCİK (SARMA) 200-225 GR', 2, 103.00, 103.00, 175),
('19407', 'PİLİÇ BUT PİRZOLA DERİLİ', 2, 108.00, 108.00, 220),
('19105', 'PİLİÇ D.SİZ K.SİZ (BUT IZGARA)', 2, 182.00, 182.00, 310),
('19129', 'PİLİÇ BUT KUŞBAŞI', 2, 240.00, 240.00, 140),
('4924', 'PİLİÇ BUT DERİLİ KEMİKSİZ', 2, 178.00, NULL, 165),
('19031', 'PİLİÇ BUT DERİSİZ KEMİKSİZ', 2, 189.00, NULL, 155),
('19370', 'PİLİÇ DERİLİ BUT IZGARA', 2, 183.00, NULL, 200),
('19022', 'PİLİÇ KOVAN GÖĞÜS', 3, 125.00, 125.00, 340),
('19350', 'PİLİÇ KANATLI GÖĞÜS', 3, 135.00, NULL, 185),
('4306', 'PİLİÇ SIRTSIZ GÖĞÜS', 3, 138.00, 138.00, 230),
('N253', 'PİLİÇ DÖNERLİK DERİLİ FİLETO', 3, 165.00, NULL, 410),
('19110', 'PİLİÇ BONFİLE', 3, 175.00, 175.00, 460),
('19014', 'PİLİÇ LOKUM BONFİLE', 3, 195.00, 195.00, 205),
('19032', 'PİLİÇ KELEBEK', 3, 92.00, 92.00, 275),
('19365', 'PİLİÇ KUŞBAŞI', 3, 220.00, 220.00, 195),
('19029', 'PİLİÇ KANAT', 4, 122.00, 122.00, 350),
('19108', 'PİLİÇ KANAT IZGARA', 4, 260.00, 260.00, 280),
('19132', 'PİLİÇ KARIŞIK IZGARALIK KANAT', 4, 143.00, 143.00, 240),
('33798', 'TB.PL.USTA KASAP JUMBO KANAT (700)-ADT', 4, NULL, 280.00, 120),
('33810', 'TB.PL.USTA KASAP JUMBO KANAT (500)-ADT', 4, NULL, 280.00, 130),
('19109', 'PİLİÇ KÖK KANAT', 4, 105.00, 105.00, 260),
('25339', 'PİLİÇ CİĞER', 5, 51.00, 51.00, 180),
('23479', 'PİLİÇ TAŞLIK', 5, 66.00, 66.00, 160),
('11427', 'PİLİÇ ÇORBALIK ÖNSIRT', 5, 53.00, 53.00, 210),
('12692', 'PİLİÇ ÇORBALIK BUT', 5, 15.00, 15.00, 290);

INSERT INTO Musteriler (FirmaAdi, YetkiliAd, Telefon, Sehir, KayitTarihi) VALUES
('Adapazarı Kasap Et', 'Ahmet Yılmaz', '0264 412 10 20', 'Sakarya', '2025-03-10'),
('Marmara Izgara Salonu', 'Murat Kaya', '0262 321 44 55', 'Kocaeli', '2025-05-18'),
('Serdivan Döner Dünyası', 'Hasan Çelik', '0264 211 33 44', 'Sakarya', '2025-07-02'),
('Özdemir Süpermarket', 'Fatma Özdemir', '0216 495 12 80', 'İstanbul', '2025-08-14'),
('Bolu Lezzet Lokantası', 'İsmail Arslan', '0374 215 60 70', 'Bolu', '2025-09-21'),
('Düzce Tavuk Evi', 'Emre Şahin', '0380 524 19 00', 'Düzce', '2025-11-05'),
('Erenler Aile Kasabı', 'Mehmet Demir', '0264 275 88 12', 'Sakarya', '2026-01-12'),
('Gebze Toplu Yemek', 'Selin Aydın', '0262 641 77 30', 'Kocaeli', '2026-02-20'),
('Hendek Mangal Evi', 'Burak Koç', '0264 614 25 90', 'Sakarya', '2026-04-08'),
('Bursa Pilav & Döner', 'Kemal Yıldız', '0224 220 45 11', 'Bursa', '2026-06-15'),
('Sapanca Göl Restoran', 'Zeynep Aktaş', '0264 582 31 04', 'Sakarya', '2026-08-03'),
('İzmit Köşe Market', 'Orhan Polat', '0262 331 90 15', 'Kocaeli', '2026-09-19');

INSERT INTO Siparisler (MusteriID, SiparisTarihi, TeslimTarihi, Durum) VALUES
(1, '2026-11-02', '2026-11-03', 'Teslim Edildi'),
(2, '2026-11-05', '2026-11-06', 'Teslim Edildi'),
(3, '2026-11-10', '2026-11-11', 'Teslim Edildi'),
(4, '2026-11-14', '2026-11-15', 'Teslim Edildi'),
(5, '2026-11-18', '2026-11-20', 'Teslim Edildi'),
(6, '2026-11-25', '2026-11-26', 'Teslim Edildi'),
(7, '2026-12-01', '2026-12-02', 'Teslim Edildi'),
(8, '2026-12-04', '2026-12-05', 'Teslim Edildi'),
(9, '2026-12-09', '2026-12-10', 'Teslim Edildi'),
(10, '2026-12-12', '2026-12-13', 'Teslim Edildi'),
(11, '2026-12-15', NULL, 'Hazırlanıyor'),
(12, '2026-12-16', NULL, 'Beklemede'),
(12, '2026-12-16', NULL, 'İptal');

INSERT INTO SiparisDetay (SiparisID, UrunID, PaketTipi, MiktarKg, BirimFiyat) VALUES
(1, 6, 'Dökme', 50, 69.00),
(1, 7, 'Dökme', 40, 78.00),
(2, 26, 'Dökme', 35, 260.00),
(2, 12, 'Dökme', 25, 182.00),
(3, 20, 'Dökme', 80, 165.00),
(4, 21, 'Tabaklı', 45, 175.00),
(4, 25, 'Tabaklı', 30, 122.00),
(5, 1, 'Dökme', 60, 96.00),
(6, 17, 'Tabaklı', 25, 125.00),
(7, 11, 'Dökme', 30, 108.00),
(8, 21, 'Dökme', 70, 175.00),
(9, 27, 'Dökme', 40, 143.00),
(10, 20, 'Dökme', 65, 165.00),
(11, 22, 'Tabaklı', 20, 195.00),
(12, 2, 'Dökme', 35, 97.00);
GO

SELECT UrunKodu, UrunAdi, DokmeFiyat, StokKg
FROM Urunler
WHERE DokmeFiyat > 150
ORDER BY DokmeFiyat DESC;

SELECT s.SiparisID, m.FirmaAdi, u.UrunAdi, sd.PaketTipi, sd.MiktarKg,
       (sd.MiktarKg * sd.BirimFiyat) AS ToplamTutar
FROM Siparisler s
INNER JOIN Musteriler m ON s.MusteriID = m.MusteriID
INNER JOIN SiparisDetay sd ON s.SiparisID = sd.SiparisID
INNER JOIN Urunler u ON sd.UrunID = u.UrunID;

SELECT k.KategoriAdi, COUNT(u.UrunID) AS UrunSayisi, SUM(u.StokKg) AS ToplamStokKg
FROM Kategoriler k
INNER JOIN Urunler u ON k.KategoriID = u.KategoriID
GROUP BY k.KategoriAdi;

SELECT UrunKodu, UrunAdi, DokmeFiyat
FROM Urunler
WHERE DokmeFiyat > (SELECT AVG(DokmeFiyat) FROM Urunler);

UPDATE Urunler
SET StokKg = StokKg + 50
WHERE UrunKodu = '19101';

DELETE FROM Siparisler
WHERE Durum = 'İptal';

SELECT UPPER(FirmaAdi) AS FirmaBuyuk,
       LEFT(Telefon, 4) AS AlanKodu,
       CONCAT(YetkiliAd, ' - ', Sehir) AS YetkiliBilgi
FROM Musteriler;

SELECT SiparisID, SiparisTarihi, TeslimTarihi,
       DATEDIFF(DAY, SiparisTarihi, GETDATE()) AS GecenGun
FROM Siparisler;

SELECT COUNT(*) AS ToplamUrun,
       AVG(DokmeFiyat) AS OrtalamaDokmeFiyat,
       SUM(StokKg) AS GenelStokKg
FROM Urunler;
GO

CREATE PROCEDURE sp_YeniUrunEkle
    @UrunKodu NVARCHAR(10),
    @UrunAdi NVARCHAR(100),
    @KategoriID INT,
    @DokmeFiyat DECIMAL(10,2),
    @TabakliFiyat DECIMAL(10,2),
    @StokKg DECIMAL(10,2)
AS
BEGIN
    INSERT INTO Urunler (UrunKodu, UrunAdi, KategoriID, DokmeFiyat, TabakliFiyat, StokKg)
    VALUES (@UrunKodu, @UrunAdi, @KategoriID, @DokmeFiyat, @TabakliFiyat, @StokKg);
END;
GO

CREATE TRIGGER trg_SiparisStokDus
ON SiparisDetay
AFTER INSERT
AS
BEGIN
    UPDATE u
    SET u.StokKg = u.StokKg - i.MiktarKg
    FROM Urunler u
    INNER JOIN inserted i ON u.UrunID = i.UrunID;
END;
GO

CREATE INDEX IX_Urunler_UrunAdi ON Urunler(UrunAdi);
GO