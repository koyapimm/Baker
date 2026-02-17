[Net.ServicePointManager]::ServerCertificateValidationCallback = {$true}
$baseUrl = "https://localhost:7283/api"

function Api-Get($endpoint) {
    try {
        $r = Invoke-WebRequest -Uri "$baseUrl/$endpoint" -UseBasicParsing
        return $r.Content | ConvertFrom-Json
    } catch { return $null }
}

function Api-Post($endpoint, $body) {
    try {
        $json = $body | ConvertTo-Json -Depth 10
        $r = Invoke-WebRequest -Uri "$baseUrl/$endpoint" -Method Post -Body $json -ContentType "application/json; charset=utf-8" -UseBasicParsing
        Write-Host "  + OK: $endpoint" -ForegroundColor Green
        return $r
    } catch {
        Write-Host "  x FAIL: $endpoint -> $($_.Exception.Message)" -ForegroundColor Red
        return $null
    }
}

function Api-Delete($endpoint, $id) {
    try {
        Invoke-WebRequest -Uri "$baseUrl/$endpoint/$id" -Method Delete -UseBasicParsing | Out-Null
    } catch {}
}

# ==========================================
# ADIM 1: VERITABANINI SIFIRLA
# ==========================================
Write-Host "`n========================================" -ForegroundColor Yellow
Write-Host "  ADIM 1: Veritabani sifirlaniyor" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow

try {
    $wc = New-Object System.Net.WebClient
    $wc.Encoding = [System.Text.Encoding]::UTF8
    # DELETE method with WebClient
    $uri = New-Object System.Uri("$baseUrl/Admin/reset-database")
    $result = $wc.UploadString($uri, "DELETE", "")
    Write-Host "  Veritabani sifirlandi! ID'ler 1'den baslayacak." -ForegroundColor Green
} catch {
    Write-Host "  Reset hatasi: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "  Devam ediliyor..." -ForegroundColor Yellow
}

# ==========================================
# ADIM 2: KATEGORILER (once bunlar eklenmeli)
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 2: Kategoriler ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$catNames = @("Ekmekler", "Pastalar", "Kurabiyeler", "Tatlılar")
$catDescs = @("Taze ve lezzetli ekmek çeşitleri", "Özel günler için pastalar", "El yapımı kurabiyeler", "Geleneksel ve modern tatlılar")
$catIds = @{}

for ($i = 0; $i -lt $catNames.Count; $i++) {
    Api-Post "Category" @{ CategoryName = $catNames[$i]; Description = $catDescs[$i] }
}

# Eklenen kategorilerin gercek ID'lerini al
Start-Sleep -Seconds 1
$insertedCats = Api-Get "Category"
foreach ($cat in $insertedCats) {
    $catIds[$cat.categoryName] = $cat.categoryId
    Write-Host "  Kategori: $($cat.categoryName) -> ID: $($cat.categoryId)" -ForegroundColor DarkCyan
}

# ==========================================
# ADIM 3: URUNLER (dogru CategoryId ile)
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 3: Urunler ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$ekmekId = $catIds["Ekmekler"]
$pastaId = $catIds["Pastalar"]
$kurabiyeId = $catIds["Kurabiyeler"]
$tatliId = $catIds["Tatlilar"]

