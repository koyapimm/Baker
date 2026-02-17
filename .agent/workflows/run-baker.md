---
description: Baker projesini nasıl başlatılır ve çalıştırılır
---

# Baker Projesini Çalıştırma Rehberi

## Önkoşullar
- .NET 6.0 SDK yüklü olmalı
- SQL Server çalışır durumda olmalı (SSMS veya Windows Services'ten kontrol edin)

## 1. SQL Server'ı Başlatma

SQL Server'ın çalıştığından emin olun. İki yol var:

### Yol 1: Windows Servisleri (Services)
1. `Win + R` tuşlarına basın
2. `services.msc` yazıp Enter'a basın
3. Listede **SQL Server (MSSQLSERVER)** veya **SQL Server (SQLEXPRESS)** bulun
4. Durumu **Running** değilse sağ tık → **Start** yapın

### Yol 2: PowerShell (Yönetici olarak)
```powershell
# SQL Server Express için
net start MSSQL$SQLEXPRESS

# veya SQL Server standart için
net start MSSQLSERVER
```

## 2. API Projesini Başlatma (İlk bu başlatılmalı!)

// turbo
```powershell
cd c:\Users\masya\source\repos\Baker
dotnet run --project Baker.WebApi
```

API şu adreste çalışacak: **https://localhost:7283**

> ⚠️ İlk çalıştırmada veritabanı tabloları otomatik oluşturulur (EF Core Migration).

## 3. Web UI Projesini Başlatma (Yeni terminal penceresi açın)

// turbo
```powershell
cd c:\Users\masya\source\repos\Baker
dotnet run --project Baker.WebUI
```

Web sitesi şu adreste çalışacak: **https://localhost:7122**

## 4. Veritabanına Örnek Veri Ekleme (İsteğe bağlı)

Eğer veritabanı boşsa, hazır script ile veri ekleyebilirsiniz:

```powershell
cd c:\Users\masya\source\repos\Baker

# Temel veriler (kategoriler, ürünler, şefler, hizmetler, about, galeri, adres)
powershell -ExecutionPolicy Bypass -File seed_data.ps1

# Ek veriler (daha fazla ürün, mesajlar, referanslar)
powershell -ExecutionPolicy Bypass -File seed_data_extra.ps1
```

## 5. Erişim Adresleri

| Sayfa | Adres |
|-------|-------|
| **Ana Site** | https://localhost:7122/Default |
| **Admin Panel** | https://localhost:7122/AdminLayout |
| **API (Swagger)** | https://localhost:7283/swagger |

## Sık Karşılaşılan Sorunlar

### "Bağlantı hatası" / Veriler gözükmüyor
→ SQL Server çalışmıyor olabilir. Yukarıdaki 1. adımı kontrol edin.

### "Port kullanımda" hatası
→ Zaten çalışan bir proje var. Terminali kapatın veya `Ctrl+C` ile durdurun.

### Veri silindi / kayboldu
→ SQL Server kapandıysa InMemory değil disk tabanlı olduğu için veriler korunur. SQL Server'ı yeniden başlatın.
