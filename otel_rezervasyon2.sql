CREATE DATABASE IF NOT EXISTS otel_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE otel_db;


CREATE TABLE OdaTipi (
    tip_id INT AUTO_INCREMENT PRIMARY KEY,
    tip_adi VARCHAR(50) NOT NULL UNIQUE, 
    kapasite INT NOT NULL,
    aciklama TEXT,
    temel_fiyat DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Oda (
    oda_id INT AUTO_INCREMENT PRIMARY KEY,
    oda_no VARCHAR(10) NOT NULL UNIQUE,
    kat INT NOT NULL,
    tip_id INT NOT NULL,
    durum ENUM('bos', 'dolu', 'temizlikte', 'bakimda') DEFAULT 'bos',
    FOREIGN KEY (tip_id) REFERENCES OdaTipi(tip_id)
);

CREATE TABLE SezonFiyati (
    sezon_id INT AUTO_INCREMENT PRIMARY KEY,
    tip_id INT NOT NULL,
    baslangic_tarihi DATE NOT NULL,
    bitis_tarihi DATE NOT NULL,
    gecelik_fiyat DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (tip_id) REFERENCES OdaTipi(tip_id)
);

CREATE TABLE Misafir (
    misafir_id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    kimlik_no VARCHAR(20) NOT NULL UNIQUE,
    telefon VARCHAR(20) NOT NULL,
    eposta VARCHAR(100) NOT NULL UNIQUE,
    dogum_tarihi DATE NOT NULL
);

CREATE TABLE Personel (
    personel_id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    gorev ENUM('resepsiyon', 'kat_gorevlisi', 'yonetici') NOT NULL,
    ise_giris_tarihi DATE NOT NULL
);

CREATE TABLE Kullanici (
    kullanici_id INT AUTO_INCREMENT PRIMARY KEY,
    eposta VARCHAR(100) NOT NULL UNIQUE,
    sifre_hash VARCHAR(255) NOT NULL,
    rol ENUM('misafir', 'resepsiyon', 'yonetici') NOT NULL,
    misafir_id INT NULL,
    personel_id INT NULL,
    FOREIGN KEY (misafir_id) REFERENCES Misafir(misafir_id) ON DELETE CASCADE,
    FOREIGN KEY (personel_id) REFERENCES Personel(personel_id) ON DELETE CASCADE
);

CREATE TABLE Rezervasyon (
    rezervasyon_id INT AUTO_INCREMENT PRIMARY KEY,
    misafir_id INT NOT NULL,
    oda_id INT NOT NULL,
    giris_tarihi DATE NOT NULL,
    cikis_tarihi DATE NOT NULL,
    kisi_sayisi INT NOT NULL,
    durum ENUM('beklemede', 'onayli', 'iptal', 'tamamlandi') DEFAULT 'onayli',
    olusturma_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (misafir_id) REFERENCES Misafir(misafir_id),
    FOREIGN KEY (oda_id) REFERENCES Oda(oda_id),
    CHECK (cikis_tarihi > giris_tarihi)
);

-- Tabloların devamı 

CREATE TABLE Konaklama (
    konaklama_id INT AUTO_INCREMENT PRIMARY KEY,
    rezervasyon_id INT NOT NULL UNIQUE,
    gercek_giris DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    gercek_cikis DATETIME NULL,
    personel_id INT NOT NULL,
    FOREIGN KEY (rezervasyon_id) REFERENCES Rezervasyon(rezervasyon_id),
    FOREIGN KEY (personel_id) REFERENCES Personel(personel_id)
);

CREATE TABLE EkHizmet (
    hizmet_id INT AUTO_INCREMENT PRIMARY KEY,
    hizmet_adi VARCHAR(100) NOT NULL UNIQUE,
    birim_fiyat DECIMAL(10, 2) NOT NULL
);

CREATE TABLE KonaklamaHizmeti (
    id INT AUTO_INCREMENT PRIMARY KEY,
    konaklama_id INT NOT NULL,
    hizmet_id INT NOT NULL,
    adet INT NOT NULL DEFAULT 1,
    tarih DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (konaklama_id) REFERENCES Konaklama(konaklama_id),
    FOREIGN KEY (hizmet_id) REFERENCES EkHizmet(hizmet_id)
);

CREATE TABLE Odeme (
    odeme_id INT AUTO_INCREMENT PRIMARY KEY,
    konaklama_id INT NOT NULL,
    tutar DECIMAL(10, 2) NOT NULL,
    odeme_turu ENUM('nakit', 'kart') NOT NULL,
    tarih DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (konaklama_id) REFERENCES Konaklama(konaklama_id),
    CHECK (tutar > 0)
);

CREATE TABLE TemizlikKaydi (
    temizlik_id INT AUTO_INCREMENT PRIMARY KEY,
    oda_id INT NOT NULL,
    personel_id INT NOT NULL,
    tarih DATETIME DEFAULT CURRENT_TIMESTAMP,
    durum ENUM('planlandi', 'tamamlandi') DEFAULT 'tamamlandi',
    FOREIGN KEY (oda_id) REFERENCES Oda(oda_id),
    FOREIGN KEY (personel_id) REFERENCES Personel(personel_id)
);

CREATE TABLE IslemLog (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    tablo_adi VARCHAR(50) NOT NULL,
    islem_turu VARCHAR(20) NOT NULL,
    kayit_id INT NOT NULL,
    aciklama TEXT,
    islem_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE INDEX idx_rezervasyon_tarih_oda ON Rezervasyon(oda_id, giris_tarihi, cikis_tarihi, durum);
CREATE INDEX idx_oda_no ON Oda(oda_no);
CREATE INDEX idx_misafir_eposta ON Misafir(eposta);



