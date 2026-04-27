Build a production-ready Flutter Android app called **"BuahCeria - Game Edukasi Buah untuk Anak"**
for Google Play Store monetization. Generate COMPLETE, WORKING code for every file
(no TODOs, no placeholders except AdMob test IDs). The UI must feel playful, cheerful,
child-friendly, and educational — NOT generic Material defaults.

═══════════════════════════════════════════════════════════════
🎯 PROJECT OVERVIEW
═══════════════════════════════════════════════════════════════

- App Name: BuahCeria - Game Edukasi Buah
- Package ID: com.buahceria.app
- Min SDK: 23 | Target SDK: 34 | Portrait + Landscape
- Language: Indonesian (primary) with English (id, en)
- Target Audience: Anak-anak usia 2-7 tahun, orang tua, guru TK/PAUD
- Target Market: Indonesia (primary), Southeast Asia (secondary)
- Production-ready, Play Store compliant, COPPA + GDPR-Kids aware
- Design inspired by Khan Academy Kids + Lingokids + Duolingo ABC

═══════════════════════════════════════════════════════════════
🍎 CORE FUNCTIONALITY — 7 GAME MODES
═══════════════════════════════════════════════════════════════

Primary Features:

1. **Tebak Nama Buah** (Guess the Fruit Name)
   - Anak melihat gambar buah besar di tengah layar
   - 3 pilihan tombol nama buah (1 benar, 2 salah)
   - Suara narasi: "Ini buah apa?"
   - Jika benar: animasi konfeti + suara "Hebat! Ini apel."
   - Jika salah: animasi shake lembut + suara "Coba lagi ya!"
   - 30+ buah: apel, pisang, jeruk, mangga, semangka, nanas, anggur,
     strawberry, durian, rambutan, pepaya, melon, kelapa, alpukat,
     jambu, salak, manggis, nangka, sirsak, kiwi, ceri, blueberry,
     lemon, jeruk nipis, pir, peach, plum, delima, naga, markisa
   - 3 tingkat kesulitan: Mudah (3 pilihan) / Sedang (4) / Sulit (6)
   - Progress bar per level
   - Bintang reward (1-3 bintang per level)

2. **Cocokkan Buah dengan Warna** (Match Fruit with Color)
   - Drag & drop interaktif
   - Buah-buah di kiri layar, kotak warna di kanan
   - Anak menyeret buah ke warna yang sesuai
   - Pisang → kuning, Anggur → ungu, Jeruk → oranye, Apel → merah,
     Semangka → hijau, Strawberry → merah, Blueberry → biru, dll
   - Snap animation saat berhasil match
   - Suara "Ting!" saat benar, "Oops!" saat salah
   - Warna magnetik (auto-snap saat dekat)
   - Trail efek pelangi saat di-drag

3. **Suara Buah Interaktif** (Interactive Fruit Sounds)
   - Mode eksplorasi bebas (free play)
   - Grid 3x3 buah-buah lucu beranimasi
   - Tap buah → animasi bounce + suara narasi:
     "Ini mangga. Rasanya manis dan segar."
   - Buah ber-idle animation (goyang, kedip, senyum)
   - Tap berulang = animasi berbeda + suara variasi
   - Mode "Ceritakan Semua" → narasi otomatis berurutan
   - Background suara alam (kicau burung, angin sepoi)

4. **Puzzle Potongan Buah** (Fruit Puzzle)
   - Buah dipotong 2-6 bagian (semakin sulit, semakin banyak)
   - Drag potongan ke posisi yang benar (outline silhouette)
   - Buah: semangka, stroberi, nanas, apel, jeruk, kiwi (cross-section)
   - Snap-to-grid saat dekat posisi
   - Saat selesai: animasi buah utuh berputar 360° + sparkle
   - Suara "Wow! Kamu berhasil!"
   - Timer opsional (bisa dimatikan untuk anak kecil)
   - Tingkat: 2 pcs / 4 pcs / 6 pcs

5. **Buah dan Manfaatnya** (Fruit Benefits Matching)
   - Edukasi nutrisi dasar untuk anak
   - Pasangkan buah dengan icon manfaatnya:
     • Jeruk → 🛡️ vitamin C / daya tahan tubuh
     • Wortel → 👁️ mata sehat (oke kita masukkan walau bukan buah)
     • Pisang → ⚡ energi & tenaga
     • Alpukat → 🧠 otak cerdas
     • Apel → 🦷 gigi kuat
     • Semangka → 💧 banyak air / segar
     • Mangga → ☀️ vitamin A
     • Pepaya → 💩 lancar pencernaan (icon happy tummy)
   - Drag & drop atau tap-to-pair
   - Setelah match: penjelasan singkat dengan suara
   - Visual: icon manfaat dengan animasi

6. **Tangkap Buah Jatuh** (Catch the Falling Fruit)
   - Game arcade ringan
   - Buah-buah berjatuhan dari atas layar
   - Karakter keranjang/anak di bawah (geser kiri-kanan)
   - Suara perintah: "Tangkap apel!" atau "Tangkap pisang!"
   - Tangkap buah yang benar = +1 poin + suara "Yay!"
   - Tangkap buah salah = -1 nyawa (3 nyawa) + suara "Aduh!"
   - Kontrol: tap kiri/kanan layar ATAU tilt phone (accelerometer)
   - Kecepatan naik bertahap (level 1-10)
   - Power-up: magnet (auto-tarik buah benar) 5 detik
   - Bonus: buah emas = 5 poin
   - Highscore tersimpan, leaderboard lokal per profil anak

7. **Memory Card Buah** (Fruit Memory Game)
   - Klasik mencocokkan kartu
   - Grid 4x3 (mudah) / 4x4 (sedang) / 6x4 (sulit)
   - Kartu tertutup dengan punggung lucu (gambar daun)
   - Tap 2 kartu → flip 3D → cek match
   - Match = kartu menghilang dengan animasi sparkle + suara "Cocok!"
   - Tidak match = flip kembali setelah 1 detik
   - Hitung jumlah percobaan (lebih sedikit = lebih banyak bintang)
   - Timer opsional
   - Reward 1-3 bintang berdasarkan performa

Game Engine Requirements:

- Custom-painted illustrations (SVG-based atau vector assets)
- Animasi smooth 60fps
- Drag & drop physics yang responsif
- Audio narasi profesional Bahasa Indonesia (suara anak/wanita ramah)
- Haptic feedback ringan untuk feedback positif
- Auto-pause saat aplikasi di-background
- Mode offline 100% (no internet required for gameplay)

═══════════════════════════════════════════════════════════════
👶 KIDS-SAFE FEATURES (WAJIB)
═══════════════════════════════════════════════════════════════

1. **Parental Gate**
   - Sebelum akses Settings/Iklan/Pembelian: gerbang matematika sederhana
   - "Berapa 3 + 5?" → Hanya orang tua yang bisa jawab
   - Atau gesture: "Tahan 3 detik dengan 2 jari"

2. **No External Links Without Gate**
   - Semua link keluar (Play Store, social media) butuh parental gate

3. **Safe Ads Only**
   - Hanya iklan family-friendly (max content rating G)
   - Tag for Child-Directed Treatment (TFCD) = true
   - Tag for Under Age of Consent (TFUA) = true
   - Hanya iklan AdMob non-personalized untuk anak
   - Max 1 iklan banner di home (kecil, di bawah)
   - Interstitial HANYA setelah 5+ game selesai, dengan parental gate
   - TIDAK ADA iklan rewarded yang langsung diakses anak
   - TIDAK ADA in-app purchase tanpa parental gate

4. **No Data Collection from Kids**
   - Tidak ada analytics yang track perilaku anak
   - Tidak ada login/register
   - Profil disimpan lokal saja (bisa multi-profil keluarga)
   - COPPA + GDPR-Kids compliant
   - "Designed for Families" Play Store program ready

5. **Screen Time Reminder**
   - Setting: 15 / 30 / 45 / 60 menit
   - Setelah waktu habis: animasi karakter melambai
   - "Wah, sudah waktunya istirahat. Yuk main bareng Mama Papa!"
   - Tidak bisa di-skip oleh anak (butuh parental gate)

6. **Multi Profile**
   - Hingga 4 profil anak (foto avatar buah lucu)
   - Progress dan bintang tersimpan per profil
   - Switch profil dari home

═══════════════════════════════════════════════════════════════
🏗️ ARCHITECTURE — Clean Architecture + Riverpod 2.x
═══════════════════════════════════════════════════════════════

lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/       (app_constants, ad_constants, ui_constants,
│                          fruit_constants, sound_constants,
│                          game_constants)
│   ├── theme/           (app_theme, app_colors, app_typography,
│                          app_spacing, app_shadows, app_radius)
│   ├── utils/           (random_utils, audio_helper, haptics,
│                          parental_gate, screen_time_tracker,
│                          drag_drop_helper, logger)
│   ├── errors/          (failures, exceptions)
│   ├── services/        (ad_service, consent_service, sound_service,
│                          tts_service, storage_service, profile_service,
│                          progress_service, iap_service)
│   └── widgets/         (app_button, bouncy_button, app_card, glass_card,
│                          star_rating, confetti_overlay, fruit_widget,
│                          loading_overlay, parental_gate_dialog)
├── data/
│   ├── datasources/     (local_db sqflite, prefs_source,
│                          fruit_data_source, profile_source)
│   ├── models/          (freezed: fruit_model, profile_model,
│                          progress_model, game_result, settings_model,
│                          puzzle_piece_model, memory_card_model)
│   └── repositories/    (impl of domain repos)
├── domain/
│   ├── entities/
│   ├── repositories/    (abstract contracts)
│   └── usecases/        (start_game, save_progress, get_fruits,
│                          unlock_level, switch_profile, calculate_stars)
└── presentation/
    ├── providers/       (Riverpod providers @riverpod)
    ├── screens/         (splash, onboarding, profile_select,
│                          profile_create, home, games_hub,
│                          guess_fruit_game, color_match_game,
│                          fruit_sounds_game, puzzle_game,
│                          benefits_game, catch_fruit_game,
│                          memory_game, achievements, settings,
│                          parents_corner, premium, about)
    └── widgets/         (game_card, fruit_card, puzzle_piece,
│                          memory_card, falling_fruit, draggable_fruit,
│                          color_target, score_counter, lives_indicator)

═══════════════════════════════════════════════════════════════
🎨 DESIGN SYSTEM — PLAYFUL KIDS-FRIENDLY (MANDATORY!)
═══════════════════════════════════════════════════════════════

Design Style: **Khan Academy Kids meets Lingokids** — colorful, soft,
chunky shapes, friendly mascots, cheerful gradients. Premium kids-app
feel with maximum delight. AVOID generic Material/sharp/professional look.

## Color Palette (app_colors.dart) — Fruit-Inspired Cheerful

Primary (Cheerful Brand):
- primary:        #FF6B9D  (Strawberry Pink)
- primaryLight:   #FFB3CC
- primaryDark:    #E84B7E
- secondary:      #FFC93C  (Banana Yellow)
- accent:         #6BCB77  (Apple Green)
- gradientStart:  #FF6B9D
- gradientMid:    #FFC93C
- gradientEnd:    #6BCB77

Fruit Colors (each fruit has signature color):
- apple:        #E63946  (red)
- banana:       #FFC93C  (yellow)
- orange:       #FF9F1C  (orange)
- grape:        #8338EC  (purple)
- watermelon:   #06D6A0  (green-pink)
- strawberry:   #FF4D6D  (bright red)
- mango:        #FFB627  (golden)
- pineapple:    #F4D35E  (yellow-green)
- blueberry:    #4361EE  (blue)
- kiwi:         #80B918  (lime)
- avocado:      #6A994E  (dark green)
- papaya:       #FF6B35  (coral)
- dragon:       #FF1493  (hot pink)
- coconut:      #8B5A2B  (brown)

Game Mode Colors (each game has unique identity):
- guessFruit:    #FF6B9D  (Pink)
- colorMatch:    #FFC93C  (Yellow)
- fruitSounds:   #6BCB77  (Green)
- puzzle:        #4D96FF  (Blue)
- benefits:      #FF9F1C  (Orange)
- catchFruit:    #C780FA  (Purple)
- memory:        #06D6A0  (Mint)

