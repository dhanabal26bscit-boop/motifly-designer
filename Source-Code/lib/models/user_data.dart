import 'package:flutter/material.dart';

class AuthAccount {
  final String id;
  final String fullName;
  final String email;
  final String passwordHash;
  final bool isGuest;
  final DateTime createdAt;

  const AuthAccount({
    required this.id,
    required this.fullName,
    required this.email,
    required this.passwordHash,
    this.isGuest = false,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'full_name': fullName,
        'email': email,
        'password_hash': passwordHash,
        'is_guest': isGuest ? 1 : 0,
        'created_at': createdAt.toIso8601String(),
      };

  factory AuthAccount.fromMap(Map<String, dynamic> map) {
    final rawGuest = map['is_guest'];
    return AuthAccount(
      id: map['id'] as String? ?? '',
      fullName: map['full_name'] as String? ?? 'Guest Explorer',
      email: map['email'] as String? ?? '',
      passwordHash: map['password_hash'] as String? ?? '',
      isGuest: rawGuest == 1 || rawGuest == true,
      createdAt: DateTime.tryParse(map['created_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

class UserProfile {
  final String displayName;
  final String email;
  final String roleTitle;
  final String bio;
  final String favoriteTradition;
  final String homeState;
  final bool isGuest;
  final int avatarIndex;

  const UserProfile({
    this.displayName = 'Cultural Explorer',
    this.email = '',
    this.roleTitle = 'Heritage Student & Designer',
    this.bio =
        'Discovering timeless Indian & global cultural motifs through art and geometry.',
    this.favoriteTradition = 'Kolam & Mandala',
    this.homeState = 'Tamil Nadu',
    this.isGuest = true,
    this.avatarIndex = 0,
  });

  UserProfile copyWith({
    String? displayName,
    String? email,
    String? roleTitle,
    String? bio,
    String? favoriteTradition,
    String? homeState,
    bool? isGuest,
    int? avatarIndex,
  }) {
    return UserProfile(
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      roleTitle: roleTitle ?? this.roleTitle,
      bio: bio ?? this.bio,
      favoriteTradition: favoriteTradition ?? this.favoriteTradition,
      homeState: homeState ?? this.homeState,
      isGuest: isGuest ?? this.isGuest,
      avatarIndex: avatarIndex ?? this.avatarIndex,
    );
  }

  Map<String, dynamic> toJson() => {
        'displayName': displayName,
        'email': email,
        'roleTitle': roleTitle,
        'bio': bio,
        'favoriteTradition': favoriteTradition,
        'homeState': homeState,
        'isGuest': isGuest,
        'avatarIndex': avatarIndex,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      displayName: json['displayName'] as String? ?? 'Cultural Explorer',
      email: json['email'] as String? ?? '',
      roleTitle:
          json['roleTitle'] as String? ?? 'Heritage Student & Designer',
      bio: json['bio'] as String? ??
          'Discovering timeless Indian & global cultural motifs through art and geometry.',
      favoriteTradition:
          json['favoriteTradition'] as String? ?? 'Kolam & Mandala',
      homeState: json['homeState'] as String? ?? 'Tamil Nadu',
      isGuest: json['isGuest'] as bool? ?? true,
      avatarIndex: json['avatarIndex'] as int? ?? 0,
    );
  }
}

class LearningActivity {
  final String id;
  final String title;
  final String detail;
  final String activityType; // 'explored', 'lesson', 'created', 'favourited'
  final DateTime timestamp;

  const LearningActivity({
    required this.id,
    required this.title,
    required this.detail,
    required this.activityType,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'detail': detail,
        'activityType': activityType,
        'timestamp': timestamp.toIso8601String(),
      };

  factory LearningActivity.fromJson(Map<String, dynamic> json) {
    return LearningActivity(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      detail: json['detail'] as String? ?? '',
      activityType: json['activityType'] as String? ?? 'explored',
      timestamp: DateTime.tryParse(json['timestamp'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

class AppSettings {
  final ThemeMode themeMode;
  final bool trackLearningHistory;
  final bool showStudioGuidesByDefault;
  final bool offlineOnlyMode;

  const AppSettings({
    this.themeMode = ThemeMode.system,
    this.trackLearningHistory = true,
    this.showStudioGuidesByDefault = true,
    this.offlineOnlyMode = true,
  });

  AppSettings copyWith({
    ThemeMode? themeMode,
    bool? trackLearningHistory,
    bool? showStudioGuidesByDefault,
    bool? offlineOnlyMode,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      trackLearningHistory:
          trackLearningHistory ?? this.trackLearningHistory,
      showStudioGuidesByDefault:
          showStudioGuidesByDefault ?? this.showStudioGuidesByDefault,
      offlineOnlyMode: offlineOnlyMode ?? this.offlineOnlyMode,
    );
  }

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode.name,
        'trackLearningHistory': trackLearningHistory,
        'showStudioGuidesByDefault': showStudioGuidesByDefault,
        'offlineOnlyMode': offlineOnlyMode,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    final tm = json['themeMode'] as String? ?? 'system';
    return AppSettings(
      themeMode: ThemeMode.values.firstWhere(
        (m) => m.name == tm,
        orElse: () => ThemeMode.system,
      ),
      trackLearningHistory: json['trackLearningHistory'] as bool? ?? true,
      showStudioGuidesByDefault:
          json['showStudioGuidesByDefault'] as bool? ?? true,
      offlineOnlyMode: json['offlineOnlyMode'] as bool? ?? true,
    );
  }
}
