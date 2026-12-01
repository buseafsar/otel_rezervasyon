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

