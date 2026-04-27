# Narrations

Pre-recorded Bahasa Indonesia voice narrations. Folder layout:

```
narrations/
  fruit_names/        # apel.mp3, pisang.mp3, jeruk.mp3, ...
  praises/            # hebat.mp3, bagus.mp3, wow.mp3, yay.mp3
  instructions/       # sentuh_buahnya.mp3, ...
  encouragements/     # coba_lagi.mp3, ups_coba_lagi.mp3, aduh.mp3
```

`SoundService` falls back to `flutter_tts` (Bahasa Indonesia) when an
mp3 is not bundled.