$products = @(
    # Ekmekler
    @{ Name = "Köy Ekmeği"; Price = 15.00; ImageUrl = "/baker-1.0.0/img/products/bread-1.jpg"; CategoryId = $ekmekId },
    @{ Name = "Ekşi Mayalı Ekmek"; Price = 22.00; ImageUrl = "/baker-1.0.0/img/products/bread-2.jpg"; CategoryId = $ekmekId },
    @{ Name = "Cevizli Ekmek"; Price = 25.00; ImageUrl = "/baker-1.0.0/img/products/bread-3.jpg"; CategoryId = $ekmekId },
    @{ Name = "Zeytinli Focaccia"; Price = 28.00; ImageUrl = "/baker-1.0.0/img/products/bread-4.jpg"; CategoryId = $ekmekId },
    @{ Name = "Çörek Otlu Ekmek"; Price = 20.00; ImageUrl = "/baker-1.0.0/img/products/bread-5.jpg"; CategoryId = $ekmekId },
    # Pastalar
    @{ Name = "Çilekli Pasta"; Price = 250.00; ImageUrl = "/baker-1.0.0/img/products/cake-1.jpg"; CategoryId = $pastaId },
    @{ Name = "Çikolatalı Pasta"; Price = 220.00; ImageUrl = "/baker-1.0.0/img/products/cake-2.jpg"; CategoryId = $pastaId },
    @{ Name = "Red Velvet Pasta"; Price = 280.00; ImageUrl = "/baker-1.0.0/img/products/cake-3.jpg"; CategoryId = $pastaId },
    @{ Name = "Havuçlu Tarçınlı Pasta"; Price = 190.00; ImageUrl = "/baker-1.0.0/img/products/cake-4.jpg"; CategoryId = $pastaId },
    # Kurabiyeler
    @{ Name = "Tereyağlı Kurabiye"; Price = 45.00; ImageUrl = "/baker-1.0.0/img/products/cookie-1.jpg"; CategoryId = $kurabiyeId },
    @{ Name = "Çikolatalı Kurabiye"; Price = 50.00; ImageUrl = "/baker-1.0.0/img/products/cookie-2.jpg"; CategoryId = $kurabiyeId },
    @{ Name = "Fındıklı Kurabiye"; Price = 48.00; ImageUrl = "/baker-1.0.0/img/products/cookie-3.jpg"; CategoryId = $kurabiyeId },
    @{ Name = "Makaron Set"; Price = 120.00; ImageUrl = "/baker-1.0.0/img/products/cookie-4.jpg"; CategoryId = $kurabiyeId },
    # Tatlilar
    @{ Name = "Baklava"; Price = 180.00; ImageUrl = "/baker-1.0.0/img/products/dessert-1.jpg"; CategoryId = $tatliId },
    @{ Name = "Profiterol"; Price = 85.00; ImageUrl = "/baker-1.0.0/img/products/dessert-2.jpg"; CategoryId = $tatliId },
    @{ Name = "Brownie"; Price = 55.00; ImageUrl = "/baker-1.0.0/img/products/dessert-3.jpg"; CategoryId = $tatliId },
    @{ Name = "Cheesecake Dilimi"; Price = 75.00; ImageUrl = "/baker-1.0.0/img/products/dessert-4.jpg"; CategoryId = $tatliId },
    @{ Name = "Künefe"; Price = 95.00; ImageUrl = "/baker-1.0.0/img/products/dessert-5.jpg"; CategoryId = $tatliId }
)
foreach ($p in $products) { Api-Post "Product" $p }

# ==========================================
# ADIM 4: SEFLER
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 4: Sefler ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$chefs = @(
    @{ Name = "Ahmet Yılmaz"; Title = "Baş Şef"; ImageUrl = "/baker-1.0.0/img/team-1.jpg" },
    @{ Name = "Fatma Kaya"; Title = "Pasta Şefi"; ImageUrl = "/baker-1.0.0/img/team-2.jpg" },
    @{ Name = "Mehmet Demir"; Title = "Ekmek Ustası"; ImageUrl = "/baker-1.0.0/img/team-3.jpg" },
    @{ Name = "Elif Şahin"; Title = "Tatlı Şefi"; ImageUrl = "/baker-1.0.0/img/team-4.jpg" },
    @{ Name = "Burak Özdemir"; Title = "Catering Şefi"; ImageUrl = "/baker-1.0.0/img/team-1.jpg" }
)
foreach ($c in $chefs) { Api-Post "Chef" $c }

# ==========================================
# ADIM 5: HIZMETLER
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 5: Hizmetler ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$services = @(
    @{ Title = "Özel Sipariş"; Description = "Doğum günü, yıldönümü ve özel günleriniz için kişiye özel pasta ve ürün siparişi verin."; Icon = "fa fa-birthday-cake" },
    @{ Title = "Catering Hizmeti"; Description = "Kurumsal etkinlikler, düğünler ve özel toplantalarınız için profesyonel catering hizmeti."; Icon = "fa fa-truck" },
    @{ Title = "Doğum Günü Pastaları"; Description = "Çocuklarınız ve sevdikleriniz için temalı, özel tasarım doğum günü pastaları."; Icon = "fa fa-gift" },
    @{ Title = "Ücretsiz Teslimat"; Description = "İstanbul içi 100 TL ve üzeri siparişlerde ücretsiz teslimat imkanı."; Icon = "fa fa-motorcycle" }
)
foreach ($s in $services) { Api-Post "Services" $s }

