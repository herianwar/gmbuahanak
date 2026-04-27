import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/services/ad_service.dart';
import '../../core/services/iap_service.dart';
import '../../core/services/profile_service.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/screen_time_service.dart';
import '../../core/services/settings_service.dart';
import '../../core/services/sound_service.dart';
import '../../core/services/storage_service.dart';
import '../../core/utils/haptics.dart';
import '../../data/models/profile_model.dart';
import '../../data/models/settings_model.dart';

/// Tells the rest of the app whether bootstrap is finished. Filled in by
/// `main.dart` before runApp.
final Provider<StorageService> storageProvider = Provider<StorageService>(
  (Ref ref) => throw UnimplementedError('storageProvider not initialized'),
);

final Provider<SoundService> soundProvider = Provider<SoundService>(
  (Ref ref) => throw UnimplementedError('soundProvider not initialized'),
);

final Provider<AdService> adServiceProvider = Provider<AdService>(
  (Ref ref) => throw UnimplementedError('adServiceProvider not initialized'),
);

final Provider<IapService> iapServiceProvider = Provider<IapService>(
  (Ref ref) => throw UnimplementedError('iapServiceProvider not initialized'),
);

final Provider<ProfileService> profileServiceProvider =
    Provider<ProfileService>(
  (Ref ref) => ProfileService(ref.watch(storageProvider)),
);

final Provider<ProgressService> progressServiceProvider =
    Provider<ProgressService>(
  (Ref ref) => ProgressService(ref.watch(profileServiceProvider)),
);

final Provider<ScreenTimeService> screenTimeServiceProvider =
    Provider<ScreenTimeService>((Ref ref) => ScreenTimeService());

final Provider<SettingsService> settingsServiceProvider =
    Provider<SettingsService>(
  (Ref ref) => SettingsService(ref.watch(storageProvider)),
);

// ----- Settings state --------------------------------------------------

class SettingsNotifier extends StateNotifier<SettingsModel> {
  SettingsNotifier(this._service, SettingsModel initial) : super(initial);
  final SettingsService _service;

  Future<void> setMusicVolume(double v) async {
    state = state.copyWith(musicVolume: v);
    await _service.save(state);
  }

  Future<void> setSfxVolume(double v) async {
    state = state.copyWith(sfxVolume: v);
    await _service.save(state);
  }

  Future<void> setNarrationVolume(double v) async {
    state = state.copyWith(narrationVolume: v);
    await _service.save(state);
  }

  Future<void> setHaptics(bool value) async {
    state = state.copyWith(hapticsEnabled: value);
    Haptics.setEnabled(value);
    await _service.save(state);
  }

  Future<void> setFullAnimations(bool value) async {
    state = state.copyWith(fullAnimations: value);
    await _service.save(state);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await _service.save(state);
  }

  Future<void> setLocale(String code) async {
    state = state.copyWith(localeCode: code);
    await _service.save(state);
  }

  Future<void> setScreenTime(int minutes) async {
    state = state.copyWith(screenTimeMinutes: minutes);
    await _service.save(state);
  }

  Future<void> setTimerEnabled(bool value) async {
    state = state.copyWith(timerEnabled: value);
    await _service.save(state);
  }

  Future<void> setDifficulty(String d) async {
    state = state.copyWith(defaultDifficulty: d);
    await _service.save(state);
  }

  Future<void> setNarrator(String v) async {
    state = state.copyWith(narratorVoice: v);
    await _service.save(state);
  }
}

final StateNotifierProvider<SettingsNotifier, SettingsModel>
    settingsProvider =
    StateNotifierProvider<SettingsNotifier, SettingsModel>((Ref ref) {
  final SettingsService svc = ref.watch(settingsServiceProvider);
  return SettingsNotifier(svc, svc.load());
});

// ----- Profiles --------------------------------------------------------

class ProfilesNotifier extends StateNotifier<List<ProfileModel>> {
  ProfilesNotifier(this._service) : super(_service.loadAll());
  final ProfileService _service;

  Future<ProfileModel> create({
    required String name,
    required String avatarFruitId,
    required int age,
  }) async {
    final ProfileModel p = await _service.create(
      name: name,
      avatarFruitId: avatarFruitId,
      age: age,
    );
    state = _service.loadAll();
    return p;
  }

  Future<void> update(ProfileModel p) async {
    await _service.update(p);
    state = _service.loadAll();
  }

  Future<void> delete(String id) async {
    await _service.delete(id);
    state = _service.loadAll();
  }

  Future<void> setActive(String id) async {
    await _service.setActive(id);
    state = _service.loadAll();
  }

  Future<void> reload() async {
    state = _service.loadAll();
  }
}

final StateNotifierProvider<ProfilesNotifier, List<ProfileModel>>
    profilesProvider =
    StateNotifierProvider<ProfilesNotifier, List<ProfileModel>>(
        (Ref ref) =>
            ProfilesNotifier(ref.watch(profileServiceProvider)));

final Provider<ProfileModel?> activeProfileProvider =
    Provider<ProfileModel?>((Ref ref) {
  final List<ProfileModel> all = ref.watch(profilesProvider);
  final String? id = ref.watch(profileServiceProvider).getActiveId();
  if (id == null) return all.isEmpty ? null : all.first;
  return all.firstWhere(
    (ProfileModel p) => p.id == id,
    orElse: () => all.isEmpty
        ? ProfileModel.create(
            id: 'placeholder',
            name: '',
            avatarFruitId: 'apple',
            age: 4,
          )
        : all.first,
  );
});

// ----- Premium state --------------------------------------------------

final StreamProvider<bool> premiumStreamProvider =
    StreamProvider<bool>((Ref ref) {
  final IapService iap = ref.watch(iapServiceProvider);
  return iap.premiumStream;
});

/// Convenience boolean: true while we're confident the user is premium.
final Provider<bool> premiumProvider = Provider<bool>((Ref ref) {
  final AsyncValue<bool> async = ref.watch(premiumStreamProvider);
  return async.maybeWhen(
    data: (bool v) => v,
    orElse: () => ref.watch(iapServiceProvider).isPremium,
  );
});
