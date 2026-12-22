# ============================================================
#  SD27 - Gerçek Dünya Veritabanı (v1.0)
#  Kurulum / kaldırma yardımcısı  (Windows PowerShell 5.1+)
#
#  kur.bat      -> kurulum menüsü
#  kaldir.bat   -> kaldırma menüsü (bu dosyayı -Kaldir ile açar)
#
#  Bu betik yalnızca dosya kopyalar / siler; oyun dosyalarına dokunmaz.
# ============================================================
param([switch]$Kaldir)

$ErrorActionPreference = 'Stop'
$PackId    = 'gercek_dunya'
$PackName  = 'Gerçek Dünya Veritabanı'
$PackVer   = '1.0'
$Src       = Join-Path $PSScriptRoot $PackId
$AppData   = $env:APPDATA
$LocalData = $env:LOCALAPPDATA

$Targets = @(
  [pscustomobject]@{ Num = '1'; Key = 'store'; Ad = 'Microsoft Store - Tam sürüm (Sporting Director 27)'; Appx = 'Kbra.SportingDirector27';     Sub = @('SportingDirector27') }
  [pscustomobject]@{ Num = '2'; Key = 'demo';  Ad = 'Microsoft Store - Demo (Sporting Director 27 Demo)';    Appx = 'Kbra.SportingDirector27Demo'; Sub = @('SportingDirector27Demo') }
  [pscustomobject]@{ Num = '3'; Key = 'steam'; Ad = 'Steam / Masaüstü sürümü';                               Appx = $null;                         Sub = @('Godot', 'app_userdata', 'Sd-pro-27-cloud-son 1') }
)

function Show-Header {
  Clear-Host
  Write-Host '============================================================' -ForegroundColor DarkYellow
  $mod = 'Kurulum'
  if ($Kaldir) { $mod = 'Kaldırma' }
  Write-Host ("  SD27  |  {0}  (v{1})  -  {2}" -f $PackName, $PackVer, $mod) -ForegroundColor Yellow
  Write-Host '============================================================' -ForegroundColor DarkYellow
  Write-Host ''
}

