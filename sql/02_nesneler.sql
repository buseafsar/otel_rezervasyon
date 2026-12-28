USE otel;
DELIMITER $$
-- Her gece icin sezon fiyati (yoksa temel fiyat) toplanir
CREATE FUNCTION fn_oda_ucreti(p_oda INT, p_giris DATE, p_cikis DATE) RETURNS DECIMAL(10,2) READS SQL DATA
BEGIN
  DECLARE v_gun DATE DEFAULT p_giris;
  DECLARE v_toplam DECIMAL(10,2) DEFAULT 0;
  WHILE v_gun < p_cikis DO
    SET v_toplam = v_toplam + (SELECT COALESCE((SELECT s.fiyat FROM SezonFiyati s WHERE s.oda_tipi_id=t.id AND v_gun BETWEEN s.baslangic AND s.bitis ORDER BY s.baslangic DESC LIMIT 1), t.temel_fiyat)
      FROM Oda o JOIN OdaTipi t ON t.id=o.oda_tipi_id WHERE o.id=p_oda);
    SET v_gun = v_gun + INTERVAL 1 DAY;
  END WHILE;
  RETURN v_toplam;
END$$

-- TRIGGER 1: cakisan rezervasyon engeli. Oda satiri kilitlenir: es zamanli iki istek sirayla islenir.
CREATE TRIGGER trg_rez_bi BEFORE INSERT ON Rezervasyon FOR EACH ROW
BEGIN
  DECLARE v_kap INT; DECLARE v_say INT;
  SELECT t.kapasite INTO v_kap FROM Oda o JOIN OdaTipi t ON t.id=o.oda_tipi_id WHERE o.id=NEW.oda_id FOR UPDATE;
  IF NEW.kisi > v_kap THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Oda kapasitesi asildi'; END IF;
  SELECT COUNT(*) INTO v_say FROM Rezervasyon WHERE oda_id=NEW.oda_id AND durum<>'iptal' AND giris<NEW.cikis AND cikis>NEW.giris;
  IF NEW.durum<>'iptal' AND v_say>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Oda bu tarihlerde dolu'; END IF;
  SET NEW.oda_ucreti = fn_oda_ucreti(NEW.oda_id,NEW.giris,NEW.cikis);
END$$
CREATE TRIGGER trg_rez_bu BEFORE UPDATE ON Rezervasyon FOR EACH ROW
BEGIN
  DECLARE v_id INT; DECLARE v_say INT;
  SELECT id INTO v_id FROM Oda WHERE id=NEW.oda_id FOR UPDATE;
  SELECT COUNT(*) INTO v_say FROM Rezervasyon WHERE oda_id=NEW.oda_id AND id<>OLD.id AND durum<>'iptal' AND giris<NEW.cikis AND cikis>NEW.giris;
  IF NEW.durum<>'iptal' AND v_say>0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Oda bu tarihlerde dolu'; END IF;
  IF NEW.oda_id<>OLD.oda_id OR NEW.giris<>OLD.giris OR NEW.cikis<>OLD.cikis THEN
    SET NEW.oda_ucreti = fn_oda_ucreti(NEW.oda_id,NEW.giris,NEW.cikis);
  END IF;
END$$
-- TRIGGER 2: check-in / check-out oda durumu
CREATE TRIGGER trg_kon_ai AFTER INSERT ON Konaklama FOR EACH ROW
BEGIN
  IF NEW.cikis_zamani IS NULL THEN
    UPDATE Oda SET durum='dolu' WHERE id=(SELECT oda_id FROM Rezervasyon WHERE id=NEW.rezervasyon_id);
  END IF;
END$$
CREATE TRIGGER trg_kon_au AFTER UPDATE ON Konaklama FOR EACH ROW
BEGIN
  IF OLD.cikis_zamani IS NULL AND NEW.cikis_zamani IS NOT NULL THEN
    UPDATE Oda SET durum='temizlikte' WHERE id=(SELECT oda_id FROM Rezervasyon WHERE id=NEW.rezervasyon_id);
  END IF;
