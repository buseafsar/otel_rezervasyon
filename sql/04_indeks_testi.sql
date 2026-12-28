USE otel;
-- 200 satirda fark olculemez; 200.000 satirlik kopya uzerinde olculur
CREATE TABLE RezTest AS WITH RECURSIVE s(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM s WHERE n<1000)
  SELECT r.oda_id, r.giris - INTERVAL s.n DAY giris, r.cikis - INTERVAL s.n DAY cikis FROM Rezervasyon r CROSS JOIN s;
EXPLAIN ANALYZE SELECT * FROM RezTest WHERE oda_id=5 AND giris<'2026-02-10' AND cikis>'2026-02-01';
CREATE INDEX ix_test ON RezTest(oda_id,giris,cikis);
EXPLAIN ANALYZE SELECT * FROM RezTest WHERE oda_id=5 AND giris<'2026-02-10' AND cikis>'2026-02-01';
DROP TABLE RezTest;