function Get-PackDestinations {
  param([pscustomobject]$T)
  $out = New-Object System.Collections.Generic.List[string]
  $userDir = $T.Sub -join '\'
  $real = Join-Path $AppData ($userDir + '\mods\packs\' + $PackId)
  $out.Add($real)
  if ($T.Appx) {
    # Mağaza (MSIX) sürümü AppData yazmalarını sanal klasörde tutabiliyor:
    # kurulu paket varsa oraya da kopyala (gerçek AppData her durumda okunur).
    $pkgs = @(Get-AppxPackage -Name $T.Appx -ErrorAction SilentlyContinue)
    foreach ($p in $pkgs) {
      if ($p.PackageFamilyName) {
        $virt = Join-Path $LocalData ('Packages\' + $p.PackageFamilyName + '\LocalCache\Roaming\' + $userDir + '\mods\packs\' + $PackId)
        if (-not $out.Contains($virt)) { $out.Add($virt) }
      }
    }
  }
  return $out
}

function Copy-Pack {
  param([string]$From, [string]$To)
  $parent = Split-Path -Parent $To
  if (-not (Test-Path -LiteralPath $parent)) {
    New-Item -ItemType Directory -Path $parent -Force | Out-Null
  }
  Write-Host ('  Kopyalanıyor: ' + $To) -ForegroundColor Gray
  Write-Host '  (paket büyük: 40 bin dosya, birkaç dakika sürebilir)' -ForegroundColor DarkGray
  & robocopy $From $To /E /NFL /NDL /NJH /NJS /NP /R:1 /W:1 /MT:8 | Out-Null
  $code = $LASTEXITCODE
  $global:LASTEXITCODE = 0
  if ($code -ge 8) { throw ("Kopyalama başarısız (robocopy kodu: {0})" -f $code) }
}

function Remove-Pack {
  param([string]$Dir)
  if (Test-Path -LiteralPath $Dir) {
    Write-Host ('  Siliniyor: ' + $Dir) -ForegroundColor Gray
    Remove-Item -LiteralPath $Dir -Recurse -Force
    return $true
  }
  return $false
}

Show-Header

# ------------------------------------------------------------
#  KALDIRMA
# ------------------------------------------------------------
if ($Kaldir) {
  Write-Host '  Bu işlem kurulu "gercek_dunya" paket klasörünü aşağıdaki konumlardan siler.'
  Write-Host '  Oyunun kendisi ve mevcut kayıtlarınız silinmez.'
  Write-Host ''
  $found = @()
  foreach ($t in $Targets) {
    foreach ($d in (Get-PackDestinations $t)) {
      if (Test-Path -LiteralPath $d) {
        $found += [pscustomobject]@{ Target = $t.Ad; Dir = $d }
      }
    }
  }
  if ($found.Count -eq 0) {
    Write-Host '  Kurulu paket bulunamadı.' -ForegroundColor Yellow
  } else {
    foreach ($f in $found) {
      Write-Host ('  - ' + $f.Target)
      Write-Host ('    ' + $f.Dir)
    }
    Write-Host ''
    $c = Read-Host '  Bu klasörler silinsin mi? (E/H)'
    if ($c -match '^[Ee]') {
      foreach ($f in $found) { [void](Remove-Pack $f.Dir) }
      Write-Host ''
      Write-Host '  Paket kaldırıldı.' -ForegroundColor Green
    } else {
      Write-Host '  İptal edildi.'
    }
  }
  Write-Host ''
  [void](Read-Host 'Kapatmak için Enter tuşuna basın')
  exit 0
}

# ------------------------------------------------------------
#  KURULUM
# ------------------------------------------------------------
Write-Host '  Bu paket oyuna gerçek kulüp ve lig adlarını, logoları, formaları, oyuncu'
Write-Host '  yüzlerini, kariyer geçmişlerini, sponsor markalarını ve gerçek spor basını'
Write-Host '  adlarını ekler. Oyun dosyalarını değiştirmez.'
Write-Host ''

$pj = Join-Path $Src 'pack.json'
$mf = Join-Path $Src 'manifest.json'
if (-not ((Test-Path -LiteralPath $pj) -and (Test-Path -LiteralPath $mf))) {
  Write-Host '  HATA: Paket dosyaları bulunamadı.' -ForegroundColor Red
  Write-Host '  ZIP dosyasını önce bir klasöre tamamen çıkarın (sağ tık > Tümünü ayıkla),'
  Write-Host '  sonra o klasördeki kur.bat dosyasına çift tıklayın.'
  Write-Host ''
  [void](Read-Host 'Kapatmak için Enter tuşuna basın')
  exit 1
}

Write-Host '  Hangi sürüm için kurulsun?'
Write-Host ''
foreach ($t in $Targets) { Write-Host ('    [' + $t.Num + '] ' + $t.Ad) }
Write-Host '    [4] Hepsi'
Write-Host '    [0] Çıkış'
Write-Host ''

$chosen = @()
while ($true) {
  $sel = (Read-Host '  Seçiminiz (0-4)').Trim()
  if ($sel -eq '0') { break }
  if ($sel -eq '4') { $chosen = $Targets; break }
  $hit = @($Targets | Where-Object { $_.Num -eq $sel })
  if ($hit.Count -gt 0) { $chosen = $hit; break }
  Write-Host '  Geçersiz seçim. 0-4 arasında bir sayı girin.' -ForegroundColor Yellow
}

if ($chosen.Count -eq 0) {
  Write-Host '  İptal edildi.'
} else {
  Write-Host ''
  $okDirs = @()
  $hata = $false
  foreach ($t in $chosen) {
    Write-Host ('  >> ' + $t.Ad) -ForegroundColor Cyan
    foreach ($d in (Get-PackDestinations $t)) {
      try {
        Copy-Pack -From $Src -To $d
        $okDirs += $d
      } catch {
        $hata = $true
        Write-Host ('  HATA: ' + $_.Exception.Message) -ForegroundColor Red
      }
    }
  }
  Write-Host ''
  if ($okDirs.Count -gt 0) {
    Write-Host '  Kurulum tamamlandı.' -ForegroundColor Green
    Write-Host ''
    Write-Host '  Oyunu açın ve şu adımları izleyin:'
    Write-Host '    1) Yeni Kariyer'
    Write-Host '    2) "Veritabanını seç" ekranında "GERÇEK DÜNYA VERİTABANI" seçeneğini seçin'
    Write-Host '    3) Ligleri ve kulübünüzü seçip kariyere başlayın'
    Write-Host ''
    Write-Host '  Not: Paket yalnızca yeni kariyerlerde geçerlidir; mevcut kayıtlarınız değişmez.'
    Write-Host '  Oyun açıkken kurduysanız Ana Menüye dönüp Yeni Kariyer demeniz yeterlidir.'
  }
  if ($hata) {
    Write-Host '  Bazı kopyalamalar başarısız oldu (yukarıdaki hata mesajlarına bakın).' -ForegroundColor Yellow
  }
}

Write-Host ''
[void](Read-Host 'Kapatmak için Enter tuşuna basın')
