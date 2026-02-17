[Net.ServicePointManager]::ServerCertificateValidationCallback = {$true}
Add-Type @"
using System.Net;
using System.Net.Security;
using System.Security.Cryptography.X509Certificates;
public class SSLBypass {
    public static void Enable() {
        ServicePointManager.ServerCertificateValidationCallback = delegate { return true; };
    }
}
"@
[SSLBypass]::Enable()

$wc = New-Object System.Net.WebClient
$wc.Encoding = [System.Text.Encoding]::UTF8

Write-Host "=== DOGRULAMA ===" -ForegroundColor Green

$cats = $wc.DownloadString("https://localhost:7283/api/Category") | ConvertFrom-Json
Write-Host "`nKategoriler ($($cats.Count) adet):" -ForegroundColor Cyan
foreach ($c in $cats) { Write-Host "  [$($c.categoryId)] $($c.categoryName)" }

$products = $wc.DownloadString("https://localhost:7283/api/Product") | ConvertFrom-Json
Write-Host "`nUrunler ($($products.Count) adet):" -ForegroundColor Cyan
foreach ($p in $products) { Write-Host "  [$($p.productId)] $($p.name) - $($p.price) TL (CatId: $($p.categoryId))" }

$chefs = $wc.DownloadString("https://localhost:7283/api/Chef") | ConvertFrom-Json
Write-Host "`nSefler ($($chefs.Count) adet):" -ForegroundColor Cyan
foreach ($c in $chefs) { Write-Host "  $($c.name) - $($c.title)" }

$msgs = $wc.DownloadString("https://localhost:7283/api/Message") | ConvertFrom-Json
Write-Host "`nMesajlar ($($msgs.Count) adet):" -ForegroundColor Cyan
foreach ($m in $msgs) { Write-Host "  [$($m.messageId)] $($m.name) - $($m.subject)" }
