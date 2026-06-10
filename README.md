# 📊 End-to-End HR Analytics Project: Data Warehousing, SQL & Power BI

Bu proje; bir şirketin insan kaynakları (İK) verilerini analiz etmek, çalışan performanslarını izlemek, demografik dağılımları incelemek ve **"Yüksek İstifa Riski (Turnover Risk)"** taşıyan personelleri önceden tespit etmek amacıyla geliştirilmiş uçtan uca (end-to-end) bir iş zekası projesidir.

---

## 🛠️ Kullanılan Teknolojiler ve Mimari

* **Veri Tabanı Katmanı:** Microsoft SQL Server (MSSQL 2022)
* **Raporlama & BI Katmanı:** Microsoft Power BI Desktop
* **Veri Modelleme:** İlişkisel Mimari (1-to-Many Relationships)
* **Hesaplama Motoru:** Gelişmiş DAX (Data Analysis Expressions) ve SQL Görünümleri (Views)

---

## 🚀 Proje Adımları & Veri Ambarı (Data Warehouse) Tasarımı

### 1. SQL Veri Hazırlığı ve Tekilleştirme (Data Wrangling)
`Employee` (Ana Çalışan) tablosu ile yıllara sari geçmiş puanları barındıran `PerformanceRating` (Performans) tablosunun bire-çok ilişkisinden kaynaklanan veri şişmesi (duplicate satırlar) kontrol altına alınmıştır. Raporlama performansını optimize etmek amacıyla veri tabanı seviyesinde iş mantığı iki farklı **SQL View (Görünüm)** yapısına bölünmüştür:

* `v_HR_Employee_Master`: Şirketteki güncel çalışanların tekil kaydını barındırır. Headcount ve Finansal Maaş bütçesi bu görünüm üzerinden doğrudan hesaplanır.
* `v_HR_Master_Report`: Çalışanların dönemsel anket, memnuniyet puanlarını ve istifa riski durumunu belirleyen kural setlerini içerir.

### 2. Güçlü DAX Ölçüleri (Measures) ile Hesaplama Katmanı
Power BI üzerinde karmaşıklığı önlemek adına tüm iş mantığı hesaplamaları merkezi bir `_Ölçüler` (Measures Table) tablosunda toplanmıştır.

---

## 📈 Dashboard Çıktıları ve Temel Bulgular (Insights)

Proje çıktısı olarak hazırlanan yönetim paneli, karar vericilere şu kritik içgörüleri sunmaktadır:
1. **İnsan Gücü Analizi:** Şirkette aktif olarak çalışan 1,470 personelin toplam maaş maliyeti **163M** seviyesindedir. Genel işten ayrılma oranı **%16** olarak gerçekleşmiştir.
2. **Yüksek İstifa Riski Taşıyanlar:** Son terfi tarihinden itibaren uzun süre geçmiş ve iş tatmini (Job Satisfaction) kritik seviyede düşük olan **625 çalışan** yüksek risk grubunda etiketlenmiştir. Bu veri, İK departmanının doğrudan proaktif aksiyon almasını tetikler.

![Dashboard Preview](Assets/dashboard_preview.png)

---


## 📬 İletişim
Bu proje ile ilgili sorularınız veya önerileriniz için benimle [LinkedIn profilim](https://www.linkedin.com/in/deniz-bal-64838b225) üzerinden iletişime geçebilirsiniz.

---


## 📂 Dosya Yapısı

```text
├── SQL_Scripts/
│   └── Create_Views.sql        # Görünümleri oluşturan T-SQL kodları
├── PowerBI_Report/
│   └── HR_Analysis_Dashboard.pbix  # Tamamlanmış Power BI Projesi
├── Assets/
│   └── dashboard_preview.png   # Dashboard Ekran Görüntüsü
└── README.md                   # Proje Açıklama Dokümanı