Surfaces (Light Mode — DEFAULT for kids app):
- background:     #FFF9F5  (warm cream — like vanilla ice cream)
- surface:        #FFFFFF
- surfaceVariant: #FFF4E6  (very light peach)
- border:         #FFE4CC  (soft peach)
- divider:        #FFEFD9
- skyTop:         #BEE3F8  (soft blue sky)
- grassBottom:    #C6F6D5  (soft green grass)

Surfaces (Dark Mode — bedtime mode):
- background:     #1A1A2E  (soft navy)
- surface:        #252540
- surfaceVariant: #2D2D4D
- border:         #3D3D5C
- divider:        #2A2A45

Text (always high contrast for readability):
- textPrimary:    #2D1B4E (light) / #FFF9F5 (dark)
- textSecondary:  #6B5B7B (light) / #C8B8D8 (dark)
- textTertiary:   #9B8AAB (light) / #8A7C9C (dark)
- textInverse:    #FFFFFF
- textOnFruit:    #FFFFFF (with text shadow for readability)

Semantic (kid-friendly):
- success: #6BCB77  (apple green)
- correct: #06D6A0  (mint — match!)
- warning: #FFB627  (mango)
- error:   #FF6B9D  (soft pink — never harsh red for kids)
- info:    #4D96FF  (sky blue)

