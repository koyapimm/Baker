[Net.ServicePointManager]::ServerCertificateValidationCallback = {$true}
$baseUrl = "https://localhost:7283/api"

function Post-Data($endpoint, $body) {
    try {
        $json = $body | ConvertTo-Json -Depth 10
        $response = Invoke-WebRequest -Uri "$baseUrl/$endpoint" -Method Post -Body $json -ContentType "application/json; charset=utf-8" -UseBasicParsing
        Write-Host "OK: $endpoint" -ForegroundColor Green
    } catch {
        Write-Host "FAIL: $endpoint -> $($_.Exception.Message)" -ForegroundColor Red
    }
}

# ========== MORE PRODUCTS ==========
Write-Host "`n=== EK URUNLER ===" -ForegroundColor Cyan
$products = @(
    @{ Name = "Cevizli Ekmek"; Price = 25.00; ImageUrl = "https://images.unsplash.com/photo-1586444248879-bc604bc77dbe?w=400"; CategoryId = 1 },
    @{ Name = "Zeytinli Foccacia"; Price = 28.00; ImageUrl = "https://images.unsplash.com/photo-1573140247632-f8fd74997d5c?w=400"; CategoryId = 1 },
    @{ Name = "Corek Otlu Ekmek"; Price = 20.00; ImageUrl = "https://images.unsplash.com/photo-1598373182133-52452f7691ef?w=400"; CategoryId = 1 },
    @{ Name = "Red Velvet Pasta"; Price = 280.00; ImageUrl = "https://images.unsplash.com/photo-1616541823729-00fe0aacd32c?w=400"; CategoryId = 2 },
    @{ Name = "Havuclu Tarcinli Pasta"; Price = 190.00; ImageUrl = "https://images.unsplash.com/photo-1621303837174-89787a7d4729?w=400"; CategoryId = 2 },
    @{ Name = "Profiterol"; Price = 85.00; ImageUrl = "https://images.unsplash.com/photo-1612203985729-70726954388c?w=400"; CategoryId = 4 },
    @{ Name = "Brownie"; Price = 55.00; ImageUrl = "https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=400"; CategoryId = 4 },
    @{ Name = "Cheesecake Dilimi"; Price = 75.00; ImageUrl = "https://images.unsplash.com/photo-1524351199678-941a58a3df50?w=400"; CategoryId = 4 },
    @{ Name = "Findikli Kurabiye"; Price = 48.00; ImageUrl = "https://images.unsplash.com/photo-1548365328-8c6db3220e4c?w=400"; CategoryId = 3 },
    @{ Name = "Makaron Set"; Price = 120.00; ImageUrl = "https://images.unsplash.com/photo-1569864358642-9d1684040f43?w=400"; CategoryId = 3 }
)
foreach ($p in $products) { Post-Data "Product" $p }

# ========== MORE CHEFS ==========
Write-Host "`n=== EK SEFLER ===" -ForegroundColor Cyan
$chefs = @(
    @{ Name = "Elif Sahin"; Title = "Tatli Sefi"; ImageUrl = "https://images.unsplash.com/photo-1595257841889-eca2678454e2?w=400" },
    @{ Name = "Burak Ozdemir"; Title = "Catering Sefi"; ImageUrl = "https://images.unsplash.com/photo-1583394293214-28ded15ee548?w=400" }
)
foreach ($c in $chefs) { Post-Data "Chef" $c }

# ========== MORE TESTIMONIALS ==========
Write-Host "`n=== EK REFERANSLAR ===" -ForegroundColor Cyan
$testimonials = @(
    @{ Name = "Mehmet Kara"; Title = "Kurumsal Musteri"; Description = "Baker, sirketimizin tum toplanti ve etkinlikleri icin pastane ihtiyacini karsilyor. Profesyonel hizmetleri ve zamaninda teslimatlarindan cok memnunuz."; ImageUrl = "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200" },
    @{ Name = "Seda Yildiz"; Title = "Dugun Organizatoru"; Description = "Musterilerime her zaman Baker'i tavsiye ediyorum. Dugun pastalari hem gorselde hem lezzette kusursuz. Birlikte calistigimiz 5 yilda hic sorun yasanmadi."; ImageUrl = "https://images.unsplash.com/photo-1580489944761-15a19d654956?w=200" },
    @{ Name = "Kemal Dogan"; Title = "Musteri"; Description = "Her sabah isten once ugrayip taze ekmek aliyorum. Eksi mayali ekmekleri sehrin en iyisi! Personel de cok guleryuzlu ve ilgili."; ImageUrl = "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200" }
)
foreach ($t in $testimonials) { Post-Data "Testimonial" $t }

