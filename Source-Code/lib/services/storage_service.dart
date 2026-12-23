import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import '../core/constants/app_constants.dart';
import '../data/motif_catalog.dart';
import '../models/studio_models.dart';
import '../models/user_data.dart';

/// Offline-first persistence powered by SQLite on Android/mobile
/// with SharedPreferences fallback for web & widget tests.
class StorageService {
  final SharedPreferences _prefs;
  final Database? _db;

  StorageService(this._prefs, [this._db]);

  static Future<StorageService> init({bool enableSqlite = true}) async {
    final prefs = await SharedPreferences.getInstance();
    Database? db;
    if (enableSqlite && !kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
      try {
        final dbDir = await getDatabasesPath();
        final dbPath = p.join(dbDir, 'motifly_designer.db');
        db = await openDatabase(
          dbPath,
          version: 1,
          onCreate: (database, version) async {
            await database.execute('''
              CREATE TABLE users (
                id TEXT PRIMARY KEY,
                full_name TEXT NOT NULL,
                email TEXT UNIQUE NOT NULL,
                password_hash TEXT NOT NULL,
                is_guest INTEGER NOT NULL DEFAULT 0,
                created_at TEXT NOT NULL
              )
            ''');
            await database.execute('''
              CREATE TABLE motifs (
                id TEXT PRIMARY KEY,
                name TEXT NOT NULL,
                category TEXT NOT NULL,
                state TEXT NOT NULL,
                culture TEXT NOT NULL,
                art_style TEXT NOT NULL
              )
            ''');
            await database.execute('''
              CREATE TABLE saved_designs (
                id TEXT PRIMARY KEY,
                user_id TEXT NOT NULL,
                title TEXT NOT NULL,
                category TEXT NOT NULL,
                culture TEXT NOT NULL,
                payload_json TEXT NOT NULL,
                updated_at TEXT NOT NULL
              )
            ''');
            await database.execute('''
              CREATE TABLE favourites (
                user_id TEXT NOT NULL,
                motif_id TEXT NOT NULL,
                PRIMARY KEY (user_id, motif_id)
              )
            ''');
            await database.execute('''
              CREATE TABLE design_history (
                id TEXT PRIMARY KEY,
                user_id TEXT NOT NULL,
                title TEXT NOT NULL,
                detail TEXT NOT NULL,
                activity_type TEXT NOT NULL,
                timestamp TEXT NOT NULL
              )
            ''');
          },
        );
        await _seedMotifTable(db);
      } catch (_) {
        db = null;
      }
    }
    return StorageService(prefs, db);
  }