# ==========================================
# ADIM 6: HAKKIMIZDA
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 6: Hakkimizda ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Api-Post "About" @{
    Title = "Baker Fırıncılık - 1995'ten Beri"
    Description = "Baker olarak 1995 yılından bu yana geleneksel lezzetleri modern tekniklerle birleştiriyoruz. Taze, doğal ve katkı maddesiz ürünlerimizle müşterilerimize en iyi fırıncılık deneyimini sunuyoruz. Usta şeflerin elinden çıkan ekmekler, pastalar ve tatlılar ile sofranıza lezzet katıyoruz."
    ImageUrl = "https://images.unsplash.com/photo-1517433670267-08bbd4be890f?w=600"
}

# ==========================================
# ADIM 7: REFERANSLAR
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 7: Referanslar ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$testimonials = @(
    @{ Name = "Ayşe Yıldız"; Title = "Düzenli Müşteri"; Description = "Baker'in ekmekleri her zaman taptaze. Ailecek en sevdiğimiz fırınımız. Her sabah buradan ekmek almadan günümüze başlamıyoruz!"; ImageUrl = "/baker-1.0.0/img/testimonial-1.jpg" },
    @{ Name = "Kemal Doğan"; Title = "Müşteri"; Description = "Her sabah işten önce uğrayıp taze ekmek alıyorum. Ekşi mayalı ekmekleri şehrin en iyisi! Personel de çok güler yüzlü ve ilgili."; ImageUrl = "/baker-1.0.0/img/testimonial-2.jpg" },
    @{ Name = "Seda Yıldız"; Title = "Düğün Organizatörü"; Description = "Müşterilerime her zaman Baker'i tavsiye ediyorum. Düğün pastaları hem görselde hem lezzette kusursuz. 5 yıldır birlikte çalışıyoruz."; ImageUrl = "/baker-1.0.0/img/testimonial-3.jpg" },
    @{ Name = "Mehmet Kara"; Title = "Kurumsal Müşteri"; Description = "Baker, şirketimizin tüm etkinlikleri için pastane ihtiyacını karşılıyor. Profesyonel hizmetleri ve zamanında teslimattan memnunuz."; ImageUrl = "/baker-1.0.0/img/testimonial-4.jpg" },
    @{ Name = "Zehra Aksoy"; Title = "Müşteri"; Description = "Çocuklarımın doğum günü pastalarını hep buradan yaptırıyorum. Her seferinde hayal ettiğimden bile güzel oluyor. Teşekkürler Baker!"; ImageUrl = "/baker-1.0.0/img/testimonial-1.jpg" },
    @{ Name = "Can Türker"; Title = "Gurme Blogger"; Description = "Baker'in artizanal ekmeklerini blogumda inceledim. Ekşi mayalı ve cevizli ekmekleri gerçekten üst düzey. İstanbul'un gizli hazinesi!"; ImageUrl = "/baker-1.0.0/img/testimonial-2.jpg" }
)
foreach ($t in $testimonials) { Api-Post "Testimonial" $t }

