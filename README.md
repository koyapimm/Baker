# 🍞 Baker - Dinamik Fırın Web Uygulaması

Modern, dinamik ve tamamen yönetilebilir fırın web sitesi. .NET 6 Web API, ASP.NET Core MVC ve SQL Server ile geliştirilmiştir.

![Hero Section](Baker.WebUI/wwwroot/hero.png)

## ✨ Özellikler

### 🌐 Frontend
- **Modern UI/UX** - Bootstrap 5 ile tasarlanmış profesyonel fırın teması
- **Responsive Tasarım** - Tüm cihazlarda mükemmel görüntüleme
- **ViewComponent Mimarisi** - Modüler ve yeniden kullanılabilir bileşenler
- **Smooth Animations** - Akıcı geçişler ve kullanıcı deneyimi
- **SEO Uyumlu** - Arama motorları için optimize edilmiş yapı

### 🛍️ Ana Site Bölümleri
- **Hero Section** - Etkileyici ana görsel ve slogan
- **Hakkımızda** - Firma tanıtımı ve misyon
- **Hizmetlerimiz** - Özel sipariş, catering ve teslimat hizmetleri
- **Ürünler** - Kategorilenmiş ekmek, pasta ve kurabiye ürünleri
- **Şeflerimiz** - Usta şef ekibi tanıtımı
- **Müşteri Yorumları** - Gerçek müşteri deneyimleri
- **İstatistikler** - Ürün çeşidi, müşteri sayısı ve deneyim
- **Galeri** - Ürün fotoğrafları showcase
- **İletişim** - Mesaj gönderimi ve abone olma

![Services](Baker.WebUI/wwwroot/services.png)

### 📊 İstatistikler
![Stats](Baker.WebUI/wwwroot/stats.png)

### 🎯 Ürünlerimiz
![Products](Baker.WebUI/wwwroot/products.png)

### 💬 Müşteri Yorumları
![Testimonials](Baker.WebUI/wwwroot/testimonials.png)

## 🔐 Admin Panel

Güçlü ve kullanıcı dostu yönetim paneli ile tüm içerikleri kolayca yönetin.

### Dashboard Özellikleri
- **Genel İstatistikler** - Ürün, şef, müşteri sayıları
- **Son Bildirimler** - Sistem bildirimleri ve güncellemeler
- **Hızlı Erişim** - Tüm yönetim modüllerine tek tıkla ulaşım

### Yönetim Modülleri

#### 📦 Ürün Yönetimi
![Admin Products](Baker.WebUI/wwwroot/admin-products.png)
- Ürün ekleme, düzenleme, silme
- Kategori bazlı filtreleme
- Fiyat ve stok yönetimi
- Ürün görseli yükleme

#### 👨🍳 Şef Yönetimi
![Admin Chefs](Baker.WebUI/wwwroot/admin-chefs.png)
- Şef profilleri oluşturma
- Ünvan ve pozisyon tanımlama
- Fotoğraf yükleme
- Aktif/pasif durumu

#### 🖼️ Galeri Yönetimi
![Admin Gallery](Baker.WebUI/wwwroot/admin-gallery.png)
- Görsel yükleme ve düzenleme
- Başlık ve açıklama ekleme
- Toplu görsel yönetimi

#### 💬 Müşteri Yorumları
![Admin Testimonials](Baker.WebUI/wwwroot/admin-testimonials.png)
- Yorum onaylama/reddetme
- Müşteri bilgileri yönetimi
- Yıldız puanlama sistemi

#### 🔔 Bildirim Yönetimi
![Admin Notifications](Baker.WebUI/wwwroot/admin-notification.png)
- Sistem bildirimleri
- Durum takibi (Okundu/Okunmadı)
- Bildirim önceliklendirme

## 🛠️ Teknolojiler

