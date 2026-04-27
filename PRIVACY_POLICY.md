# Kebijakan Privasi BuahCeria

_Effective: 1 January 2026_

> **Bahasa Indonesia di atas, English follows below.**

---

## 🇮🇩 Bahasa Indonesia

### Komitmen Kami
BuahCeria dibuat khusus untuk anak usia 2–7 tahun. Kami berkomitmen
mematuhi:

- **COPPA** (Children's Online Privacy Protection Act, US)
- **GDPR-Kids** (EU)
- **UU PDP** Republik Indonesia No. 27/2022, khusus pasal mengenai
  data anak

### Data yang Kami Kumpulkan
**Tidak ada data pribadi anak yang kami kumpulkan ke server.**
Semua data berikut tetap **disimpan secara lokal di perangkat**:

- Nama panggilan profil & avatar buah yang dipilih
- Umur (untuk menyesuaikan tingkat kesulitan)
- Progress permainan, bintang, lencana, streak

Aplikasi **tidak menggunakan login**, **tidak melakukan registrasi**,
**tidak meminta email**, dan **tidak meminta nomor telepon**.

### Iklan
- Aplikasi menampilkan iklan dari **Google AdMob** dengan flag:
  - `tagForChildDirectedTreatment` = `true`
  - `tagForUnderAgeOfConsent` = `true`
  - `MaxAdContentRating` = `G`
- Iklan **non-personalized** — tidak menggunakan riwayat browsing
  anak.
- Hanya **banner kecil** di home dan **interstitial** (di-preload
  setelah 5 game) yang ditampilkan SETELAH **parental gate**.
- Tidak ada iklan rewarded, native, atau app-open.

### Permintaan Izin
| Izin | Tujuan |
|------|--------|
| `INTERNET` | Memuat iklan AdMob & status pembelian |
| `ACCESS_NETWORK_STATE` | Cek koneksi sebelum load iklan |
| `VIBRATE` | Haptic ringan untuk feedback positif |
| `WAKE_LOCK` | Mencegah layar tidur saat anak bermain |

Tidak ada izin sensitif (lokasi, mikrofon, kamera, kontak).

### Pembelian (BuahCeria Plus)
- Diproses oleh Google Play Billing.
- Selalu **dilindungi parental gate matematika** sebelum form
  pembelian.
- Konfirmasi kedua sebelum invoke purchase flow Play Store.

### Hak Pengguna
Orang tua dapat:
- **Menghapus seluruh data anak** dari Settings → Privasi → "Hapus
  Data Anak".
- **Menonaktifkan iklan** dengan upgrade ke BuahCeria Plus.
- **Menghapus profil** kapan saja melalui menu profil.

### Kontak
support@buahceria.app

---

## 🇬🇧 English

### Our Commitment
BuahCeria is purpose-built for children aged 2–7. We are committed to
complying with:

- **COPPA** (US Children's Online Privacy Protection Act)
- **GDPR-Kids** (EU)
- **UU PDP** Indonesia No. 27/2022 (children data provisions)

### Data We Collect
**We collect no personally-identifying data on our servers.** All of
the following stay **on the device**, encrypted by the operating system:

- Profile nickname & chosen fruit avatar
- Age (to tune default difficulty)
- Game progress, stars, badges, streaks

There is **no sign-up**, **no login**, **no email**, **no phone**.

### Advertising
- The app shows **Google AdMob** ads with the following flags:
  - `tagForChildDirectedTreatment` = `true`
  - `tagForUnderAgeOfConsent` = `true`
  - `MaxAdContentRating` = `G`
- Ads are **non-personalized** — no behavioural tracking.
- Only a small **banner** on home and an **interstitial** (preloaded
  after 5 completed games) is ever shown, only AFTER a **parental gate**.
- No rewarded ads, no native ads, no app-open ads.

### Permissions
| Permission | Purpose |
|-----|--------|
| `INTERNET` | Load AdMob and purchase status |
| `ACCESS_NETWORK_STATE` | Check connectivity before loading ads |
| `VIBRATE` | Light haptic feedback |
| `WAKE_LOCK` | Keep screen awake during play |

No sensitive permissions (location, microphone, camera, contacts).

### Purchases (BuahCeria Plus)
- Processed by Google Play Billing.
- Always **gated by a math parental gate** before checkout.
- A second confirmation precedes the actual purchase flow.

### Your Rights
Parents can:
- **Delete all child data** from Settings → Privacy → "Delete Child Data".
- **Disable ads** by upgrading to BuahCeria Plus.
- **Remove a profile** at any time from the profile menu.

### Contact
support@buahceria.app
