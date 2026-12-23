import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import '../data/motif_catalog.dart';
import '../models/studio_models.dart';
import '../models/user_data.dart';
import 'storage_service.dart';

class AuthResult {
  final bool success;
  final String message;
  const AuthResult({required this.success, required this.message});
}

/// Central reactive state for Motifly Designer across all 10 phases.
class AppState extends ChangeNotifier {
  final StorageService _storage;

  bool _onboardingSeen = false;
  String? _activeUserId;
  AuthAccount? _activeAccount;
  List<String> _favourites = [];
  Map<String, String> _motifNotes = {};
  List<SavedDesign> _savedDesigns = [];
  List<String> _exploredMotifIds = [];
  List<String> _completedLessonIds = [];
  List<LearningActivity> _learningHistory = [];
  UserProfile _profile = const UserProfile();
  AppSettings _settings = const AppSettings();

  SavedDesign? _pendingDesignToEdit;
  StudioTemplateType? _pendingTemplate;
  int? _pendingSymmetry;
  int _requestedTabIndex = 0;

  AppState(this._storage);

  Future<void> initialize() async {
    _onboardingSeen = _storage.getOnboardingSeen();
    _settings = _storage.getAppSettings();
    final savedUserId = _storage.getActiveUserId();
    if (savedUserId != null && savedUserId.isNotEmpty) {
      final accounts = await _storage.getAuthAccounts();
      final match = accounts.where((a) => a.id == savedUserId).toList();
      if (match.isNotEmpty) {
        _activeAccount = match.first;
        _activeUserId = match.first.id;
      } else if (savedUserId == 'guest_local') {
        _activeUserId = 'guest_local';
        _activeAccount = AuthAccount(
          id: 'guest_local',
          fullName: 'Guest Explorer',
          email: 'guest@motifly.local',
          passwordHash: '',
          isGuest: true,
          createdAt: DateTime.now(),
        );
      }
      if (_activeUserId != null) {
        await _loadUserScopedData(_activeUserId!);
      }
    }
    notifyListeners();
  }

  Future<void> _loadUserScopedData(String userId) async {
    _favourites = await _storage.getFavourites(userId);
    _motifNotes = _storage.getMotifNotes(userId);
    _savedDesigns = await _storage.getSavedDesigns(userId);
    _exploredMotifIds = _storage.getExploredIds(userId);
    _completedLessonIds = _storage.getCompletedLessons(userId);
    _learningHistory = await _storage.getLearningHistory(userId);
    _profile = _storage.getUserProfile(userId);
    if (_activeAccount != null && _profile.displayName == 'Cultural Explorer') {
      _profile = _profile.copyWith(
        displayName: _activeAccount!.fullName,
        email: _activeAccount!.email,
        isGuest: _activeAccount!.isGuest,
      );
    }
  }

  static String _hashPassword(String password) {
    return sha256.convert(utf8.encode('motifly_salt::$password')).toString();
  }

  bool get isAuthenticated => _activeUserId != null;
  bool get isGuest => _activeAccount?.isGuest ?? true;
  bool get hasSqlite => _storage.hasSqlite;
  bool get onboardingSeen => _onboardingSeen;
  AuthAccount? get activeAccount => _activeAccount;
  List<String> get favourites => List.unmodifiable(_favourites);
  Map<String, String> get motifNotes => Map.unmodifiable(_motifNotes);
  List<SavedDesign> get savedDesigns => List.unmodifiable(_savedDesigns);
  List<String> get exploredMotifIds => List.unmodifiable(_exploredMotifIds);
  List<String> get completedLessonIds => List.unmodifiable(_completedLessonIds);
  List<LearningActivity> get learningHistory =>
      List.unmodifiable(_learningHistory);
  UserProfile get profile => _profile;
  AppSettings get settings => _settings;

  SavedDesign? get pendingDesignToEdit => _pendingDesignToEdit;
  StudioTemplateType? get pendingTemplate => _pendingTemplate;
  int? get pendingSymmetry => _pendingSymmetry;
  int get requestedTabIndex => _requestedTabIndex;

  double get learningProgressRatio {
    final totalItems =
        MotifCatalog.motifs.length + MotifCatalog.lessons.length;
    if (totalItems == 0) return 0;
    final done = _exploredMotifIds.length + _completedLessonIds.length;
    return (done / totalItems).clamp(0.0, 1.0);
  }

  Future<AuthResult> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
    String homeState = 'Tamil Nadu',
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final cleanName = fullName.trim();
    if (cleanName.isEmpty || !cleanEmail.contains('@') || password.length < 6) {
      return const AuthResult(
        success: false,
        message: 'Enter a name, valid email, and password (min 6 characters).',
      );
    }