Special:
- gold:        #FFD700 (star reward)
- starShine:   #FFF59D (star glow)
- shimmer:     #FFFFFF60
- confetti:    [#FF6B9D, #FFC93C, #6BCB77, #4D96FF, #C780FA, #FF9F1C]

## Typography — Google Fonts: "Fredoka" + "Nunito"

Fredoka (rounded, super friendly, perfect for kids) — display & headings
Nunito (rounded, soft, readable) — body text

Sizes (slightly larger than adult apps for kid readability):
- displayLarge:   44sp / Fredoka w700 / -1.0 letterSpacing
- displayMedium:  36sp / Fredoka w700 / -0.5 letterSpacing
- headlineLg:     30sp / Fredoka w600
- headlineMd:     24sp / Fredoka w600
- titleLg:        20sp / Fredoka w600
- titleMd:        18sp / Nunito w800
- bodyLg:         18sp / Nunito w600 / 1.5 height (LARGER untuk anak)
- bodyMd:         16sp / Nunito w500 / 1.5 height
- bodySm:         14sp / Nunito w500
- labelLg:        16sp / Fredoka w600 / 0.3 letterSpacing
- labelMd:        14sp / Fredoka w600 / 0.4 letterSpacing
- caption:        12sp / Nunito w700 / 0.6 letterSpacing
- gameTitle:      28sp / Fredoka w700 (judul mode game)
- fruitName:      22sp / Fredoka w600 (label nama buah)
- bigReward:      48sp / Fredoka w700 (HEBAT! reveal)
- score:          32sp / Fredoka w700 tabular (skor angka)

## Spacing — 4px base grid (kids need touch-friendly = generous)

xs: 4, sm: 8, md: 12, lg: 16, xl: 20, xl2: 24, xl3: 32,
xl4: 40, xl5: 48, xl6: 64, xl7: 80, xl8: 120

Touch targets minimum 56dp (WCAG AA+) — anak butuh tombol BESAR

## Radius — extra chunky & soft (no sharp edges for kids)

xs: 12, sm: 16, md: 20, lg: 24, xl: 32, xl2: 40, xl3: 48, full: 999

## Shadows — soft & playful

xs:        BoxShadow(blur:12, offset:(0,3),  color: black 6%)
soft:      BoxShadow(blur:24, offset:(0,8),  color: black 10%)
medium:    BoxShadow(blur:36, offset:(0,14), color: black 14%)
strong:    BoxShadow(blur:52, offset:(0,22), color: black 20%)
glowPink:  BoxShadow(blur:44, offset:(0,14), color: primary 40%)
glowGold:  BoxShadow(blur:40, offset:(0,12), color: gold 50%)
fruit:     BoxShadow(blur:32, offset:(0,16), color: fruitColor 35%)
chunky:    BoxShadow(offset:(0,8), color: primaryDark 100%) — neo-brutalist soft

## Animation Curves & Durations (lebih lambat untuk anak — bisa dilihat)

- micro:    200ms Curves.easeOut (button press)
- fast:     300ms Curves.easeOutCubic
- normal:   400ms Curves.easeOutCubic
- slow:     600ms Curves.easeOutExpo
- spring:   500ms Curves.easeOutBack (most UI)
- bounce:   700ms Curves.elasticOut (rewards)
- pop:      500ms Curves.elasticOut (winner reveal)
- wiggle:   400ms Curves.easeInOut (fruit idle)
- celebrate: 1000ms (full celebration sequence)

═══════════════════════════════════════════════════════════════
🖼️ SCREEN-BY-SCREEN UI SPECIFICATION
═══════════════════════════════════════════════════════════════

## 1. SPLASH SCREEN

- Background: gradient sky (soft blue → soft pink → cream)
- Animated buah-buah jatuh perlahan dari atas (lazy fall)
- Logo "BuahCeria" tengah dengan ikon apel + senyum mascot
- Tagline "Belajar Buah Sambil Bermain" Fredoka w600
- Bouncing dots loading
- Mascot karakter "Apo si Apel" melambai di pojok bawah
- Auto navigate 2.5s

## 2. ONBOARDING (3 pages — singkat untuk anak)

- Full-screen ilustrasi besar dan ramah
- Karakter mascot Apo memandu setiap halaman
- Skip button top-right (parental gate before skip — atau allow skip)
- Progress dots bottom (jadi gambar buah kecil yang berubah warna)
- Tombol "Lanjut" chunky bottom (gradient pink-yellow)
- Pages:
  1. "Halo! Aku Apo!" — mascot menyapa, buah-buah background
  2. "Yuk Belajar Buah!" — preview 6 mode game tile
  3. "Siap Bermain?" — CTA "Mulai Petualangan!"

## 3. PROFILE SELECT SCREEN

**Header**: 
- "Siapa yang mau main?" headlineLg center
- Background gradient lembut

**Profile Cards** (grid 2x2):
- Setiap card 160x160, radius 32, shadow soft
- Avatar buah lucu (default 4: apel, pisang, jeruk, anggur)
- Nama anak besar di bawah avatar
- Bintang total terkumpul (mini)
- Tap → masuk ke home dengan animasi zoom

**Add Profile Card** (jika < 4 profil):
- Card dashed border, "+" icon besar
- "Tambah Profil" label
- Tap → parental gate → form create profile

**Settings icon** top-right (gear) → parental gate → settings

## 4. PROFILE CREATE SCREEN

- Avatar picker: 12 buah lucu sebagai pilihan avatar
- Nama input: TextField chunky, "Nama Adik/Kakak"
- Umur picker: tombol pill 2-7 tahun (mempengaruhi tingkat default)
- Tombol "Selesai!" gradient chunky

## 5. HOME SCREEN — THE ADVENTURE MAP

**Top Bar** (custom, playful):
- Avatar profil aktif (tap → switch profile)
- Nama anak: "Halo, [Nama]! 👋" Fredoka w600
- Bintang counter (gold badge dengan animasi pulse)
- Settings icon (gear) top-right (with parental gate)

**Hero Greeting Card** (radius 32, gradient pink-yellow, height 180):
- Mascot Apo melambai (animated)
- "Yuk pilih game!" titleLg white
- Streak counter "🔥 Main 3 hari berturut-turut!"
- Decorative: konfeti subtle, awan kecil

**Game Mode Grid** (2 columns, gap 16, scrollable):
Section title: "Pilih Game Seru!" gameTitle

Setiap game card (responsive ~160x180):
- Radius 32, gradient warna mode game
- Shadow colored sesuai warna mode
- Icon besar 80px (vector ilustrasi unik per game)
- Title titleMd white
- Subtitle bodySm white 90%
- "X bintang" mini badge bottom (progress)
- Tap: scale 0.94 + haptic light + bouncy animation + sound "boing"
- Slight rotation idle (-2deg → +2deg) untuk feel hidup

7 Game Cards:
1. **Tebak Buah** (pink) — magnifying glass + apple icon
2. **Cocok Warna** (yellow) — palette + fruit icon
3. **Suara Buah** (green) — speaker + fruit icon
4. **Puzzle Buah** (blue) — puzzle pieces icon
5. **Manfaat Buah** (orange) — heart + fruit icon
6. **Tangkap Buah** (purple) — basket + falling fruit icon
7. **Memory Card** (mint) — cards icon

**Achievements Mini Bar**:
- Horizontal scroll bintang/badge yang sudah di-unlock
- "Lihat Semua" → achievements screen

**Bottom Decoration**:
- Hijau "rumput" SVG di bawah dengan buah-buah kecil (decorative)

**Banner Ad** (kecil, di bawah, family-friendly only):
- Margin 16, radius 16
- Indikator "Iklan" caption kecil

## 6. GAME 1: TEBAK NAMA BUAH

**Top Bar**:
- Back button (besar, radius full, shadow)
- Progress bar "Soal 3/10" dengan ikon bintang berjalan
- Suara on/off toggle

**Background**: gradient pink soft + orbs dekoratif

**Question Card** (center top):
- "Ini buah apa?" headlineMd dengan icon speaker
- Tap speaker → narator mengulang pertanyaan

**Fruit Display** (center, BIG):
- Container radius 48, gradient white-cream, shadow strong
- Buah ilustrasi 200x200dp (vector, beautiful)
- Idle wiggle animation (bounce subtle)
- Glow effect di belakang sesuai warna buah

**Answer Buttons** (bottom area, 3 chunky buttons):
- Stacked vertikal atau grid 1x3
- Setiap button: height 80, radius full
- Background white, border 4px primary color
- Text labelLg Fredoka w600 (nama buah)
- Speaker mini icon kanan (tap → suara nama buah)
- Press: scale 0.95 + haptic
- Correct: green flash + "✓" + bintang muncul + suara "Hebat!"
- Wrong: red soft shake + "Coba lagi" gentle

**Reward Animation** (after correct):
- Confetti burst dari tombol benar
- Bintang besar animasi pop di tengah
- Suara "Hebat! Ini [nama buah]"
- Auto next setelah 2 detik

**End Screen** (after 10 questions):
- "Kerja Bagus!" displayLarge
- 1-3 bintang besar (animasi pop one by one)
- "Skor: 8/10"
- Tombol "Main Lagi" + "Pulang"

## 7. GAME 2: COCOKKAN BUAH DENGAN WARNA

**Background**: gradient yellow-cream soft

**Layout**:
- 4-5 buah di sisi kiri (dalam container chunky white)
- 4-5 kotak warna di sisi kanan (radius 32, height 100)
- Garis pemisah subtle

**Fruit Items** (draggable):
- Ilustrasi buah 80x80dp di card radius 24 white
- Shadow medium
- Drag: scale 1.1 + shadow strong + haptic
- Trail efek pelangi mengikuti drag (particle effect)

**Color Targets** (drop zones):
- Kotak warna full radius
- Label warna di bawah ("Kuning", "Merah", dll) Fredoka w600
- Saat buah di-drag dekat: glow + pulse
- Auto-snap saat dilepas dekat target

**Match Success**:
- Buah masuk ke kotak warna dengan animasi pop
- Suara "Ting! Pisang itu kuning!"
- Bintang kecil burst
- Buah hilang dari sisi kiri

**Match Wrong**:
- Buah kembali ke posisi awal dengan animasi smooth
- Shake lembut
- Suara "Ups, coba lagi!"

**Progress**: indicator atas "3/5 cocok"

**Complete**: konfeti + "Semua cocok! Hebat!"

## 8. GAME 3: SUARA BUAH INTERAKTIF

**Background**: gradient green-cream + ilustrasi kebun (decorative)

**Header**:
- "Sentuh buahnya!" headlineMd
- "Auto Cerita" toggle pill kanan

**Fruit Grid** (3x3 atau 3x4, scrollable):
- Setiap fruit card radius 32, white bg, shadow soft
- Fruit illustration besar 100x100
- Idle animation: bouncing, eye blink, smile (cute mascot vibe)
- Tap: scale 1.2 + rotate slight + suara narasi
  "Ini mangga. Rasanya manis dan segar."
- Tap berulang: variasi suara ("Mangga warnanya kuning!", dll)

**Bottom Player**:
- Saat ada audio playing: mini player dengan progress
- Skip / pause / replay buttons

**Auto Story Mode**:
- Toggle on → narator otomatis membahas semua buah berurutan
- Visual: buah aktif di-highlight dengan glow

## 9. GAME 4: PUZZLE POTONGAN BUAH

**Background**: gradient blue soft + awan dekoratif

**Top Bar**:
- Back, judul "Puzzle: [Nama Buah]", timer (opsional)
- Difficulty selector: 2 / 4 / 6 pieces

**Puzzle Area** (center):
- Outline silhouette buah utuh (dashed white)
- Sebagai "target" tempat puzzle disusun
- Background dalam outline: warna abu lembut

**Puzzle Pieces** (di bawah area target):
- Tersebar acak, draggable
- Setiap piece punya rotation slight random
- Drag: scale 1.1 + shadow + haptic
- Snap-to-position saat dekat slot benar (magnetic)

**On Snap**:
- Suara "klik" lembut + glow di piece
- Piece terkunci di posisi

**Complete**:
- Semua piece terpasang → buah utuh berputar 360°
- Sparkle efek + konfeti
- Suara "Wow! Kamu berhasil menyusun [buah]!"
- 1-3 bintang berdasarkan: waktu (jika timer on) + minimal moves
- Tombol "Lanjut" + "Ulangi"

## 10. GAME 5: BUAH DAN MANFAATNYA

**Background**: gradient orange-cream + heart icons subtle

**Header**: "Pasangkan buah dengan manfaatnya!"

**Layout**:
- Sisi kiri: 4 buah (jeruk, pisang, alpukat, semangka)
- Sisi kanan: 4 manfaat dengan icon besar
  - 🛡️ Daya Tahan Tubuh
  - ⚡ Tenaga & Energi
  - 🧠 Otak Cerdas
  - 💧 Tubuh Segar

**Cara Main**:
- Tap buah → highlight glow
- Tap manfaat yang menurut anak cocok
- Match → garis ungu menghubungkan + animasi sparkle
- Suara penjelasan: "Jeruk mengandung vitamin C. Bagus untuk daya tahan tubuh!"

**Wrong Match**:
- Garis merah pendar lalu hilang
- Suara "Coba pikirkan lagi ya!"

**Complete**: semua tersambung + reward

## 11. GAME 6: TANGKAP BUAH JATUH

**Background**: gradient sky (atas) → grass (bawah)
**Awan & matahari** dekorasi atas

**Top HUD**:
- Skor: "⭐ 24" Fredoka w700 score size
- Nyawa: ❤️❤️❤️ (heart icons)
- Pause button kanan

**Command Banner** (atas tengah):
- Pill chunky white "Tangkap PISANG! 🍌"
- Suara narator: "Tangkap pisang!"
- Update setiap 5-10 detik

**Game Area**:
- Buah jatuh dari atas (random posisi X)
- Berbagai kecepatan
- Buah-buah rotating slow saat jatuh
- Trail subtle behind fruit

**Player (Keranjang)**:
- Karakter anak/keranjang di bawah
- Geser: tap kiri/kanan layar atau drag horizontal
- Atau tilt phone (accelerometer mode)
- Pilihan kontrol di pause menu

**Catch Mechanic**:
- Buah masuk keranjang:
  - Buah benar: +1 skor + suara "Yay!" + sparkle
  - Buah salah: -1 nyawa + shake + suara "Aduh!"
  - Buah emas: +5 skor + glow gold

**Power-ups** (rare drops):
- Magnet: 5 detik auto-tarik buah benar
- Slow-mo: 3 detik buah jatuh lambat
- Shield: 1x proteksi buah salah

**Game Over**:
- Saat 3 nyawa habis
- Modal "Game Over" dengan skor besar
- Bintang reward 1-3
- Tombol "Coba Lagi" + "Pulang"
- Highscore baru? → animasi crown + konfeti

## 12. GAME 7: MEMORY CARD BUAH

**Background**: gradient mint-cream + pattern dekoratif

**Top Bar**:
- Back, title "Memory Card"
- Difficulty: 3x4 / 4x4 / 4x6 (button pills)
- Moves counter "Coba: 12"
- Timer (opsional)

**Card Grid** (responsive):
- Cards radius 24, shadow soft
- Card back: gradient hijau dengan ilustrasi daun + logo BuahCeria mini
- Tap card: flip 3D (Y-axis rotate 180deg) duration 500ms
- Card face: ilustrasi buah cerah

**Match Logic**:
- 2 card sama → animasi pop + sparkle + hilang
  - Suara "Cocok!" + bintang muncul
- 2 card beda → flip kembali setelah 1 detik
  - Suara "Bukan, coba lagi!"

**Helper Hint** (rare, after 10 wrong):
- Mascot Apo: "Coba kartu di pojok kanan atas!"
- Glow card hint 2 detik

**Complete**:
- Konfeti besar + "Selesai!"
- Stat: "Selesai dalam 18 langkah!"
- Bintang 1-3 (semakin sedikit langkah = lebih banyak bintang)
- Tombol "Main Lagi" + "Pulang"

## 13. ACHIEVEMENTS / TROPHY ROOM

**Header**: "Koleksi Bintangmu!" headlineLg

**Stats Hero Card** (gradient gold):
- Total bintang: animated counter
- Total game dimainkan
- Streak terlama
- Mascot Apo memegang piala

**Badge Grid** (2-3 columns):
- Setiap badge card radius 24
- Icon medal/trophy/buah tertentu
- Title badge: "Master Apel", "Kolektor Buah", dll
- Description: "Selesaikan 5 game tebak apel"
- Locked: greyscale + 🔒 icon
- Unlocked: full color + glow + sparkle subtle

Badges (15+):
- "Pemula" — main pertama kali
- "Tebak Master" — 100 tebakan benar
- "Pencocok Warna" — 50 match warna
- "Tukang Puzzle" — selesaikan 20 puzzle
- "Pahlawan Buah" — tangkap 100 buah
- "Memory Champion" — 4x4 dalam <16 langkah
- "Streak 3" — main 3 hari berturut
- "Streak 7" — main 7 hari berturut
- "Kolektor Bintang" — kumpulkan 50 bintang
- "Buah-Hunter" — coba semua 7 game
- dst...

## 14. SETTINGS — ALWAYS BEHIND PARENTAL GATE

**Parental Gate Modal** (sebelum masuk):
- "Hanya untuk Orang Tua"
- "Berapa 4 + 7?"
- Input numerik
- Salah → goyang + "Coba lagi"

**Settings Screen** (setelah lolos):

**Profile Section** (top):
- Profil anak aktif card
- Tombol kelola profil (edit, delete, tambah)

**Suara & Musik**:
- Musik latar toggle + volume slider
- Efek suara toggle + volume
- Narasi suara (Indonesia/English)
- Karakter narator (Wanita / Anak)

**Tampilan**:
- Tema: Terang / Gelap / Otomatis
- Font size: Normal / Besar (untuk anak yang baru baca)
- Animasi: Penuh / Kurangi (jika anak terlalu excited)

**Game Settings**:
- Tingkat kesulitan default
- Timer di game (on/off)
- Vibrasi feedback (on/off)

**Screen Time** (penting!):
- Waktu main per hari: 15/30/45/60 menit / Tanpa Batas
- Reminder waktu istirahat
- Statistik waktu main minggu ini

**Privacy & Iklan**:
- Status iklan (selalu non-personalized untuk anak)
- Manage Consent (UMP)
- Privacy Policy
- Terms of Service
- Hapus data anak (compliance request)

**Tentang**:
- Versi aplikasi
- Beri rating ⭐ (with parental gate)
- Bagikan aplikasi
- Hubungi pengembang
- Open source licenses

**Premium**:
- Upgrade ke BuahCeria Plus button gradient gold

## 15. PARENTS CORNER (Pojok Orang Tua)

Akses: tab khusus di settings, atau dari menu utama dengan parental gate

**Konten**:
- **Progress Anak**: grafik bintang, game favorit, waktu main
- **Tips Edukasi**: artikel singkat tentang belajar buah & nutrisi
- **Resep Sehat**: ide camilan buah untuk anak
- **Aktivitas Bareng**: ide aktivitas offline dengan tema buah
- **Kontak Sekolah**: bagikan progress ke guru (export PDF)

## 16. PREMIUM SCREEN

**Hero**:
- Mascot Apo memakai mahkota emas
- "BuahCeria Plus" displayLarge gradient gold
- "Belajar tanpa gangguan iklan!" bodyLg

**Features**:
- ✨ Tanpa iklan sama sekali
- 🎮 50+ buah eksklusif (durian, manggis, salak, langsat, dll)
- 🌟 Game baru: Kebun Buah simulator
- 🎵 5 narator suara berbeda (termasuk suara orang tua sendiri!)
- 📊 Laporan progress mingguan (untuk orang tua)
- 🎨 Tema premium (luar angkasa, dasar laut, hutan ajaib)
- 👨‍👩‍👧‍👦 Hingga 6 profil anak (vs 4 free)
- 🏆 Sertifikat pencapaian printable

**Pricing**:
- Bulanan — Rp 29.000/bln
- Tahunan — Rp 199.000/thn (HEMAT 43%, badge POPULAR)
- Keluarga (lifetime, 6 device) — Rp 499.000

**CTA**: "Mulai Coba Gratis 7 Hari" gradient gold chunky

## 17. ABOUT / SUPPORT

- Versi & build number
- Logo BuahCeria + "Dibuat dengan ❤️ untuk anak Indonesia"
- Tim pengembang
- Konsultan: ahli gizi anak, guru PAUD
- Lisensi aset (illustrations, sounds)
- Kontak: email, instagram (with parental gate)
- Rate us, share us

═══════════════════════════════════════════════════════════════
✨ MICRO-INTERACTIONS & ANIMATIONS (MUST HAVE)
═══════════════════════════════════════════════════════════════

- Setiap tombol: scale 0.92 + bouncy spring + haptic light
- Buah idle: gentle bounce/wiggle infinite (alive feel)
- Suara "boing" pada tap card (subtle, optional)
- Konfeti besar saat reward (50+ partikel multi-color)
- Bintang muncul: scale 0 → 1.3 → 1.0 dengan rotation
- Mascot Apo: blink eye, melambai, jump occasionally
- Page transition: hero shared element (icon game terbang ke posisi)
- Loading: mini Apo berlari atau jumping
- Empty state: ilustrasi buah sedih (cute) + tombol action
- Achievement unlock: full screen overlay + spotlight + sound
- Number counter: easeOutExpo dengan tabular nums
- Drag trail: rainbow particle subtle
- Drop snap: bounce-in landing
- Wrong feedback: head shake animation pada elemen (subtle, NOT scary)
- Correct feedback: green pulse + "✓" + bintang pop
- Streak fire: animated flame icon (lottie)
- Splash particles: buah-buah kecil floating ambient
- Background subtle parallax saat scroll

═══════════════════════════════════════════════════════════════
🧩 REUSABLE CUSTOM WIDGETS
═══════════════════════════════════════════════════════════════

- BouncyButton (kid-friendly with auto haptic + sound)
- AppCard, GlassCard, GradientCard, ChunkyCard
- FruitWidget (animated fruit illustration)
- MascotApo (animated mascot, multiple states)
- StarRating (1-3 stars dengan animasi pop one-by-one)
- ConfettiOverlay (custom physics particles)
- ScoreCounter (animated tabular)
- LivesIndicator (heart icons dengan animasi hilang)
- ProgressBar (chunky dengan icon bintang berjalan)
- DraggableFruit (with trail effect)
- DropTarget (with magnetic snap & glow)
- PuzzlePiece (jigsaw shape)
- MemoryCard (3D flip)
- FallingFruit (untuk catch game)
- ParentalGateDialog (math challenge)
- BadgeWidget (achievement badge with lock state)
- StreakBadge (fire icon + count)
- BackgroundOrbs (decorative animated)
- AnimatedCounter
- LoadingMascot (Apo running)
- EmptyStateFruit (cute sad fruit + CTA)
- AppSnackbar (kid-friendly toast)
- BottomSheetPicker
- ProfileAvatar (fruit-shaped)
- DifficultyPill (pill selector mudah/sedang/sulit)

═══════════════════════════════════════════════════════════════
✨ CORE FEATURES IMPLEMENTATION
═══════════════════════════════════════════════════════════════

1. CustomPainter atau SVG-based fruit illustrations (scalable, sharp)
2. Audio dengan `audioplayers` (low-latency untuk feedback)
3. TTS opsional via `flutter_tts` (fallback Bahasa Indonesia)
4. Pre-recorded narrations (mp3) untuk pengalaman premium
5. Local database (sqflite) untuk progress, profil, achievements
6. SharedPreferences untuk settings & onboarding state
7. Drag & drop dengan custom physics (magnetic targets)
8. Confetti dengan `confetti` package + custom particles
9. Accelerometer untuk catch game (sensors_plus)
10. Haptic feedback ringan (vibration package)
11. Lottie animations untuk reward & loading
12. Shared element transitions
13. Background isolate untuk operasi berat (image processing)
14. Wake lock saat game aktif (presenter style)
15. Parental gate dengan random math problems
16. Screen time tracker dengan timer service
17. Multi-profile dengan Hive atau sqflite
18. Achievement system dengan trigger events
19. Sound mixing (musik latar + SFX terpisah volume)
20. Audio caching untuk performa

═══════════════════════════════════════════════════════════════
💰 MONETIZATION — KIDS-SAFE (CRITICAL)
═══════════════════════════════════════════════════════════════

⚠️ WAJIB COMPLY DENGAN:
- Google Play Families Policy
- COPPA (US) — Children's Online Privacy Protection Act
- GDPR-Kids (EU)
- Indonesian PDP Law (UU No. 27/2022) untuk anak

Test IDs (REPLACE for production):
- App ID:       ca-app-pub-3940256099942544~3347511713
- Banner:       ca-app-pub-3940256099942544/6300978111
- Interstitial: ca-app-pub-3940256099942544/1033173712

Ad Configuration (KIDS-SPECIFIC):
- `tagForChildDirectedTreatment(true)` — WAJIB
- `tagForUnderAgeOfConsent(true)` — WAJIB
- `setMaxAdContentRating('G')` — hanya konten G
- Hanya AdMob (no third-party ad networks for kids safety)
- NO behavioral ads, NO retargeting

Ad Placements (MINIMAL & KIDS-SAFE):
- **Banner**: HANYA di home screen (bottom, kecil)
- **Interstitial**: HANYA setelah 5+ game completion + DENGAN PARENTAL GATE notice
- **NO Rewarded ads** untuk anak (anti-manipulasi)
- **NO Native ads** (membingungkan untuk anak)
- **NO App Open ads** (anak bisa tap accidentally)
- TIDAK ADA iklan saat game berlangsung
- TIDAK ADA iklan saat winner reveal

GDPR/CCPA Consent (UMP):
- Form muncul di first launch
- Auto non-personalized untuk anak (TFCD=true)
- Re-manage di settings (with parental gate)

In-App Purchase (BuahCeria Plus):
- WAJIB parental gate sebelum purchase flow
- 3 tier: Bulanan / Tahunan / Lifetime Family
- Free trial 7 hari (yearly only)
- Restore purchases functionality
- Pro removes all ads + unlocks premium content
- Dialog konfirmasi DOUBLE (first parental gate, then purchase confirm)

═══════════════════════════════════════════════════════════════
📦 DEPENDENCIES (pubspec.yaml)
═══════════════════════════════════════════════════════════════

dependencies:
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5
  google_mobile_ads: ^5.1.0
  in_app_purchase: ^3.2.0
  sqflite: ^2.3.3
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  path_provider: ^2.1.4
  path: ^1.9.0
  shared_preferences: ^2.3.0
  google_fonts: ^6.2.1
  flutter_animate: ^4.5.0
  shimmer: ^3.0.0
  confetti: ^0.7.0
  freezed_annotation: ^2.4.4
  json_annotation: ^4.9.0
  intl: ^0.19.0
  url_launcher: ^6.3.0
  share_plus: ^10.0.0
  package_info_plus: ^8.0.0
  lottie: ^3.1.2
  audioplayers: ^6.0.0
  flutter_tts: ^4.0.2
  vibration: ^2.0.0
  sensors_plus: ^6.0.1
  wakelock_plus: ^1.2.8
  uuid: ^4.4.0
  flutter_svg: ^2.0.10
  flutter_launcher_icons: ^0.14.1
  in_app_review: ^2.0.9
  flutter_localizations:
    sdk: flutter

dev_dependencies:
  build_runner: ^2.4.12
  riverpod_generator: ^2.4.3
  freezed: ^2.5.7
  json_serializable: ^6.8.0
  hive_generator: ^2.0.1
  flutter_native_splash: ^2.4.1
  flutter_lints: ^4.0.0

═══════════════════════════════════════════════════════════════
🔐 ANDROID SETUP
═══════════════════════════════════════════════════════════════

AndroidManifest.xml:
- INTERNET, ACCESS_NETWORK_STATE
- VIBRATE
- WAKE_LOCK
- AdMob App ID meta-data
- File provider for sharing
- usesCleartextTraffic: false
- android:largeHeap="true"
- meta-data: applies-to-children = true (Play Families)

build.gradle (app):
- minSdk 23, targetSdk 34, compileSdk 34
- MultiDex enabled
- ProGuard rules
- Bundle splits

Play Store:
- Designed for Families program
- Target age: Ages 5 & Under / Ages 6-8 (dual)
- Content rating: Everyone
- Privacy policy URL wajib
- Family-friendly badge

═══════════════════════════════════════════════════════════════
📁 ASSETS STRUCTURE
═══════════════════════════════════════════════════════════════

assets/
├── images/
│   ├── logo/                  (BuahCeria logo variants)
│   ├── mascot/                (Apo mascot poses, expressions)
│   ├── fruits/                (30+ buah ilustrasi PNG/SVG)
│   ├── fruits_pieces/         (potongan untuk puzzle)
│   ├── illustrations/         (onboarding, empty states)
│   ├── icons/                 (game mode icons, achievement icons)
│   ├── backgrounds/           (gradient orbs, patterns, scenes)
│   └── badges/                (achievement badges)
├── animations/                (Lottie JSON)
│   ├── apo_wave.json
│   ├── apo_jump.json
│   ├── confetti_burst.json
│   ├── star_pop.json
│   ├── loading_running_apo.json
│   ├── streak_fire.json
│   └── win_celebration.json
├── sounds/
│   ├── narrations/            (Bahasa Indonesia mp3)
│   │   ├── fruit_names/       (apel.mp3, pisang.mp3, dst)
│   │   ├── praises/           (hebat.mp3, bagus.mp3, dst)
│   │   ├── instructions/      (sentuh_buahnya.mp3, dst)
│   │   └── encouragements/    (coba_lagi.mp3, dst)
│   ├── sfx/                   (effect sounds)
│   │   ├── pop.mp3
│   │   ├── ting.mp3
│   │   ├── boing.mp3
│   │   ├── confetti.mp3
│   │   ├── card_flip.mp3
│   │   ├── correct.mp3
│   │   └── wrong_soft.mp3
│   └── bgm/                   (background music gentle)
│       ├── home_loop.mp3
│       ├── game_loop.mp3
│       └── celebration.mp3
└── fonts/                     (Fredoka, Nunito backup)

═══════════════════════════════════════════════════════════════
🌍 INTERNATIONALIZATION
═══════════════════════════════════════════════════════════════

- Use `flutter_localizations` + ARB files
- Primary: Indonesia (id)
- Secondary: English (en)
- Future: Malay (ms), Javanese (jv), Sundanese (su)
- All strings di lib/l10n/app_id.arb dan app_en.arb
- Auto-detect system locale, default Indonesia
- Audio narration: Indonesia + English versions
- Buah names: Indonesia + English versions

═══════════════════════════════════════════════════════════════
📄 DELIVERABLES
═══════════════════════════════════════════════════════════════

1. Complete folder structure dengan SEMUA files terpopulasi
2. pubspec.yaml lengkap (assets, fonts, icon, splash config)
3. AndroidManifest.xml dengan semua permissions + Play Families meta
4. build.gradle (app + project) production-ready
5. proguard-rules.pro
6. analysis_options.yaml (strict lints)
7. Setiap .dart file — working code tanpa TODOs
8. Freezed models dengan part files
9. Riverpod providers @riverpod
10. Indonesia + English ARB files lengkap
11. 30+ fruit data dengan nama, warna, manfaat (Indonesia+English)
12. 7 game modes fully working
13. Pre-loaded achievements (15+ badges)
14. Mascot Apo system (multi-state animations)
15. README.md: setup, AdMob, IAP, build release, Play Store checklist
16. PRIVACY_POLICY.md (Indonesia + English, COPPA + GDPR-Kids compliant)
17. TERMS_OF_SERVICE.md (Indonesia + English)
18. CHANGELOG.md
19. Play Store listing assets guide (screenshots template, feature graphic)
20. KIDS_SAFETY_CHECKLIST.md (compliance checklist)

═══════════════════════════════════════════════════════════════
⚠️ QUALITY REQUIREMENTS (MANDATORY)
═══════════════════════════════════════════════════════════════

- NO "TODO: implement", NO dummy lorem ipsum
- NO default Material widget jika ada custom spec
- Animasi MUST 60fps smooth
- Audio MUST low-latency (<100ms feedback)
- Touch targets minimum 56dp untuk anak
- Font size LARGER untuk readability anak (16sp body min)
- Kontras warna AAA untuk text (anak-anak)
- Tidak ada warna terlalu agresif (no harsh red, no pure black)
- Error messages friendly + encouraging ("Coba lagi ya!")
- Kid-safe language di seluruh app (no negative words)
- Error handling robust (try-catch, Either pattern)
- Null safety strict, dispose semua controllers/players
- Memory-efficient (no leaks)
- Asset optimization (WebP, optimized PNG, compressed audio)
- Haptic feedback subtle pada tiap interaksi penting
- Accessibility: semanticLabel, screenreader support
- COPPA + GDPR-Kids compliant 100%
- No tracking apapun untuk anak
- Crash-free: handle semua edge cases
- Performance: 60fps, lazy loading, image caching
- Play Store Families program compliant
- Tested di device kelas low-end (RAM 2GB)

═══════════════════════════════════════════════════════════════
🎯 PLAY STORE OPTIMIZATION
═══════════════════════════════════════════════════════════════

App Metadata:
- Title: "BuahCeria - Game Edukasi Buah Anak"
- Short description: "Game edukatif anak belajar buah-buahan dengan
  cara seru. 7 mode permainan, 30+ buah, aman untuk anak!"
- Full description: benefits-focused, keyword-optimized Bahasa Indonesia
  Highlight: aman anak, edukatif, offline, no IAP tanpa parental gate
- Category: Educational / Family
- Target Age: Ages 5 & Under, Ages 6-8 (dual category)
- Content rating: Everyone
- Designed for Families: YES
- Target countries: Indonesia (primary), Worldwide

ASO Keywords (Indonesia):
- game anak, edukasi anak, belajar buah, game edukatif,
  game tk paud, mengenal buah, game anak gratis, anak balita,
  game offline anak, belajar warna, puzzle anak, memory game anak,
  game tebak gambar, edukasi balita, game indonesia anak

ASO Keywords (English):
- kids fruit game, learning game for kids, educational kids game,
  fruit matching, kids puzzle, toddler game, preschool game,
  memory game kids, kids learning app, fruits for kids

═══════════════════════════════════════════════════════════════

Generate the ENTIRE project file-by-file dengan clear path headers.
Must work dengan `flutter pub get && dart run build_runner build`
dan build immediately. Setiap UI spec di atas WAJIB —
jangan disederhanakan ke default Material.

PRINCIPLE GUIDING ALL DECISIONS:
"Kalau anak saya yang main, apakah saya bahagia melihatnya?"
- Aman ✓ Edukatif ✓ Menyenangkan ✓ Tidak manipulatif ✓
