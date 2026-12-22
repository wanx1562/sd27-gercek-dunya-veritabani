# SD27 — Gerçek Dünya Veritabanı (v1.0)

**Sporting Director 27 (SD27)** için ücretsiz, hayran yapımı veri paketi. Oyunun **Microsoft Store** (Tam ve Demo) ve **Steam / masaüstü** sürümlerine gerçek dünya içeriğini ekler: gerçek kulüp ve lig adları, logolar, oyuncu yüzleri, 2026-27 formaları, stadyum ve teknik heyet fotoğrafları, oyuncu kariyer geçmişleri, sponsor / forma üreticisi markaları ve gerçek spor basını.

> **İndir:** [Releases sayfasından en son sürüm](../../releases/latest)
> **Sürüm:** v1.0 · **ZIP:** 693,1 MiB (726,8 MB) · **Kurulum sonrası:** 735,6 MB, 40.330 dosya
> **SHA-256:** `af5ae5d2ed4e29243e777ba7fd3fbf2726e764fb37cafbaf96be396a55a61b5d`

## Neler ekler?

| İçerik | Adet |
|---|---|
| Kulüp logosu | 2.027 |
| Lig logosu | 131 |
| Turnuva / kupa görseli | 17 + 10 |
| Bayrak | 215 (220 kayıt) |
| Oyuncu yüzü | 33.228 fotoğraf (33.240 oyuncu kaydı) |
| 2026-27 forması | 1.860 kulüp |
| Stadyum fotoğrafı | 1.607 |
| Teknik heyet fotoğrafı | 1.910 |
| Kariyer verisi | 65 dosya (transfer geçmişi + sezon istatistikleri) |
| Marka / sponsor logosu | 1.065 |
| Basın hesabı / fotoğrafı | 114 hesap, 50 fotoğraf |
| Oyuncu görünüm kaydı | 63.327 (ten, saç, sakal, vücut) |

Paketle birlikte oyunda gerçek teknik direktör ve başkan adları, UEFA turnuva adları (UEFA Şampiyonlar Ligi vb.) ve gerçek basın kuruluşları da görünür.

## Kurulum

### En kolay yol (önerilen)

1. [Releases](../../releases/latest) sayfasından `SD27_Gercek_Dunya_Veritabani_v1.0.zip` dosyasını indirin.
2. ZIP'i bir klasöre tamamen çıkarın (sağ tık → **Tümünü ayıkla...**).
3. Klasördeki **`kur.bat`** dosyasına çift tıklayın ve sürümünüzü seçin:
   - `[1]` Microsoft Store — Tam sürüm
   - `[2]` Microsoft Store — Demo
   - `[3]` Steam / Masaüstü sürümü
   - `[4]` Hepsi
4. "Kurulum tamamlandı" mesajından sonra oyunu açın.

`kur.bat` yalnızca dosya kopyalar (Robocopy); oyun dosyalarına dokunmaz. Windows SmartScreen uyarısı çıkarsa **Ek bilgi → Yine de çalıştır** deyin. İsterseniz `kur.ps1` dosyasını Not Defteri ile inceleyebilirsiniz.

### Elle kurulum

ZIP içindeki `gercek_dunya` klasörünü şu konuma kopyalayın:

| Sürüm | Hedef klasör |
|---|---|
| Microsoft Store — Tam | `%APPDATA%\SportingDirector27\mods\packs\` |
| Microsoft Store — Demo | `%APPDATA%\SportingDirector27Demo\mods\packs\` |
| Steam / Masaüstü | `%APPDATA%\Godot\app_userdata\Sd-pro-27-cloud-son 1\mods\packs\` |

Sonuç şöyle olmalı:

```text
...\mods\packs\gercek_dunya\pack.json
...\mods\packs\gercek_dunya\manifest.json
...\mods\packs\gercek_dunya\clubs\...
...\mods\packs\gercek_dunya\players\...
```

`%APPDATA%` klasörünü açmak için: `Win+R` → `%APPDATA%` → Enter.

> **Microsoft Store notu:** Mağaza uygulamaları AppData yazmalarını sanal bir klasörde tutabildiği için `kur.bat`, kurulu mağaza paketini algılayıp ikinci konuma da kopyalar. Elle kurulumda paket görünmezse `kur.bat` dosyasını çalıştırmanız yeterlidir.

## Kullanım

1. Oyunu açın → **Yeni Kariyer**.
2. **Veritabanını seç** ekranında **GERÇEK DÜNYA VERİTABANI** seçeneğine tıklayın.
3. Lig ve kulüp seçimine devam edin.

- Paket yalnızca **yeni kariyerlerde** görünür; mevcut kayıtlarınız değişmez.
- Seçim kariyere kaydedilir; o kariyer her açıldığında paket otomatik etkinleşir.
- Oyun açıkken kurulum yaptıysanız Ana Menü'ye dönüp yeniden **Yeni Kariyer** demeniz yeterlidir (oyunu kapatmanız gerekmez).
- Microsoft Store 1.1.4+ (Tam ve Demo) ile uyumludur.

## Kaldırma

Klasördeki **`kaldir.bat`** dosyasını çalıştırın ya da `...\mods\packs\gercek_dunya` klasörünü elle silin.

## Sorun giderme

- **Paket listede görünmüyor:** Doğru sürümü seçtiğinizden emin olun (Tam / Demo / Steam ayrı klasörler kullanır). Oyunu tamamen kapatıp açın; mağaza sürümünde `kur.bat` dosyasını tekrar çalıştırın.
- **"Paket dosyaları bulunamadı" hatası:** ZIP'i çıkarmadan içinden `kur.bat` çalıştırılmış olabilir. Önce sağ tık → **Tümünü ayıkla** ile bir klasöre çıkarın.
- **Kurulum yavaş:** 40 bin küçük dosya kopyalanır; hızlı bir SSD'de yaklaşık 20 saniye, yavaş disklerde birkaç dakika sürebilir.
- **Eski kayıtlar:** Paketle açılmış bir kayıt, paket kaldırılırsa standart (lisanssız) görünümle açılır.

## Teknik ayrıntılar

- Paket kimliği: `gercek_dunya` · tür: `licensed` · sürüm: `1.0` · yazar: `SD27`
- Oyun paketi `user://mods/packs/<id>/` altında arar; `pack.json` + `manifest.json` yeterlidir.
- ZIP içeriği: `gercek_dunya/` (40.330 dosya) + `kur.bat`, `kaldir.bat`, `kur.ps1`, `KURULUM.txt`, `INSTALL.txt`.
- Kaynak: SD27 projesindeki `licensed/` klasörü. Geliştirici raporları, yedekler ve oyunun okumadığı `data/` klasörü pakete dahil edilmemiştir.

## Yasal not

Bu paket **resmî bir lisanslı ürün değildir** ve SD27 için hazırlanmış ücretsiz bir hayran veri paketidir. Kulüp armaları, lig ve turnuva logoları, forma ve sponsor markaları, oyuncu / teknik heyet fotoğrafları, stadyum görselleri ve basın adları ilgili hak sahiplerine aittir. Ticari amaçla kullanılamaz. Hak sahiplerinin talebi üzerine yayından kaldırılır.

---

## English (short)

**SD27 — Real World Database (v1.0)** is a free fan-made mod pack that adds real club/league logos, player faces, 2026-27 kits, stadium and staff photos, career histories, brands and real press names to *Sporting Director 27*.

1. Download the ZIP from [Releases](../../releases/latest) and extract it completely.
2. Run `kur.bat` and choose your edition (1 = Microsoft Store full, 2 = Store demo, 3 = Steam/desktop, 4 = all).
3. In game: **Yeni Kariyer** → choose **GERÇEK DÜNYA VERİTABANI** on the database screen.

Manual install: copy the `gercek_dunya` folder to `%APPDATA%\SportingDirector27\mods\packs\` (Store full), `%APPDATA%\SportingDirector27Demo\mods\packs\` (Store demo) or `%APPDATA%\Godot\app_userdata\Sd-pro-27-cloud-son 1\mods\packs\` (Steam/desktop). Uninstall with `kaldir.bat`.

*Not an officially licensed product. Club crests, league logos, brands, photos and press names belong to their respective owners. Free, non-commercial fan content; removed upon rights holders' request.*