| Kategori | Teknoloji |
|----------|-----------|
| **Backend Framework** | ASP.NET Core 6.0 Web API |
| **Frontend Framework** | ASP.NET Core 6.0 MVC |
| **ORM** | Entity Framework Core 6.0 |
| **Veritabanı** | SQL Server |
| **UI Template** | Bootstrap 5 - Baker Theme |
| **Veri Transferi** | DTO (Data Transfer Objects) |
| **HTTP Client** | HttpClient |
| **Design Pattern** | Repository Pattern, ViewComponent Pattern |

## 📁 Proje Yapısı

```
Baker/
├── Baker.WebApi/
│   ├── Controllers/           # API Controller'ları
│   │   ├── ProductController.cs
│   │   ├── ChefController.cs
│   │   ├── CategoryController.cs
│   │   ├── TestimonialController.cs
│   │   ├── ServicesController.cs
│   │   ├── GalleryController.cs
│   │   ├── MessageController.cs
│   │   ├── NotificationController.cs
│   │   ├── AddressInfoController.cs
│   │   ├── SubscribeController.cs
│   │   ├── AboutController.cs
│   │   └── AdminController.cs
│   ├── Entities/              # Entity Modelleri (Veritabanı Tabloları)
│   ├── Dto/                   # Data Transfer Objects
│   │   ├── CreateDto/
│   │   ├── UpdateDto/
│   │   └── ResultDto/
│   ├── Context/               # DbContext
│   └── Migrations/            # EF Core Migrations
│
├── Baker.WebUI/
│   ├── Controllers/
│   │   ├── DefaultController.cs      # Ana site
│   │   └── Admin/                    # Admin controller'ları
│   ├── Views/
│   │   ├── Default/                  # Ana sayfa
│   │   ├── Admin/                    # Admin views
│   │   └── Shared/
│   │       └── Components/           # ViewComponent'ler
│   │           ├── _DefaultHeadComponentPartial/
│   │           ├── _DefaultTopbarComponentPartial/
│   │           ├── _DefaultNavbarComponentPartial/
│   │           ├── _DefaultFeatureComponentPartial/
│   │           ├── _DefaultStatisticComponentPartial/
│   │           ├── _DefaultAboutComponentPartial/
│   │           ├── _DefaultProductComponentPartial/
│   │           ├── _DefaultServiceComponentPartial/
│   │           ├── _DefaultChefComponentPartial/
│   │           ├── _DefaultTestimonialComponentPartial/
│   │           ├── _DefaultFooterComponentPartial/
│   │           └── _DefaultScriptComponentPartial/
│   ├── ViewComponents/               # ViewComponent sınıfları
│   ├── wwwroot/
│   │   ├── css/                      # Stil dosyaları
│   │   ├── js/                       # JavaScript dosyaları
│   │   ├── img/                      # Görseller
│   │   └── (screenshots in root)     # README görselleri
│   └── Services/                     # HttpClient servisleri
│
└── README.md
```

## 🗄️ Veritabanı Yapısı

Proje 12 tablo içermektedir:

### Temel Tablolar
1. **Products** - Ürün bilgileri
   - Id, Name, Description, Price, CategoryId, ImageUrl, IsActive
   
2. **Categories** - Ürün kategorileri
   - Id, Name, Description, Icon

3. **Chefs** - Şef bilgileri
   - Id, Name, Title, ImageUrl, Description

4. **Features** - Özellikler/Hizmetler
   - Id, Title, Description, Icon

5. **Testimonials** - Müşteri yorumları
   - Id, CustomerName, Position, Comment, ImageUrl, Rating

6. **Services** - Hizmetler
   - Id, Title, Description, Icon

7. **Gallery** - Galeri görselleri
   - Id, Title, ImageUrl, Description

8. **Messages** - İletişim mesajları
   - Id, Name, Email, Subject, MessageContent, Status, CreatedDate

9. **Notifications** - Bildirimler
   - Id, Title, Description, Status, CreatedDate

10. **AddressInfo** - Adres ve iletişim bilgileri
    - Id, Address, Phone, Email, MapUrl

11. **Subscribers** - E-posta aboneleri
    - Id, Email, SubscribedDate, IsActive

12. **About** - Hakkımızda bilgileri
    - Id, Title, Description, ImageUrl

