import 'package:flutter/material.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'services/app_state.dart';

class MotiflyApp extends StatelessWidget {
  final AppState appState;

  const MotiflyApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appFullTitle,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          themeMode: appState.settings.themeMode,
          home: SplashScreen(appState: appState),
        );
      },
    );
  }
}
