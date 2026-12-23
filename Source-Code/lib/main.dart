import 'package:flutter/material.dart';
import 'app.dart';
import 'services/app_state.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await StorageService.init();
  final appState = AppState(storage);
  await appState.initialize();
  runApp(MotiflyApp(appState: appState));
}
