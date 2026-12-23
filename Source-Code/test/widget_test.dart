import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:motifly/app.dart';
import 'package:motifly/data/motif_catalog.dart';
import 'package:motifly/models/motif.dart';
import 'package:motifly/models/studio_models.dart';
import 'package:motifly/services/app_state.dart';
import 'package:motifly/services/storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('MotifCatalog & Regional Heritage', () {
    test('includes all required Indian states and motif categories', () {
      final statesPresent = MotifCatalog.motifs.map((m) => m.state).toSet();
      expect(
        statesPresent,
        containsAll([
          'Tamil Nadu',
          'Kerala',
          'Karnataka',
          'Andhra Pradesh',
          'Rajasthan',
          'Gujarat',
          'Maharashtra',
          'Bihar',
          'Madhya Pradesh',
          'Uttarakhand',
          'Jammu & Kashmir',
          'West Bengal',
        ]),
      );
      final categoriesPresent =
          MotifCatalog.motifs.map((m) => m.category).toSet();
      expect(categoriesPresent, containsAll(MotifCategory.values));
      expect(MotifCatalog.lessons.length, greaterThanOrEqualTo(5));
    });

    test('SavedDesign round-trips cleanly through JSON', () {
      final now = DateTime(2026, 12, 22, 10, 30);
      final design = SavedDesign(
        id: 'd1',
        title: 'Test Patola Kolam',
        category: 'Kolam',
        culture: 'Tamil Heritage',
        notes: 'Symmetric 8x lotus',
        template: StudioTemplateType.kolamGrid,
        backgroundColorValue: 0xFFFDF6EC,
        patternScale: 1.15,
        globalRotationDeg: 45.0,
        elements: const [
          StudioElement(
            id: 'e1',
            tool: StudioToolType.stamp,
            points: [NormalizedPoint(0.5, 0.25)],
            colorValue: 0xFFC85A32,
            strokeWidth: 5.0,
            symmetryCount: 8,
            mirrorSymmetry: true,
            stampShape: StampShape.petal,
            stampScale: 1.2,
            rotationDeg: 15.0,
          ),
        ],
        createdAt: now,
        updatedAt: now,
      );

      final restored = SavedDesign.fromJson(design.toJson());
      expect(restored.id, 'd1');
      expect(restored.title, 'Test Patola Kolam');
      expect(restored.template, StudioTemplateType.kolamGrid);
      expect(restored.elements.length, 1);
      expect(restored.elements.first.stampShape, StampShape.petal);
      expect(restored.elements.first.symmetryCount, 8);
      expect(restored.elements.first.mirrorSymmetry, isTrue);
    });
  });

  group('Authentication & Persistence', () {
    test('registers, logs out, logs back in, and persists designs & favourites',
        () async {
      SharedPreferences.setMockInitialValues({});
      final storage = await StorageService.init(enableSqlite: false);
      final state = AppState(storage);
      await state.initialize();

      final reg = await state.registerWithEmail(
        fullName: 'Ananya',
        email: 'ananya@example.com',
        password: 'password123',
        homeState: 'Kerala',
      );
      expect(reg.success, isTrue);
      expect(state.isAuthenticated, isTrue);
      expect(state.isGuest, isFalse);

      await state.toggleFavourite('kerala_athapookkalam');
      await state.saveMotifNote('kerala_athapookkalam', 'Onam 10-ring floral');

      final now = DateTime.now();
      await state.saveCustomDesign(
        SavedDesign(
          id: 'custom_1',
          title: 'My Athapookkalam',
          category: 'Rangoli',
          culture: 'Malayali Heritage',
          notes: 'Marigold & emerald',
          template: StudioTemplateType.rangoliLotus,
          backgroundColorValue: 0xFFFDF6EC,
          patternScale: 1.0,
          globalRotationDeg: 0.0,
          elements: const [],
          createdAt: now,
          updatedAt: now,
        ),
      );

      await state.logout();
      expect(state.isAuthenticated, isFalse);

      final badLogin = await state.loginWithEmail(
        email: 'ananya@example.com',
        password: 'wrongpassword',
      );
      expect(badLogin.success, isFalse);

      final goodLogin = await state.loginWithEmail(
        email: 'ananya@example.com',
        password: 'password123',
      );
      expect(goodLogin.success, isTrue);
      expect(state.isFavourite('kerala_athapookkalam'), isTrue);
      expect(
        state.noteForMotif('kerala_athapookkalam'),
        'Onam 10-ring floral',
      );
      expect(state.savedDesigns.length, 1);
      expect(state.savedDesigns.first.title, 'My Athapookkalam');
      expect(state.learningHistory, isNotEmpty);
    });
  });

  group('Motifly Designer Widget Navigation Flow', () {
    testWidgets(
        'splash -> guest auth -> 6-card dashboard -> explore -> designer -> profile',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({
        'motifly_onboarding_seen': true,
      });
      final storage = await StorageService.init(enableSqlite: false);
      final state = AppState(storage);
      await state.initialize();

      await tester.pumpWidget(MotiflyApp(appState: state));
      expect(find.text('Motifly Designer'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 1700));
      await tester.pumpAndSettle();

      // Should land on AuthScreen and allow Guest login
      expect(find.text('Continue as Guest'), findsOneWidget);
      await tester.tap(find.text('Continue as Guest'));
      await tester.pumpAndSettle();

      // Home dashboard should show all 6 Phase-3 sections
      expect(find.text('Explore Cultural Motifs'), findsOneWidget);
      expect(find.text('Design Your Own Motif'), findsOneWidget);
      expect(find.text('Regional Heritage'), findsOneWidget);
      expect(find.text('Learn Cultural History'), findsOneWidget);
      expect(find.text('Saved Designs'), findsOneWidget);
      expect(find.text('My Profile'), findsOneWidget);

      // Switch to Explore tab
      await tester.tap(find.text('Explore'));
      await tester.pumpAndSettle();
      expect(find.text('Cultural Motif Library'), findsOneWidget);

      // Switch to Create tab (Motif Design Editor)
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();
      expect(find.text('Motif Design Editor'), findsOneWidget);
      expect(find.text('Combine Motifs'), findsOneWidget);

      // Switch to Profile tab
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Log Out / Switch Account'),
        200,
      );
      expect(find.text('Log Out / Switch Account'), findsOneWidget);
      expect(find.text('About Motifly Designer'), findsOneWidget);
    });
  });
}