# ========== MORE GALLERY ==========
Write-Host "`n=== EK GALERI ===" -ForegroundColor Cyan
$gallery = @(
    @{ Title = "Atolvemiz"; ImageUrl = "https://images.unsplash.com/photo-1556217477-d325251ece38?w=600" },
    @{ Title = "Ekmek Yapim Sureci"; ImageUrl = "https://images.unsplash.com/photo-1509440159596-0249088772ff?w=600" },
    @{ Title = "Kurabiye Cesitlerimiz"; ImageUrl = "https://images.unsplash.com/photo-1548365328-8c6db3220e4c?w=600" },
    @{ Title = "Catering Hizmeti"; ImageUrl = "https://images.unsplash.com/photo-1555244162-803834f70033?w=600" }
)
foreach ($g in $gallery) { Post-Data "Gallery" $g }

# ========== MESSAGES ==========
Write-Host "`n=== MESAJLAR ===" -ForegroundColor Cyan
$messages = @(
    @{ Name = "Ayse Demir"; Email = "ayse.demir@gmail.com"; Subject = "Dugun Pastasi Siparisi"; Content = "Merhaba, 15 Mart tarihinde yapilacak dugonumuz icin 3 katli bir pasta siparis etmek istiyoruz. Detaylari gorusmek icin numaram: 0532 123 45 67. Tesekkurler." },
    @{ Name = "Mehmet Yilmaz"; Email = "m.yilmaz@hotmail.com"; Subject = "Catering Fiyat Teklifi"; Content = "Sirketimizin yilsonu kokteyli icin 150 kisilik catering hizmeti almak istiyoruz. 28 Aralik tarihinde, Istanbul Levent bolgesi. Fiyat teklifi alabilir miyiz?" },
    @{ Name = "Fatma Koc"; Email = "fatma.koc@outlook.com"; Subject = "Glutensiz Urun Var mi?"; Content = "Merhabalar, cocugumun gluten alerjisi var. Glutensiz ekmek veya kurabiye cesitleriniz var mi? Varsa siparis vermek istiyorum. Bilgilendirirseniz sevinirim." },
    @{ Name = "Ali Ozkan"; Email = "ali.ozkan@gmail.com"; Subject = "Toptan Satis"; Content = "Kucuk bir kafe isletiyorum ve taze ekmek tedarikcinizi ariyorum. Gunluk 50 adet ekmek alimi icin toptan fiyat teklifi alabilir miyim? Iletisim: 0555 987 65 43" },
    @{ Name = "Zeynep Arslan"; Email = "zeynep.a@gmail.com"; Subject = "Tesekkur"; Content = "Gecen hafta cocugumun dogum gunu icin siparis ettigim unicorn temali pasta muhteemdi! Cocuklar bayildi. Cok tesekkur ederim, kesinlikle tekrar siparis verecegiz." },
    @{ Name = "Burak Can"; Email = "burak.can@yahoo.com"; Subject = "Franchise Basvurusu"; Content = "Baker markasinin franchise sistemini ogrenmek istiyorum. Ankara'da bir sube acmak istiyorum. Franchise sartlari ve basvuru sureci hakkinda bilgi alabilir miyim?" },
    @{ Name = "Selin Kaya"; Email = "selin.k@gmail.com"; Subject = "Staj Basvurusu"; Content = "Merhaba, gastronomi ve mutfak sanatlari bolumunde okuyorum. Baker'da staj yapma imkani var mi? CV'mi ekte gonderiyorum. Ilginiz icin tesekkurler." },
    @{ Name = "Emre Turk"; Email = "emre.turk@icloud.com"; Subject = "Sikayet - Yanlis Siparis"; Content = "Dun verdimiz siparise cilekli pasta yerine cikolatali pasta geldi. Siparis numarasi #4521. Lutfen konuyu en kisa surede cozerseniz sevinirim. Tel: 0544 321 00 11" }
)
foreach ($m in $messages) { Post-Data "Message" $m }

Write-Host "`n=== TAMAMLANDI ===" -ForegroundColor Green
Write-Host "Ek veriler basariyla eklendi!"