# ==========================================
# ADIM 8: GALERI
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 8: Galeri ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$gallery = @(
    @{ Title = "Fırınımız"; ImageUrl = "https://images.unsplash.com/photo-1517433670267-08bbd4be890f?w=600" },
    @{ Title = "Taze Ekmekler"; ImageUrl = "https://images.unsplash.com/photo-1509440159596-0249088772ff?w=600" },
    @{ Title = "Pasta Vitrini"; ImageUrl = "https://images.unsplash.com/photo-1488477181946-6428a0291777?w=600" },
    @{ Title = "Ekmek Yapım Süreci"; ImageUrl = "https://images.unsplash.com/photo-1556217477-d325251ece38?w=600" },
    @{ Title = "Kurabiye Çeşitleri"; ImageUrl = "https://images.unsplash.com/photo-1548365328-8c6db3220e4c?w=600" },
    @{ Title = "Catering Hizmeti"; ImageUrl = "https://images.unsplash.com/photo-1555244162-803834f70033?w=600" },
    @{ Title = "Atölyemiz"; ImageUrl = "https://images.unsplash.com/photo-1558618666-fcd25c85f82e?w=600" },
    @{ Title = "Tatlı Çeşitlerimiz"; ImageUrl = "https://images.unsplash.com/photo-1587314168485-3236d6710814?w=600" }
)
foreach ($g in $gallery) { Api-Post "Gallery" $g }

# ==========================================
# ADIM 9: MESAJLAR
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 9: Mesajlar ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$messages = @(
    @{ Name = "Ayşe Demir"; Email = "ayse.demir@gmail.com"; Subject = "Düğün Pastası Siparişi"; Content = "Merhaba, 15 Mart tarihinde yapılacak düğünümüz için 3 katlı bir pasta sipariş etmek istiyoruz. Detayları görüşmek için numaram: 0532 123 45 67. Teşekkürler." },
    @{ Name = "Mehmet Yilmaz"; Email = "m.yilmaz@hotmail.com"; Subject = "Catering Fiyat Teklifi"; Content = "Şirketimizin yılsonu kokteyli için 150 kişilik catering hizmeti almak istiyoruz. 28 Aralık tarihinde, İstanbul Levent bölgesi. Fiyat teklifi alabilir miyiz?" },
    @{ Name = "Fatma Koc"; Email = "fatma.koc@outlook.com"; Subject = "Glutensiz Ürün Var mı?"; Content = "Merhabalar, çocuğumun gluten alerjisi var. Glutensiz ekmek veya kurabiye çeşitleriniz var mı? Varsa sipariş vermek istiyorum." },
    @{ Name = "Ali Ozkan"; Email = "ali.ozkan@gmail.com"; Subject = "Toptan Satış"; Content = "Küçük bir kafe işletiyorum ve taze ekmek tedarikçi arıyorum. Günlük 50 adet ekmek alımı için toptan fiyat teklifi alabilir miyim?" },
    @{ Name = "Zeynep Arslan"; Email = "zeynep.a@gmail.com"; Subject = "Teşekkür Mesajı"; Content = "Geçen hafta çocuğumun doğum günü için sipariş ettiğim unicorn temalı pasta muhteşemdi! Çocuklar bayıldı. Çok teşekkür ederim." },
    @{ Name = "Burak Can"; Email = "burak.can@yahoo.com"; Subject = "Franchise Başvurusu"; Content = "Baker markasinin franchise sistemini ogrenmek istiyorum. Ankara'da bir sube acmak istiyorum. Franchise sartlari hakkinda bilgi alabilir miyim?" },
    @{ Name = "Selin Kaya"; Email = "selin.k@gmail.com"; Subject = "Staj Başvurusu"; Content = "Merhaba, gastronomi bolumunde okuyorum. Baker'da staj yapma imkani var mi? CV'mi ekte gonderiyorum." },
    @{ Name = "Emre Turk"; Email = "emre.turk@icloud.com"; Subject = "Şikayet - Yanlış Sipariş"; Content = "Dün verdimiz siparişe çilekli pasta yerine çikolatalı pasta geldi. Sipariş no #4521. Lütfen konuyu çözerseniz sevinirim." }
)
foreach ($m in $messages) { Api-Post "Message" $m }

# ==========================================
# ADIM 10: ADRES BILGILERI
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 10: Adres bilgileri ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Api-Post "AddressInfo" @{
    Address = "Istiklal Caddesi No: 42, Beyoglu, Istanbul"
    Phone = "+90 212 555 12 34"
    Email = "info@baker.com.tr"
    OpenHours = "Pazartesi - Cumartesi: 07:00 - 21:00 | Pazar: 08:00 - 18:00"
    MapUrl = "https://maps.google.com/?q=41.0082,28.9784"
}

