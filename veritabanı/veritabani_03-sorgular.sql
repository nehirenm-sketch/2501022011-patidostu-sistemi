-- =========================================================
-- PatiDostu Geçici Bakımevi Sahiplendirme ve Sağlık Takip Sistemi
-- 03-sorgular.sql (Raporlama ve Kontrol Sorguları)
-- Hazırlayan: Nehir Bozat (2501022011)
-- =========================================================

-- Sorgu 1: Tür ve duruma göre hayvan sayıları özeti (GROUP BY)
SELECT tur, durum, COUNT(*) AS hayvan_sayisi
FROM hayvan
GROUP BY tur, durum;

-- Sorgu 2: Sahiplendirme başvuruları detay listesi (JOIN)
SELECT b.basvuru_id,
       a.ad_soyad AS aday,
       h.ad AS hayvan,
       h.tur,
       b.durum,
       b.basvuru_tarihi
FROM basvuru b
JOIN aday_sahip a ON b.aday_id = a.aday_id
JOIN hayvan h ON b.hayvan_id = h.hayvan_id
ORDER BY b.basvuru_tarihi DESC;

-- Sorgu 3: Önümüzdeki dönemde kontrol/aşı tarihi olan hayvanlar (JOIN)
SELECT h.ad AS hayvan,
       h.tur,
       s.islem_turu,
       s.sonraki_tarih
FROM saglik_kaydi s
JOIN hayvan h ON s.hayvan_id = h.hayvan_id
WHERE s.sonraki_tarih IS NOT NULL
ORDER BY s.sonraki_tarih ASC;
