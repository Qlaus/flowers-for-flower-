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