# ==========================================
# ADIM 11: ABONELER
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 11: Aboneler ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$subscribes = @(
    @{ Email = "ayse.demir@gmail.com"; IsActive = $true; CreatedDate = "2025-12-01T10:00:00" },
    @{ Email = "mehmet.yilmaz@hotmail.com"; IsActive = $true; CreatedDate = "2025-12-05T14:30:00" },
    @{ Email = "fatma.koc@outlook.com"; IsActive = $true; CreatedDate = "2025-12-10T09:15:00" },
    @{ Email = "ali.ozkan@gmail.com"; IsActive = $true; CreatedDate = "2026-01-02T16:45:00" },
    @{ Email = "zeynep.arslan@gmail.com"; IsActive = $true; CreatedDate = "2026-01-08T11:20:00" },
    @{ Email = "burak.can@yahoo.com"; IsActive = $false; CreatedDate = "2025-11-20T13:00:00" },
    @{ Email = "selin.kaya@gmail.com"; IsActive = $true; CreatedDate = "2026-01-15T08:30:00" },
    @{ Email = "emre.turk@icloud.com"; IsActive = $true; CreatedDate = "2026-01-20T17:00:00" },
    @{ Email = "deniz.yildirim@gmail.com"; IsActive = $true; CreatedDate = "2026-02-01T12:00:00" },
    @{ Email = "ceren.aksoy@outlook.com"; IsActive = $true; CreatedDate = "2026-02-10T09:45:00" }
)
foreach ($s in $subscribes) { Api-Post "Subscribe" $s }

# ==========================================
# ADIM 12: BILDIRIMLER
# ==========================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  ADIM 12: Bildirimler ekleniyor" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$notifications = @(
    @{ Title = "Yeni Sipariş"; Description = "Ayşe Demir 3 katlı düğün pastası sipariş etti."; IsRead = $false; CreatedDate = "2026-02-16T10:00:00" },
    @{ Title = "Stok Uyarısı"; Description = "Ekşi mayalı ekmek için un stoku azalıyor. Tedarikçi ile iletişime geçin."; IsRead = $false; CreatedDate = "2026-02-15T14:30:00" },
    @{ Title = "Yeni Mesaj"; Description = "Mehmet Yılmaz catering fiyat teklifi talebinde bulundu."; IsRead = $true; CreatedDate = "2026-02-14T09:15:00" },
    @{ Title = "Abone Artışı"; Description = "Bu hafta 5 yeni e-posta abonesi kazandınız!"; IsRead = $true; CreatedDate = "2026-02-13T16:00:00" },
    @{ Title = "Yorum Bildirimi"; Description = "Zehra Aksoy doğum günü pastası hakkında olumlu yorum bıraktı."; IsRead = $false; CreatedDate = "2026-02-12T11:30:00" },
    @{ Title = "Sistem Güncelleme"; Description = "Yeni menü fotoğrafları başarıyla yüklendi."; IsRead = $true; CreatedDate = "2026-02-10T08:00:00" }
)
foreach ($n in $notifications) { Api-Post "Notification" $n }

# ==========================================
# SONUC
# ==========================================
Write-Host "`n========================================" -ForegroundColor Green
Write-Host "  TAMAMLANDI!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green

$finalProducts = Api-Get "Product"
$finalCats = Api-Get "Category"
$finalChefs = Api-Get "Chef"
$finalMsgs = Api-Get "Message"
$finalSubs = Api-Get "Subscribe"
$finalNotifs = Api-Get "Notification"

Write-Host "`nVeritabani Durumu:" -ForegroundColor White
Write-Host "  Kategoriler  : $($finalCats.Count)" -ForegroundColor White
Write-Host "  Urunler      : $($finalProducts.Count)" -ForegroundColor White
Write-Host "  Sefler       : $($finalChefs.Count)" -ForegroundColor White
Write-Host "  Mesajlar     : $($finalMsgs.Count)" -ForegroundColor White
Write-Host "  Aboneler     : $($finalSubs.Count)" -ForegroundColor White
Write-Host "  Bildirimler  : $($finalNotifs.Count)" -ForegroundColor White

