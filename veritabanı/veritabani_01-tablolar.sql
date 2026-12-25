-- =========================================================
-- PatiDostu Geçici Bakımevi Sahiplendirme ve Sağlık Takip Sistemi
-- 01-tablolar.sql (Tablo Tanımları ve Kısıtlar - 3NF)
-- Hazırlayan: Nehir Bozat (2501022011)
-- =========================================================

CREATE TABLE kullanici (
    kullanici_id INTEGER PRIMARY KEY,
    ad_soyad     VARCHAR(100) NOT NULL,
    eposta       VARCHAR(120) NOT NULL UNIQUE,
    rol          VARCHAR(30)  NOT NULL CHECK (rol IN ('Yönetici', 'Veteriner', 'Gönüllü')),
    sifre_hash   VARCHAR(255) NOT NULL
);

CREATE TABLE hayvan (
    hayvan_id INTEGER PRIMARY KEY,
    ad        VARCHAR(50)  NOT NULL,
    tur       VARCHAR(20)  NOT NULL CHECK (tur IN ('Kedi', 'Köpek')),
    irk       VARCHAR(50),
    yas_ay    INTEGER      NOT NULL CHECK (yas_ay >= 0),
    cinsiyet  VARCHAR(10)  NOT NULL CHECK (cinsiyet IN ('Dişi', 'Erkek')),
    durum     VARCHAR(25)  NOT NULL CHECK (durum IN ('Müsait', 'Rezerve', 'Sahiplendirildi', 'Tedavide'))
);

CREATE TABLE aday_sahip (
    aday_id        INTEGER PRIMARY KEY,
    ad_soyad       VARCHAR(100) NOT NULL,
    telefon        VARCHAR(20)  NOT NULL,
    eposta         VARCHAR(120) NOT NULL UNIQUE,
    ev_tipi        VARCHAR(30)  NOT NULL,
    deneyim_var_mi INTEGER      NOT NULL DEFAULT 0 CHECK (deneyim_var_mi IN (0, 1))
);

CREATE TABLE basvuru (
    basvuru_id       INTEGER PRIMARY KEY,
    hayvan_id        INTEGER     NOT NULL REFERENCES hayvan(hayvan_id),
    aday_id          INTEGER     NOT NULL REFERENCES aday_sahip(aday_id),
    degerlendiren_id INTEGER     REFERENCES kullanici(kullanici_id),
    basvuru_tarihi   DATE        NOT NULL,
    durum            VARCHAR(20) NOT NULL CHECK (durum IN ('Beklemede', 'Onaylandı', 'Reddedildi', 'Teslim Edildi')),
    aciklama         VARCHAR(255)
);

CREATE TABLE saglik_kaydi (
    kayit_id       INTEGER PRIMARY KEY,
    hayvan_id      INTEGER     NOT NULL REFERENCES hayvan(hayvan_id),
    islem_turu     VARCHAR(50) NOT NULL,
    islem_tarihi   DATE        NOT NULL,
    sonraki_tarih  DATE,
    veteriner_notu VARCHAR(255),
    CHECK (sonraki_tarih IS NULL OR sonraki_tarih >= islem_tarihi)
);