    final existing = await _storage.getAuthAccounts();
    if (existing.any((a) => a.email.toLowerCase() == cleanEmail)) {
      return const AuthResult(
        success: false,
        message: 'An account with this email already exists. Please sign in.',
      );
    }

    final account = AuthAccount(
      id: 'user_${DateTime.now().microsecondsSinceEpoch}',
      fullName: cleanName,
      email: cleanEmail,
      passwordHash: _hashPassword(password),
      isGuest: false,
      createdAt: DateTime.now(),
    );

    await _storage.upsertAuthAccount(account);
    await _storage.setActiveUserId(account.id);
    _activeAccount = account;
    _activeUserId = account.id;
    _profile = UserProfile(
      displayName: cleanName,
      email: cleanEmail,
      homeState: homeState,
      isGuest: false,
    );
    await _storage.saveUserProfile(account.id, _profile);
    await _loadUserScopedData(account.id);
    _requestedTabIndex = 0;
    notifyListeners();
    return const AuthResult(success: true, message: 'Account created!');
  }

  Future<AuthResult> loginWithEmail({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final accounts = await _storage.getAuthAccounts();
    final matches =
        accounts.where((a) => a.email.toLowerCase() == cleanEmail).toList();
    if (matches.isEmpty) {
      return const AuthResult(
        success: false,
        message: 'No account found for that email. Register first or continue as Guest.',
      );
    }
    final account = matches.first;
    if (account.passwordHash != _hashPassword(password)) {
      return const AuthResult(
        success: false,
        message: 'Incorrect password. Please try again.',
      );
    }

    await _storage.setActiveUserId(account.id);
    _activeAccount = account;
    _activeUserId = account.id;
    await _loadUserScopedData(account.id);
    _requestedTabIndex = 0;
    notifyListeners();
    return const AuthResult(success: true, message: 'Welcome back!');
  }

  Future<void> loginAsGuest() async {
    const guestId = 'guest_local';
    final guestAccount = AuthAccount(
      id: guestId,
      fullName: 'Guest Explorer',
      email: 'guest@motifly.local',
      passwordHash: '',
      isGuest: true,
      createdAt: DateTime.now(),
    );
    await _storage.upsertAuthAccount(guestAccount);
    await _storage.setActiveUserId(guestId);
    _activeAccount = guestAccount;
    _activeUserId = guestId;
    await _loadUserScopedData(guestId);
    _requestedTabIndex = 0;
    notifyListeners();
  }

  Future<void> logout() async {
    await _storage.setActiveUserId(null);
    _activeUserId = null;
    _activeAccount = null;
    _favourites = [];
    _motifNotes = {};
    _savedDesigns = [];
    _exploredMotifIds = [];
    _completedLessonIds = [];
    _learningHistory = [];
    _profile = const UserProfile();
    _requestedTabIndex = 0;
    notifyListeners();
  }

  String get _uid => _activeUserId ?? 'guest_local';

  bool isFavourite(String motifId) => _favourites.contains(motifId);
  bool isExplored(String motifId) => _exploredMotifIds.contains(motifId);
  bool isLessonCompleted(String lessonId) =>
      _completedLessonIds.contains(lessonId);
  String noteForMotif(String motifId) => _motifNotes[motifId] ?? '';

  Future<void> completeOnboarding() async {
    _onboardingSeen = true;
    await _storage.setOnboardingSeen(true);
    notifyListeners();
  }

  Future<void> toggleFavourite(String motifId) async {
    if (_favourites.contains(motifId)) {
      _favourites = List.of(_favourites)..remove(motifId);
    } else {
      _favourites = [motifId, ..._favourites];
      final motif = MotifCatalog.byId(motifId);
      if (motif != null) {
        await _recordActivity(
          title: 'Favourited ${motif.name}',
          detail: '${motif.state} • ${motif.category.label}',
          type: 'favourited',
        );
      }
    }
    await _storage.saveFavourites(_uid, _favourites);
    notifyListeners();
  }

  Future<void> saveMotifNote(String motifId, String note) async {
    final updated = Map<String, String>.from(_motifNotes);
    final trimmed = note.trim();
    if (trimmed.isEmpty) {
      updated.remove(motifId);
    } else {
      updated[motifId] = trimmed;
    }
    _motifNotes = updated;
    await _storage.saveMotifNotes(_uid, _motifNotes);
    notifyListeners();
  }

  Future<void> markMotifExplored(String motifId) async {
    if (_exploredMotifIds.contains(motifId)) return;
    _exploredMotifIds = [..._exploredMotifIds, motifId];
    await _storage.saveExploredIds(_uid, _exploredMotifIds);
    final motif = MotifCatalog.byId(motifId);
    if (motif != null) {
      await _recordActivity(
        title: 'Explored ${motif.name}',
        detail: '${motif.state} • ${motif.culture}',
        type: 'explored',
      );
    }
    notifyListeners();
  }

  Future<void> markLessonCompleted(String lessonId, String title) async {
    if (_completedLessonIds.contains(lessonId)) return;
    _completedLessonIds = [..._completedLessonIds, lessonId];
    await _storage.saveCompletedLessons(_uid, _completedLessonIds);
    await _recordActivity(
      title: 'Completed Cultural Lesson',
      detail: title,
      type: 'lesson',
    );
    notifyListeners();
  }

  Future<void> saveCustomDesign(SavedDesign design) async {
    final existingIdx = _savedDesigns.indexWhere((d) => d.id == design.id);
    if (existingIdx >= 0) {
      final copy = List<SavedDesign>.from(_savedDesigns);
      copy[existingIdx] = design;
      _savedDesigns = copy;
    } else {
      _savedDesigns = [design, ..._savedDesigns];
    }
    await _storage.saveDesigns(_uid, _savedDesigns);
    await _recordActivity(
      title: existingIdx >= 0
          ? 'Updated "${design.title}"'
          : 'Created "${design.title}"',
      detail: '${design.category} • ${design.culture}',
      type: 'created',
    );
    notifyListeners();
  }

  Future<void> updateDesignMetadata({
    required String designId,
    required String title,
    required String category,
    required String culture,
    required String notes,
  }) async {
    final idx = _savedDesigns.indexWhere((d) => d.id == designId);
    if (idx < 0) return;
    final copy = List<SavedDesign>.from(_savedDesigns);
    copy[idx] = copy[idx].copyWith(
      title: title,
      category: category,
      culture: culture,
      notes: notes,
      updatedAt: DateTime.now(),
    );
    _savedDesigns = copy;
    await _storage.saveDesigns(_uid, _savedDesigns);
    notifyListeners();
  }

  Future<void> deleteDesign(String designId) async {
    _savedDesigns =
        _savedDesigns.where((d) => d.id != designId).toList();
    await _storage.saveDesigns(_uid, _savedDesigns);
    notifyListeners();
  }

  Future<void> updateProfile(UserProfile profile) async {
    _profile = profile;
    await _storage.saveUserProfile(_uid, profile);
    notifyListeners();
  }

  Future<void> updateSettings(AppSettings settings) async {
    _settings = settings;
    await _storage.saveAppSettings(settings);
    notifyListeners();
  }

  Future<void> clearLearningHistory() async {
    _learningHistory = [];
    _exploredMotifIds = [];
    _completedLessonIds = [];
    await _storage.saveLearningHistory(_uid, []);
    await _storage.saveExploredIds(_uid, []);
    await _storage.saveCompletedLessons(_uid, []);
    notifyListeners();
  }

  Future<void> clearAllData() async {
    await _storage.clearUserScopedData(_uid);
    _favourites = [];
    _motifNotes = {};
    _savedDesigns = [];
    _exploredMotifIds = [];
    _completedLessonIds = [];
    _learningHistory = [];
    _profile = UserProfile(
      displayName: _activeAccount?.fullName ?? 'Cultural Explorer',
      email: _activeAccount?.email ?? '',
      isGuest: _activeAccount?.isGuest ?? true,
    );
    notifyListeners();
  }

  void openStudioWithTemplate(StudioTemplateType template, {int? symmetry}) {
    _pendingDesignToEdit = null;
    _pendingTemplate = template;
    _pendingSymmetry = symmetry ?? template.recommendedSymmetry;
    _requestedTabIndex = 2; // Create tab
    notifyListeners();
  }

  void openStudioToEditDesign(SavedDesign design) {
    _pendingDesignToEdit = design;
    _pendingTemplate = null;
    _pendingSymmetry = null;
    _requestedTabIndex = 2;
    notifyListeners();
  }

  void consumeStudioRequest() {
    _pendingDesignToEdit = null;
    _pendingTemplate = null;
    _pendingSymmetry = null;
  }

  void setTab(int index) {
    _requestedTabIndex = index;
    notifyListeners();
  }

  Future<void> _recordActivity({
    required String title,
    required String detail,
    required String type,
  }) async {
    if (!_settings.trackLearningHistory) return;
    final item = LearningActivity(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      detail: detail,
      activityType: type,
      timestamp: DateTime.now(),
    );
    _learningHistory = [item, ..._learningHistory].take(60).toList();
    await _storage.saveLearningHistory(_uid, _learningHistory);
  }
}
