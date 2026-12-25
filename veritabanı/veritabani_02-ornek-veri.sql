-- =========================================================
-- PatiDostu Geçici Bakımevi Sahiplendirme ve Sağlık Takip Sistemi
-- 02-ornek-veri.sql (Her tabloda 5 örnek kayıt)
-- Hazırlayan: Nehir Bozat (2501022011)
-- =========================================================

INSERT INTO kullanici (kullanici_id, ad_soyad, eposta, rol, sifre_hash) VALUES
(1, 'Selin Karahan', 'selin@patidostu.org', 'Yönetici', 'hash_101'),
(2, 'Dr. Mert Aydın', 'mert@patidostu.org', 'Veteriner', 'hash_102'),
(3, 'Dr. Zeynep Koç', 'zeynep@patidostu.org', 'Veteriner', 'hash_103'),
(4, 'Elif Yılmaz', 'elif@patidostu.org', 'Gönüllü', 'hash_104'),
(5, 'Can Demir', 'can@patidostu.org', 'Gönüllü', 'hash_105');

INSERT INTO hayvan (hayvan_id, ad, tur, irk, yas_ay, cinsiyet, durum) VALUES
(1, 'Pati', 'Kedi', 'Tekir', 8, 'Dişi', 'Müsait'),
(2, 'Karabaş', 'Köpek', 'Melez', 18, 'Erkek', 'Rezerve'),
(3, 'Pamuk', 'Kedi', 'Sarman', 12, 'Erkek', 'Sahiplendirildi'),
(4, 'Lila', 'Köpek', 'Golden Melezi', 24, 'Dişi', 'Müsait'),
(5, 'Zeytin', 'Kedi', 'Siyah Tekir', 5, 'Dişi', 'Tedavide');

INSERT INTO aday_sahip (aday_id, ad_soyad, telefon, eposta, ev_tipi, deneyim_var_mi) VALUES
(1, 'Ayşe Kaya', '05321112233', 'ayse@mail.com', 'Apartman', 1),
(2, 'Burak Şen', '05332223344', 'burak@mail.com', 'Bahçeli Ev', 1),
(3, 'Derya Aksoy', '05443334455', 'derya@mail.com', 'Apartman', 0),
(4, 'Emre Çelik', '05554445566', 'emre@mail.com', 'Apartman', 1),
(5, 'Gül Özdemir', '05365556677', 'gul@mail.com', 'Bahçeli Ev', 0);

INSERT INTO basvuru (basvuru_id, hayvan_id, aday_id, degerlendiren_id, basvuru_tarihi, durum, aciklama) VALUES
(1, 2, 2, 1, '2026-12-10', 'Onaylandı', 'Bahçeli ev uygun görüldü.'),
(2, 3, 1, 1, '2026-12-05', 'Teslim Edildi', 'Sözleşme imzalandı.'),
(3, 1, 3, NULL, '2026-12-15', 'Beklemede', 'Ön görüşme bekleniyor.'),
(4, 4, 4, NULL, '2026-12-16', 'Beklemede', 'İlk kontrol yapılacak.'),
(5, 5, 5, 1, '2026-12-12', 'Reddedildi', 'Hayvanın tedavisi sürüyor.');

INSERT INTO saglik_kaydi (kayit_id, hayvan_id, islem_turu, islem_tarihi, sonraki_tarih, veteriner_notu) VALUES
(1, 1, 'Karma Aşı', '2026-11-20', '2026-12-28', 'İyi durumda.'),
(2, 2, 'Kuduz Aşısı', '2026-11-15', '2027-11-15', 'Tamamlandı.'),
(3, 3, 'Kısırlaştırma', '2026-10-01', NULL, 'Sorunsuz iyileşti.'),
(4, 4, 'İç Dış Parazit', '2026-12-01', '2027-02-01', 'Tekrarlanacak.'),
(5, 5, 'Antibiyotik Tedavisi', '2026-12-11', '2026-12-25', 'Kontrol gerekli.');
