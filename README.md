# BuahCeria — Game Edukasi Buah untuk Anak

> Belajar buah sambil bermain. 7 mode permainan, 30+ buah, aman untuk anak.

BuahCeria adalah aplikasi Flutter Android edukatif untuk anak usia 2–7 tahun.
Dibangun dengan **Flutter + Riverpod**, kompatibel dengan **Google Play
Designed for Families**, dan dirancang **kids-safe**: COPPA, GDPR-Kids,
dan UU PDP Indonesia.

---

## ✨ Fitur Utama

- **7 mode game**: Tebak Buah, Cocok Warna, Suara Buah, Puzzle Buah,
  Manfaat Buah, Tangkap Buah, Memory Card.
- **30+ buah** dengan ilustrasi & narasi Bahasa Indonesia.
- **Multi profil anak** (sampai 4 profil; 6 untuk Plus).
- **Parental gate** matematika di setiap akses Settings, Iklan,
  Pembelian.
- **Screen time** terbatas (15/30/45/60 menit / tanpa batas).
- **Offline-first** — tidak butuh internet untuk bermain.
- **Family-safe AdMob**: TFCD=true, TFUA=true, max content rating G.
  Banner kecil di home; **tanpa interstitial otomatis pada anak**.
- **In-app purchase** BuahCeria Plus (Bulanan / Tahunan / Lifetime
  Family) dengan double parental gate sebelum checkout.
- **Tanpa data collection dari anak**. Profil hanya disimpan lokal.

---

## 📁 Struktur Project

```
lib/
├── main.dart              # Bootstraping (services + ProviderScope)
├── app.dart               # MaterialApp + theme + locale + routing
├── core/
│   ├── constants/         # Konstanta app, ad, fruit, sound, game
│   ├── theme/             # Warna, tipografi, spasi, radius, shadow
│   ├── utils/             # Logger, haptics, random utils
│   ├── errors/            # Failure / Result types
│   ├── services/          # Storage, Sound, Profile, Progress,
│   │                        Settings, Ad, IAP, ScreenTime
│   └── widgets/           # BouncyButton, AppCard / GlassCard
├── data/models/           # ProfileModel, SettingsModel, GameResult,
│                            BadgeModel
├── l10n/                  # Indonesian + English strings
└── presentation/
    ├── providers/         # Riverpod providers
    ├── screens/           # Splash, Onboarding, Profile,
    │   │                    Home, Settings, Premium,
    │   │                    Parents, About, Achievements
    │   └── games/         # 7 game screens
    └── widgets/           # FruitWidget, MascotApo, StarRating,
                              ConfettiOverlay, BackgroundOrbs,
                              ParentalGateDialog, EndGameDialog,
                              GameScaffold, ScoreCounter
```

---

## 🚀 Setup

```bash
flutter pub get
flutter run
```

> Flutter ≥ 3.27.0 dan Dart ≥ 3.6.0 dibutuhkan
> (proyek menggunakan `Color.withValues(...)` dan `CardThemeData`).

### Build Release

```bash
flutter build appbundle --release
flutter build apk --release --split-per-abi
```

### AdMob

App ini default menggunakan **AdMob test IDs**:

- App ID: `ca-app-pub-3940256099942544~3347511713`
- Banner: `ca-app-pub-3940256099942544/6300978111`
- Interstitial: `ca-app-pub-3940256099942544/1033173712`

**Sebelum publish**, ganti:

1. `android/app/src/main/AndroidManifest.xml` →
   `<meta-data android:name="com.google.android.gms.ads.APPLICATION_ID" .../>`
2. `lib/core/constants/ad_constants.dart` → unit IDs.

Konfigurasi otomatis untuk anak:
- `tagForChildDirectedTreatment(true)`
- `tagForUnderAgeOfConsent(true)`
- `setMaxAdContentRating('G')`
- Hanya non-personalized ads.

### In-App Purchase

Tambahkan SKU ke Google Play Console:

| SKU | Tipe | Nama |
|-----|------|------|
| `buahceria_plus_monthly` | Auto-renew bulanan | BuahCeria Plus — Bulanan |
| `buahceria_plus_yearly` | Auto-renew tahunan | BuahCeria Plus — Tahunan (Most Popular) |
| `buahceria_plus_family_lifetime` | Non-consumable | BuahCeria Plus — Family Lifetime |

`IapService` (lib/core/services/iap_service.dart) sudah meng-handle
pembelian, restore, dan persist status premium di SharedPreferences.

---

## 📦 Aset

Folder `assets/` sudah terdaftar di `pubspec.yaml`. Saat memproduksi
build final, isi sub-folder dengan:

- `assets/images/fruits/<id>.png` (mis. `apple.png`, `banana.png` …)
- `assets/sounds/narrations/fruit_names/<id>.mp3` Bahasa Indonesia
- `assets/sounds/sfx/*.mp3` (pop, ting, boing, correct, wrong_soft, …)
- `assets/sounds/bgm/home_loop.mp3`, `game_loop.mp3`, `celebration.mp3`
- `assets/animations/*.json` (Lottie)

`SoundService` gracefully degrades — jika sebuah file tidak ada, app
tetap jalan dengan **TTS fallback** Bahasa Indonesia.
`FruitWidget` jatuh ke emoji bila ilustrasi tidak tersedia, sehingga
preview tetap berjalan tanpa aset bundled.

---

## 🛡️ Kepatuhan & Privasi

- **No tracking analytics** dari anak.
- **No login / register**. Profil disimpan lokal saja.
- **Parental gate matematika** untuk: Settings, Iklan, Pembelian,
  hapus data, link keluar.
- **Privacy Policy**: lihat [`PRIVACY_POLICY.md`](PRIVACY_POLICY.md).
- **Terms of Service**: lihat [`TERMS_OF_SERVICE.md`](TERMS_OF_SERVICE.md).
- **Kids safety checklist**: [`KIDS_SAFETY_CHECKLIST.md`](KIDS_SAFETY_CHECKLIST.md).

---

## 🌐 Internasionalisasi

- Default: Bahasa Indonesia (`id`)
- Sekunder: English (`en`)
- File teks: `lib/l10n/strings_id.dart`, `lib/l10n/strings_en.dart`
- Untuk menambah locale baru, salin `strings_id.dart`, terjemahkan
  semua key, daftarkan delegate-nya di `app.dart`.

---

## 📝 Lisensi

Source code BuahCeria disediakan untuk keluarga & anak Indonesia.
Lihat `LICENSE` jika tersedia.
