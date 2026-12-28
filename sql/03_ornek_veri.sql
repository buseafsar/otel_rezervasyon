USE otel;
INSERT INTO OdaTipi(ad,kapasite,aciklama,temel_fiyat) VALUES('Standart',2,'Standart oda',1500),('Deluxe',3,'Deniz manzarali',2500),('Suit',4,'Aile suiti',4000);
INSERT INTO SezonFiyati(oda_tipi_id,baslangic,bitis,fiyat) VALUES(1,'2026-06-01','2026-09-15',2200),(2,'2026-06-01','2026-09-15',3500),(3,'2026-06-01','2026-09-15',5500),(1,'2026-12-28','2027-01-03',2000),(2,'2026-12-28','2027-01-03',3200),(3,'2026-12-28','2027-01-03',5000);
INSERT INTO Oda(oda_no,kat,oda_tipi_id) WITH RECURSIVE s(n) AS (SELECT 0 UNION ALL SELECT n+1 FROM s WHERE n<19)
  SELECT CONCAT(n DIV 5+1,'0',n%5+1), n DIV 5+1, IF(n<10,1,IF(n<16,2,3)) FROM s;
INSERT INTO Misafir(ad,soyad,kimlik_no,telefon,eposta,dogum_tarihi) WITH RECURSIVE s(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM s WHERE n<50)
  SELECT CONCAT('Misafir',n),'Test',CONCAT('TEST',n),CONCAT('0500',n),CONCAT('misafir',n,'@example.com'),DATE '1970-01-01' + INTERVAL n*200 DAY FROM s;
INSERT INTO Personel(ad,soyad,gorev,ise_giris) VALUES('Ayse','Yilmaz','yonetici','2020-01-01'),('Mehmet','Kaya','resepsiyon','2022-03-01'),('Fatma','Demir','kat_gorevlisi','2023-05-01');
INSERT INTO EkHizmet(ad,birim_fiyat) VALUES('Kahvalti',300),('Spa',800),('Otopark',150),('Oda servisi',250);
-- 200 cakismayan rezervasyon (tarihler bugune gore)
INSERT INTO Rezervasyon(misafir_id,oda_id,giris,cikis,kisi,durum)
  WITH RECURSIVE s(n) AS (SELECT 0 UNION ALL SELECT n+1 FROM s WHERE n<199),
  x AS (SELECT n, n DIV 20 slot, CURDATE() + INTERVAL ((n DIV 20)-8)*15 - (n%3) DAY g FROM s)
  SELECT n%50+1, n%20+1, g, g + INTERVAL IF(slot=8,2,1+n%5) DAY, 1+n%2, IF(slot<8,'tamamlandi','onayli') FROM x;
INSERT INTO Konaklama(rezervasyon_id,giris_zamani,cikis_zamani,personel_id)
  SELECT id, TIMESTAMP(giris,'14:00'), IF(durum='tamamlandi',TIMESTAMP(cikis,'11:00'),NULL), 2 FROM Rezervasyon
  WHERE durum='tamamlandi' OR (giris<CURDATE() AND cikis>=CURDATE());
INSERT INTO Odeme(konaklama_id,tutar,tur,tarih)
  SELECT k.id,r.oda_ucreti,'kart',k.cikis_zamani FROM Konaklama k JOIN Rezervasyon r ON r.id=k.rezervasyon_id WHERE k.cikis_zamani IS NOT NULL;
