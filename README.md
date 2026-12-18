# PatiDostu Geçici Bakımevi Sahiplendirme ve Sağlık Takip Sistemi

**Öğrenci:** Nehir Bozat (2501022011)  
**Ders:** Sistem Analizi ve Tasarımı – İstanbul Beykent Üniversitesi  
**Durum:** %20 Başlangıç Teslimi (Aşama 1 – Planlama). Aşama 2, 3, 4, SQL betikleri ve Google Stitch ekranları sonraki commit'lerle eklenecektir.

## 1. Kurum ve Sorun Tanımı
İstanbul Başakşehir'de faaliyet gösteren kurgusal PatiDostu Geçici Bakımevi'nde başvurular WhatsApp/kâğıt formlarla, sağlık kayıtları ise ayrı defterde tutulmaktadır. Çift başvurular, geciken aşı tarihleri ve elle birleştirilen Excel raporları temel sorunlardır.

## 2. Sistem Teklifi
- **Amaç:** Sahiplendirme başvurularını, temel sağlık/aşı geçmişini ve onay akışını tek merkezden yönetmek.
- **Roller:** Barınak Sorumlusu (Yönetici), Veteriner Hekim, Başvuru Sahibi / Gönüllü.

## 3. SWOT Özeti
- **Güçlü:** Sade süreç, istekli ekip.
- **Zayıf:** Dağınık defter/Excel verisi, BT bütçesi yok.
- **Fırsat:** Sosyal medya erişimi, düşük maliyetli kurulum.
- **Tehdit:** İnternet/cihaz kesintisi, kişisel veri güvenliği.

## 4. Ağırlıklı Sıralama Analizi (ASA)
- **Özel Geliştirme:** 8,40 (Seçildi)
- **Mevcut Durumu İyileştirme / Excel:** 6,45
- **Hazır Paket Yazılım:** 6,20

## 5. Proje Takvimi (Gantt)
```mermaid
gantt
    title PatiDostu Sistemi Proje Takvimi
    dateFormat YYYY-MM-DD
    section Asama 1 (%20)
    Kurum tanimi, teklif, SWOT, KBF, ASA, Gantt :done, 2026-12-18, 1d
    section Sonraki Asamalar
    Analiz ve VAD/VID :active, 2026-12-21, 2d
    Stitch ekranlari ve SQL :2026-12-23, 2d