## 🚀 Kurulum

### Gereksinimler
- .NET 6.0 SDK veya üzeri
- SQL Server (LocalDB, Express veya Full)
- Visual Studio 2022 / VS Code / Rider
- Git

### Adım 1: Repository'yi Klonlayın
```bash
git clone https://github.com/kullaniciadi/Baker.git
cd Baker
```

### Adım 2: Veritabanı Bağlantısını Yapılandırın

**Baker.WebApi/appsettings.json** dosyasını açın ve connection string'i güncelleyin:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=BakerDb;Trusted_Connection=True;"
  }
}
```

### Adım 3: Veritabanını Oluşturun

Package Manager Console'da:
```bash
cd Baker.WebApi
dotnet ef database update
```

Veya Visual Studio Package Manager Console:
```powershell
Update-Database
```

### Adım 4: API'yi Başlatın

```bash
cd Baker.WebApi
dotnet run
```

API şu adreste çalışacaktır: `https://localhost:7283`

### Adım 5: WebUI'yi Başlatın

Yeni bir terminal açın:
```bash
cd Baker.WebUI
dotnet run
```

WebUI şu adreste çalışacaktır: `https://localhost:7122`

### Adım 6: Her İki Projeyi Birlikte Çalıştırma (Önerilen)

Visual Studio'da:
1. Solution (veya `Baker.slnx`) dosyasına sağ tıklayın (veya proje özelliklerinden)
2. **Properties** > **Multiple startup projects** seçin
3. Her iki projeyi de **Start** olarak işaretleyin
4. F5'e basın

## 📡 API Endpoints

### Products
```
GET    /api/product
GET    /api/product/{id}
POST   /api/product
PUT    /api/product
DELETE /api/product/{id}
```

### Chefs
```
GET    /api/chef
GET    /api/chef/{id}
POST   /api/chef
PUT    /api/chef
DELETE /api/chef/{id}
```
*(Diğer endpointler benzer şekilde tekil isimle erişilebilir)*

## 🎨 Özelleştirme

### Renk Temasını Değiştirmek
`Baker.WebUI/wwwroot/css/style.css` dosyasında:

```css
:root {
  --primary: #E8BC86;
  --secondary: #1C1D1F;
  --dark: #0F0F0F;
  --light: #F8F9FA;
}
```

### Logo Değiştirmek
Yeni logo dosyanızı `wwwroot/img/` klasörüne koyun ve `_DefaultNavbarComponentPartial.cshtml` içinde güncelleyin.

## 🔐 Admin Panel Kullanımı

### Giriş
Admin paneline erişim: `https://localhost:7122/Admin/Product`

### Ürün Ekleme
1. **Ürünler** menüsüne tıklayın
2. **Yeni Ürün Ekle** butonuna basın
3. Ürün bilgilerini doldurun
4. Kategori seçin
5. Ürün görseli yükleyin
6. **Kaydet** butonuna tıklayın

## 🧪 Test

### API Testleri
```bash
# Tüm ürünleri getir
curl https://localhost:7283/api/product

# Belirli bir ürünü getir
curl https://localhost:7283/api/product/1

# Yeni ürün ekle
curl -X POST https://localhost:7283/api/product \
  -H "Content-Type: application/json" \
  -d '{"name":"Köy Ekmeği","price":15.00,"categoryId":1}'
```

## 🙏 Teşekkürler

- [M&Y Yazılım Eğitim Akademi](https://www.muratyucedag.com/) - Eğitim ve rehberlik için
- [ThemeWagon](https://themewagon.com/) - Baker HTML Template için
- [ASP.NET Core Team](https://dotnet.microsoft.com/) - Harika framework için

---

⭐ Bu projeyi beğendiyseniz yıldız vermeyi unutmayın!

📢 Sorularınız için Issue açabilir veya Pull Request gönderebilirsiniz.

#AspNetCore #WebAPI #MVC #EntityFramework #SQLServer #Bootstrap #BakeryWebsite #DotNet6