  static Future<void> _seedMotifTable(Database db) async {
    final batch = db.batch();
    for (final m in MotifCatalog.motifs) {
      batch.insert(
        'motifs',
        {
          'id': m.id,
          'name': m.name,
          'category': m.category.label,
          'state': m.state,
          'culture': m.culture,
          'art_style': m.artStyle,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  bool get hasSqlite => _db != null;

  bool getOnboardingSeen() =>
      _prefs.getBool(AppConstants.keyOnboardingSeen) ?? false;

  Future<void> setOnboardingSeen(bool value) async {
    await _prefs.setBool(AppConstants.keyOnboardingSeen, value);
  }

  String? getActiveUserId() => _prefs.getString(AppConstants.keyActiveUserId);

  Future<void> setActiveUserId(String? userId) async {
    if (userId == null) {
      await _prefs.remove(AppConstants.keyActiveUserId);
    } else {
      await _prefs.setString(AppConstants.keyActiveUserId, userId);
    }
  }

  Future<List<AuthAccount>> getAuthAccounts() async {
    if (_db != null) {
      final rows = await _db.query('users');
      return rows.map(AuthAccount.fromMap).toList();
    }
    final raw = _prefs.getString(AppConstants.keyAuthAccounts);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => AuthAccount.fromMap(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> upsertAuthAccount(AuthAccount account) async {
    if (_db != null) {
      await _db.insert(
        'users',
        account.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    final current = await getAuthAccounts();
    final updated = [
      account,
      ...current.where((a) => a.id != account.id),
    ];
    await _prefs.setString(
      AppConstants.keyAuthAccounts,
      jsonEncode(updated.map((a) => a.toMap()).toList()),
    );
  }

  Future<List<String>> getFavourites(String userId) async {
    if (_db != null) {
      final rows = await _db.query(
        'favourites',
        where: 'user_id = ?',
        whereArgs: [userId],
      );
      if (rows.isNotEmpty) {
        return rows.map((r) => r['motif_id'] as String).toList();
      }
    }
    return _prefs.getStringList('${AppConstants.keyFavourites}_$userId') ??
        _prefs.getStringList(AppConstants.keyFavourites) ??
        <String>[];
  }

  Future<void> saveFavourites(String userId, List<String> ids) async {
    if (_db != null) {
      final batch = _db.batch();
      batch.delete('favourites', where: 'user_id = ?', whereArgs: [userId]);
      for (final id in ids) {
        batch.insert('favourites', {'user_id': userId, 'motif_id': id});
      }
      await batch.commit(noResult: true);
    }
    await _prefs.setStringList('${AppConstants.keyFavourites}_$userId', ids);
  }

  Map<String, String> getMotifNotes(String userId) {
    final raw = _prefs.getString('${AppConstants.keyMotifNotes}_$userId') ??
        _prefs.getString(AppConstants.keyMotifNotes);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, v.toString()));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveMotifNotes(String userId, Map<String, String> notes) async {
    await _prefs.setString(
      '${AppConstants.keyMotifNotes}_$userId',
      jsonEncode(notes),
    );
  }

  Future<List<SavedDesign>> getSavedDesigns(String userId) async {
    if (_db != null) {
      final rows = await _db.query(
        'saved_designs',
        where: 'user_id = ?',
        whereArgs: [userId],
        orderBy: 'updated_at DESC',
      );
      if (rows.isNotEmpty) {
        return rows
            .map((r) => SavedDesign.fromJson(
                  jsonDecode(r['payload_json'] as String)
                      as Map<String, dynamic>,
                ))
            .toList();
      }
    }
    final raw = _prefs.getString('${AppConstants.keySavedDesigns}_$userId') ??
        _prefs.getString(AppConstants.keySavedDesigns);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => SavedDesign.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveDesigns(String userId, List<SavedDesign> designs) async {
    if (_db != null) {
      final batch = _db.batch();
      batch.delete('saved_designs', where: 'user_id = ?', whereArgs: [userId]);
      for (final d in designs) {
        batch.insert('saved_designs', {
          'id': d.id,
          'user_id': userId,
          'title': d.title,
          'category': d.category,
          'culture': d.culture,
          'payload_json': jsonEncode(d.toJson()),
          'updated_at': d.updatedAt.toIso8601String(),
        });
      }
      await batch.commit(noResult: true);
    }
    final encoded = jsonEncode(designs.map((d) => d.toJson()).toList());
    await _prefs.setString('${AppConstants.keySavedDesigns}_$userId', encoded);
  }

  List<String> getExploredIds(String userId) =>
      _prefs.getStringList('${AppConstants.keyExploredIds}_$userId') ??
      _prefs.getStringList(AppConstants.keyExploredIds) ??
      <String>[];

  Future<void> saveExploredIds(String userId, List<String> ids) async {
    await _prefs.setStringList('${AppConstants.keyExploredIds}_$userId', ids);
  }

  List<String> getCompletedLessons(String userId) =>
      _prefs.getStringList('${AppConstants.keyCompletedLessons}_$userId') ??
      _prefs.getStringList(AppConstants.keyCompletedLessons) ??
      <String>[];

  Future<void> saveCompletedLessons(String userId, List<String> ids) async {
    await _prefs.setStringList(
        '${AppConstants.keyCompletedLessons}_$userId', ids);
  }

  Future<List<LearningActivity>> getLearningHistory(String userId) async {
    if (_db != null) {
      final rows = await _db.query(
        'design_history',
        where: 'user_id = ?',
        whereArgs: [userId],
        orderBy: 'timestamp DESC',
        limit: 60,
      );
      if (rows.isNotEmpty) {
        return rows
            .map((r) => LearningActivity(
                  id: r['id'] as String,
                  title: r['title'] as String,
                  detail: r['detail'] as String,
                  activityType: r['activity_type'] as String,
                  timestamp: DateTime.tryParse(r['timestamp'] as String) ??
                      DateTime.now(),
                ))
            .toList();
      }
    }
    final raw = _prefs.getString('${AppConstants.keyLearningHistory}_$userId') ??
        _prefs.getString(AppConstants.keyLearningHistory);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => LearningActivity.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveLearningHistory(
      String userId, List<LearningActivity> items) async {
    if (_db != null) {
      final batch = _db.batch();
      batch.delete('design_history', where: 'user_id = ?', whereArgs: [userId]);
      for (final a in items) {
        batch.insert('design_history', {
          'id': a.id,
          'user_id': userId,
          'title': a.title,
          'detail': a.detail,
          'activity_type': a.activityType,
          'timestamp': a.timestamp.toIso8601String(),
        });
      }
      await batch.commit(noResult: true);
    }
    final encoded = jsonEncode(items.map((a) => a.toJson()).toList());
    await _prefs.setString(
        '${AppConstants.keyLearningHistory}_$userId', encoded);
  }

  UserProfile getUserProfile(String userId) {
    final raw = _prefs.getString('${AppConstants.keyUserProfile}_$userId') ??
        _prefs.getString(AppConstants.keyUserProfile);
    if (raw == null || raw.isEmpty) return const UserProfile();
    try {
      return UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const UserProfile();
    }
  }

  Future<void> saveUserProfile(String userId, UserProfile profile) async {
    await _prefs.setString(
      '${AppConstants.keyUserProfile}_$userId',
      jsonEncode(profile.toJson()),
    );
  }

  AppSettings getAppSettings() {
    final raw = _prefs.getString(AppConstants.keyAppSettings);
    if (raw == null || raw.isEmpty) return const AppSettings();
    try {
      return AppSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const AppSettings();
    }
  }

  Future<void> saveAppSettings(AppSettings settings) async {
    await _prefs.setString(
      AppConstants.keyAppSettings,
      jsonEncode(settings.toJson()),
    );
  }

  Future<void> clearUserScopedData(String userId) async {
    if (_db != null) {
      await _db.delete('saved_designs', where: 'user_id = ?', whereArgs: [userId]);
      await _db.delete('favourites', where: 'user_id = ?', whereArgs: [userId]);
      await _db.delete('design_history', where: 'user_id = ?', whereArgs: [userId]);
    }
    await _prefs.remove('${AppConstants.keyFavourites}_$userId');
    await _prefs.remove('${AppConstants.keyMotifNotes}_$userId');
    await _prefs.remove('${AppConstants.keySavedDesigns}_$userId');
    await _prefs.remove('${AppConstants.keyLearningHistory}_$userId');
    await _prefs.remove('${AppConstants.keyExploredIds}_$userId');
    await _prefs.remove('${AppConstants.keyCompletedLessons}_$userId');
    await _prefs.remove('${AppConstants.keyUserProfile}_$userId');
  }
}
