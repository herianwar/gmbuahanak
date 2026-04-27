import 'package:uuid/uuid.dart';

import '../../data/models/profile_model.dart';
import '../constants/app_constants.dart';
import '../utils/logger.dart';
import 'storage_service.dart';

/// Manages multiple kid profiles, persisted as a JSON list under one key.
class ProfileService {
  ProfileService(this._storage);
  final StorageService _storage;
  static const String _profilesKey = 'kid_profiles_v1';
  static const Uuid _uuid = Uuid();

  List<ProfileModel> loadAll() {
    final List<String> raw = _storage.getStringList(_profilesKey);
    final List<ProfileModel> out = <ProfileModel>[];
    for (final String s in raw) {
      try {
        out.add(ProfileModel.fromJson(s));
      } catch (e) {
        AppLogger.error(e, null, 'ProfileService');
      }
    }
    return out;
  }

  Future<void> saveAll(List<ProfileModel> profiles) async {
    await _storage.setStringList(
      _profilesKey,
      profiles.map((ProfileModel p) => p.toJson()).toList(),
    );
  }

  Future<ProfileModel> create({
    required String name,
    required String avatarFruitId,
    required int age,
  }) async {
    final List<ProfileModel> all = loadAll();
    final ProfileModel profile = ProfileModel.create(
      id: _uuid.v4(),
      name: name,
      avatarFruitId: avatarFruitId,
      age: age,
    );
    all.add(profile);
    await saveAll(all);
    await _storage.setString(AppConstants.prefsKeyLastProfileId, profile.id);
    return profile;
  }

  Future<void> update(ProfileModel profile) async {
    final List<ProfileModel> all = loadAll();
    final int idx = all.indexWhere((ProfileModel p) => p.id == profile.id);
    if (idx == -1) {
      all.add(profile);
    } else {
      all[idx] = profile;
    }
    await saveAll(all);
  }

  Future<void> delete(String id) async {
    final List<ProfileModel> all = loadAll();
    all.removeWhere((ProfileModel p) => p.id == id);
    await saveAll(all);
    if (_storage.getString(AppConstants.prefsKeyLastProfileId) == id) {
      await _storage.remove(AppConstants.prefsKeyLastProfileId);
    }
  }

  Future<void> setActive(String id) async {
    await _storage.setString(AppConstants.prefsKeyLastProfileId, id);
  }

  String? getActiveId() =>
      _storage.getString(AppConstants.prefsKeyLastProfileId);

  ProfileModel? getActive() {
    final String? id = getActiveId();
    if (id == null) return null;
    return loadAll().firstWhere(
      (ProfileModel p) => p.id == id,
      orElse: () => loadAll().isNotEmpty
          ? loadAll().first
          : ProfileModel.create(
              id: 'placeholder',
              name: '',
              avatarFruitId: 'apple',
              age: 4,
            ),
    );
  }
}
