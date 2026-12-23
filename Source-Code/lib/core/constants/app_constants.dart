import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Named traditional cultural color palette for the Motif Design Studio.
class TraditionalPalette {
  final String name;
  final String subtitle;
  final List<Color> colors;

  const TraditionalPalette({
    required this.name,
    required this.subtitle,
    required this.colors,
  });
}

class CanvasBackgroundOption {
  final String name;
  final Color color;
  final bool isDark;

  const CanvasBackgroundOption({
    required this.name,
    required this.color,
    required this.isDark,
  });
}

class AppConstants {
  AppConstants._();

  static const String appName = 'Motifly Designer';
  static const String appFullTitle = 'Motifly Designer – Culture & Heritage';
  static const String appVersion = '1.0.0';

  // SharedPreferences keys (also mirrored in SQLite on Android)
  static const String keyOnboardingSeen = 'motifly_onboarding_seen';
  static const String keyActiveUserId = 'motifly_active_user_id';
  static const String keyAuthAccounts = 'motifly_auth_accounts';
  static const String keyFavourites = 'motifly_favourites';
  static const String keyMotifNotes = 'motifly_motif_notes';
  static const String keySavedDesigns = 'motifly_saved_designs';
  static const String keyLearningHistory = 'motifly_learning_history';
  static const String keyExploredIds = 'motifly_explored_ids';
  static const String keyCompletedLessons = 'motifly_completed_lessons';
  static const String keyUserProfile = 'motifly_user_profile';
  static const String keyAppSettings = 'motifly_app_settings';

  static const List<TraditionalPalette> studioPalettes = [
    TraditionalPalette(
      name: 'Heritage Terracotta',
      subtitle: 'Earth, gold & temple maroon',
      colors: [
        AppColors.terracotta,
        AppColors.gold,
        AppColors.maroon,
        AppColors.heritageGreen,
        Color(0xFF2B1D16),
        Color(0xFFFDF6EC),
      ],
    ),
    TraditionalPalette(
      name: 'Madhubani Mithila',
      subtitle: 'Natural turmeric, vermilion & indigo',
      colors: [
        Color(0xFFD9381E),
        Color(0xFFE6A817),
        Color(0xFF1F4E79),
        Color(0xFF2C7A4B),
        Color(0xFF1A1A1A),
        Color(0xFFF7E7CE),
      ],
    ),
    TraditionalPalette(
      name: 'Margazhi Kolam',
      subtitle: 'Rice-flour ivory & kaavi red',
      colors: [
        Color(0xFFFFFFFF),
        Color(0xFFA63A2B),
        Color(0xFFE8B84B),
        Color(0xFF4E6E58),
        Color(0xFF3E2723),
        Color(0xFFD9822B),
      ],
    ),
    TraditionalPalette(
      name: 'Kalamkari & Patola',
      subtitle: 'Deep indigo, madder root & ochre',
      colors: [
        Color(0xFF1C355E),
        Color(0xFF8C272D),
        Color(0xFFC88A2E),
        Color(0xFF4B644A),
        Color(0xFF5D4037),
        Color(0xFFF2DEC0),
      ],
    ),
    TraditionalPalette(
      name: 'Warli & Mandana',
      subtitle: 'Geru clay & crisp white chalk',
      colors: [
        Color(0xFFFAF6EE),
        Color(0xFFB54B2A),
        Color(0xFF6B3A26),
        Color(0xFFDAA520),
        Color(0xFF2F4F4F),
        Color(0xFF1E1714),
      ],
    ),
  ];

  static const List<CanvasBackgroundOption> canvasBackgrounds = [
    CanvasBackgroundOption(
      name: 'Cream Parchment',
      color: Color(0xFFFDF6EC),
      isDark: false,
    ),
    CanvasBackgroundOption(
      name: 'Pure Ivory',
      color: Color(0xFFFFFFFF),
      isDark: false,
    ),
    CanvasBackgroundOption(
      name: 'Terracotta Clay',
      color: Color(0xFF9C4227),
      isDark: true,
    ),
    CanvasBackgroundOption(
      name: 'Temple Maroon',
      color: Color(0xFF5E161D),
      isDark: true,
    ),
    CanvasBackgroundOption(
      name: 'Kolam Slate',
      color: Color(0xFF23292E),
      isDark: true,
    ),
    CanvasBackgroundOption(
      name: 'Midnight Indigo',
      color: Color(0xFF17263C),
      isDark: true,
    ),
  ];
}