END$$
-- TRIGGER 3: islem gunlugu
CREATE TRIGGER trg_rez_ai_log AFTER INSERT ON Rezervasyon FOR EACH ROW INSERT INTO IslemLog(tablo,islem,kayit_id,detay) VALUES('Rezervasyon','INSERT',NEW.id,NEW.durum)$$
CREATE TRIGGER trg_rez_au_log AFTER UPDATE ON Rezervasyon FOR EACH ROW INSERT INTO IslemLog(tablo,islem,kayit_id,detay) VALUES('Rezervasyon','UPDATE',NEW.id,CONCAT(OLD.durum,' -> ',NEW.durum))$$
CREATE TRIGGER trg_rez_ad_log AFTER DELETE ON Rezervasyon FOR EACH ROW INSERT INTO IslemLog(tablo,islem,kayit_id,detay) VALUES('Rezervasyon','DELETE',OLD.id,OLD.durum)$$
CREATE TRIGGER trg_odm_ai_log AFTER INSERT ON Odeme FOR EACH ROW INSERT INTO IslemLog(tablo,islem,kayit_id,detay) VALUES('Odeme','INSERT',NEW.id,NEW.tutar)$$
CREATE TRIGGER trg_odm_au_log AFTER UPDATE ON Odeme FOR EACH ROW INSERT INTO IslemLog(tablo,islem,kayit_id,detay) VALUES('Odeme','UPDATE',NEW.id,CONCAT(OLD.tutar,' -> ',NEW.tutar))$$
CREATE TRIGGER trg_odm_ad_log AFTER DELETE ON Odeme FOR EACH ROW INSERT INTO IslemLog(tablo,islem,kayit_id,detay) VALUES('Odeme','DELETE',OLD.id,OLD.tutar)$$

CREATE PROCEDURE sp_bos_odalar(IN p_giris DATE, IN p_cikis DATE, IN p_tip INT)
  SELECT o.id,o.oda_no,o.kat,t.ad tip,t.kapasite,fn_oda_ucreti(o.id,p_giris,p_cikis) toplam
  FROM Oda o JOIN OdaTipi t ON t.id=o.oda_tipi_id
  WHERE (p_tip IS NULL OR t.id=p_tip) AND o.durum<>'bakimda'
    AND NOT EXISTS(SELECT 1 FROM Rezervasyon r WHERE r.oda_id=o.id AND r.durum<>'iptal' AND r.giris<p_cikis AND r.cikis>p_giris)
  ORDER BY o.oda_no$$
CREATE PROCEDURE sp_konaklama_toplam(IN p_id INT)
  SELECT x.*, x.oda_ucreti+x.hizmet toplam, x.oda_ucreti+x.hizmet-x.odenen kalan FROM (
    SELECT r.oda_ucreti,
      (SELECT COALESCE(SUM(adet*birim_fiyat),0) FROM KonaklamaHizmeti WHERE konaklama_id=k.id) hizmet,
      (SELECT COALESCE(SUM(tutar),0) FROM Odeme WHERE konaklama_id=k.id) odenen
    FROM Konaklama k JOIN Rezervasyon r ON r.id=k.rezervasyon_id WHERE k.id=p_id) x$$
CREATE PROCEDURE sp_aylik_rapor(IN p_yil INT, IN p_ay INT)
BEGIN
  DECLARE v_bas DATE DEFAULT MAKEDATE(p_yil,1) + INTERVAL (p_ay-1) MONTH;
  DECLARE v_son DATE DEFAULT v_bas + INTERVAL 1 MONTH;
  SELECT p_yil yil, p_ay ay,
    ROUND(100*COALESCE((SELECT SUM(DATEDIFF(LEAST(cikis,v_son),GREATEST(giris,v_bas))) FROM Rezervasyon
      WHERE durum IN('onayli','tamamlandi') AND giris<v_son AND cikis>v_bas),0)
      / ((SELECT COUNT(*) FROM Oda)*DATEDIFF(v_son,v_bas)),2) doluluk_yuzde,
    (SELECT COALESCE(SUM(tutar),0) FROM Odeme WHERE tarih>=v_bas AND tarih<v_son) gelir;
END$$
DELIMITER ;

CREATE VIEW vw_bugun_giris_cikis AS
  SELECT IF(r.giris=CURDATE(),'giris','cikis') islem, r.id rezervasyon_id, k.id konaklama_id, m.ad, m.soyad, o.oda_no, r.durum
  FROM Rezervasyon r JOIN Misafir m ON m.id=r.misafir_id JOIN Oda o ON o.id=r.oda_id LEFT JOIN Konaklama k ON k.rezervasyon_id=r.id
  WHERE (r.giris=CURDATE() OR r.cikis=CURDATE()) AND r.durum<>'iptal';
CREATE VIEW vw_oda_durum AS
  SELECT o.id,o.oda_no,o.kat,t.ad tip,o.durum,MAX(tk.tarih) son_temizlik
  FROM Oda o JOIN OdaTipi t ON t.id=o.oda_tipi_id LEFT JOIN TemizlikKaydi tk ON tk.oda_id=o.id AND tk.durum='tamamlandi'
  GROUP BY o.id,o.oda_no,o.kat,t.ad,o.durum;
