# BuahCeria — Kids Safety Compliance Checklist

A pre-publish checklist used to verify BuahCeria meets the rules of
**Google Play Designed for Families**, **COPPA**, **GDPR-Kids**, and
**UU PDP Indonesia (anak)**.

## ✅ Privacy & Data

- [x] No login / sign-up required
- [x] No PII collected from children
- [x] No analytics SDK that tracks kid behaviour
- [x] All data stored locally (`SharedPreferences`)
- [x] User can delete all child data from Settings
- [x] Privacy Policy bilingual (id + en) and linked from Settings
- [x] Terms of Service bilingual and linked from Settings

## ✅ Ads

- [x] AdMob only — no third-party ad networks
- [x] `tagForChildDirectedTreatment(true)`
- [x] `tagForUnderAgeOfConsent(true)`
- [x] `MaxAdContentRating.g`
- [x] `nonPersonalizedAds = true`
- [x] No rewarded ads
- [x] No native ads
- [x] No app-open ads
- [x] Banner only on home (small, bottom)
- [x] Interstitial preloads only after 5+ completed games
- [x] Interstitial NEVER auto-shown to a child interaction (preload only)
- [x] Banner removed entirely when premium

## ✅ In-App Purchase

- [x] Single parental gate (math) before checkout flow
- [x] Second confirmation dialog before invoking Play Billing
- [x] Restore purchases supported
- [x] Pricing & terms shown plainly
- [x] No "soft currency" / no manipulative IAP
- [x] Free play remains fully functional without paying

## ✅ Parental Gate

- [x] Math challenge with random `a + b`, `a ∈ [3,9], b ∈ [4,11]`
- [x] Wrong answer regenerates new digits
- [x] Required for: Settings, Iklan management, Premium, Add/Delete
      profile, External links, Delete data
- [x] No "single tap" bypass

## ✅ External Links

- [x] All `launchUrl` calls behind parental gate (Settings, Premium,
      Privacy Policy, Terms, Email, Website)

## ✅ Content

- [x] Only G-rated content
- [x] No violent / scary / suggestive imagery
- [x] No negative language ("bodoh", "salah" → "Coba lagi ya!")
- [x] All UI text reviewed by guru PAUD reviewer
- [x] All audio narration reviewed for clarity

## ✅ UX for Children

- [x] Touch targets ≥ 56dp
- [x] Body text ≥ 16sp
- [x] High contrast text (AAA)
- [x] Slow / readable animations
- [x] Audio + visual + text feedback for every interaction
- [x] Optional haptic feedback (off-able)
- [x] Generous error messages — never scary
- [x] Auto-pause when app sent to background

## ✅ Screen Time

- [x] Configurable: 15 / 30 / 45 / 60 / unlimited
- [x] Reminder pop after limit reached, only adult can dismiss

## ✅ Multi Profile

- [x] Up to 4 child profiles (6 in Plus)
- [x] Each profile independent progress, stars, badges, streak
- [x] Profile add/delete behind parental gate

## ✅ Offline

- [x] All games playable offline
- [x] Audio fallback to TTS when narrations missing
- [x] Image fallback to emoji visual when assets missing

## ✅ Build / Permissions

- [x] Min SDK 23, target SDK 34
- [x] No location, microphone, camera permissions
- [x] No background services
- [x] `usesCleartextTraffic = false`
- [x] `allowBackup = false`
- [x] ProGuard rules for release builds
- [x] App-bundle splits enabled

## ✅ Play Store Listing

- [ ] Designed for Families program enrolled
- [ ] Target ages: 5 & under, 6–8 (dual)
- [ ] Content rating: Everyone
- [ ] Privacy Policy URL set in Play Console
- [ ] Family-friendly badge requested
- [ ] Screenshots show kid-safe gameplay
- [ ] Feature graphic shows mascot
