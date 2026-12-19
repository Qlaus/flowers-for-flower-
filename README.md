# Bu Anın Çiçeği

Mobil için tek sayfalık bir site: sayfa her açıldığında o anın **tarih, saat, dakika ve saniyesi**
(`YYYYAAGGSSddss`) seed olarak kullanılır ve sıfırdan, animasyonlu bir çiçek çizilir.

- Aynı saniye → aynı çiçek. Farklı saniye → bambaşka bir çiçek (renk, taç yaprağı sayısı/şekli, katman, yaprak, gece/gündüz arka planı, isim).
- **Sanat tarzı da seed'den gelir**: Yağlı boya (%34), Suluboya (%24), Mürekkep (%20), Neon (%22).
  Bir tarzı denemek için: `index.html?an=20261205220137&stil=neon` (`klasik`, `suluboya`, `murekkep`, `neon`).
- **Yeni an**: o saniyenin çiçeğini çizer.
- **Kaydet**: çiçeği PNG olarak paylaşır/indirir.
- Bir anın çiçeğini paylaşmak için: `index.html?an=20261205220137`

Bağımlılık yok; `index.html` dosyasını açmak yeterli.

## GitHub Pages

`.github/workflows/pages.yml`, `main` dalına her gönderimde siteyi yayınlar. Bir kez:
**Settings → Pages → Build and deployment → Source: GitHub Actions** seçilmeli.

## İstatistikler ve admin paneli

Site her ziyareti, **Yeni an** ve **Kaydet** basımlarını anonim olarak kaydeder
(cihazda tutulan rastgele bir kimlik, çizilen çiçek, cihaz türü, nereden gelindiği;
IP ya da çerez yok). Panel: `admin.html` — örnek verilerle görmek için `admin.html?demo`.

Kurulum (bir kez, ücretsiz):

1. [supabase.com](https://supabase.com)'da yeni bir proje aç.
2. **SQL Editor**'de `supabase/schema.sql` dosyasının içeriğini yapıştır; en alttaki
   `SENIN-EPOSTAN@ornek.com` yerine kendi e-postanı yaz ve çalıştır.
3. **Authentication → Users → Add user**: aynı e-posta ve bir şifre ile kullanıcı oluştur
   ("Auto confirm" işaretli). Ardından **Authentication → Sign In / Providers**'da
   "Allow new users to sign up" seçeneğini kapat.
4. **Project Settings → API**'den *Project URL* ve *publishable* (ya da *anon public*)
   anahtarı `config.js` dosyasına yaz ve `main`'e gönder.
5. `https://qlaus.github.io/flowers-for-flower-/admin.html` adresinden giriş yap.
   Paneldeki **Bu cihazdaki ziyaretlerimi sayma** düğmesi kendi ziyaretlerini dışarıda bırakır.

Publishable/anon anahtar herkese açık olacak şekilde tasarlanmıştır: herkes yalnızca
kayıt *ekleyebilir*, kayıtları yalnızca `admins` tablosundaki e-postalar *okuyabilir*.
