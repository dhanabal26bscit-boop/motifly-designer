import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../data/motif_catalog.dart';
import '../models/user_data.dart';
import '../services/app_state.dart';
import '../widgets/motif_artwork_painter.dart';
import 'auth_screen.dart';
import 'collection_screen.dart';
import 'cultural_library_screen.dart';
import 'welcome_screen.dart';

class ProfileScreen extends StatelessWidget {
  final AppState appState;

  const ProfileScreen({super.key, required this.appState});

  Future<void> _editProfile(BuildContext context, UserProfile current) async {
    final nameCtrl = TextEditingController(text: current.displayName);
    final roleCtrl = TextEditingController(text: current.roleTitle);
    final bioCtrl = TextEditingController(text: current.bio);
    final favCtrl = TextEditingController(text: current.favoriteTradition);
    String stateName = current.homeState;
    final states = MotifCatalog.stateHeritages.map((s) => s.stateName).toList();
    if (!states.contains(stateName)) stateName = states.first;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Edit User Profile'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Display Name'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: roleCtrl,
                  decoration: const InputDecoration(labelText: 'Role / Interest'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: stateName,
                  decoration: const InputDecoration(labelText: 'State'),
                  items: states
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => stateName = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: favCtrl,
                  decoration:
                      const InputDecoration(labelText: 'Favorite Tradition'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: bioCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Short Bio'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (ok == true) {
      await appState.updateProfile(
        current.copyWith(
          displayName: nameCtrl.text.trim().isEmpty
              ? current.displayName
              : nameCtrl.text.trim(),
          roleTitle: roleCtrl.text.trim().isEmpty
              ? current.roleTitle
              : roleCtrl.text.trim(),
          homeState: stateName,
          favoriteTradition: favCtrl.text.trim().isEmpty
              ? current.favoriteTradition
              : favCtrl.text.trim(),
          bio: bioCtrl.text.trim(),
        ),
      );
    }
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log Out?'),
        content: Text(
          appState.isGuest
              ? 'Sign out of Guest mode and return to the Login / Registration screen?'
              : 'Log out of ${appState.profile.email}? Your saved designs remain stored on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await appState.logout();
      if (!context.mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => AuthScreen(appState: appState)),
        (route) => false,
      );
    }
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            SizedBox(
              width: 30,
              height: 30,
              child: CustomPaint(painter: MotiflyLogoPainter()),
            ),
            SizedBox(width: 10),
            Expanded(child: Text('About Motifly Designer')),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                AppConstants.appFullTitle,
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              const Text('Version ${AppConstants.appVersion}'),
              const SizedBox(height: 12),
              const Text(
                'Motifly Designer helps people explore, understand, create, and preserve traditional Indian cultural motifs from Tamil Nadu, Kerala, Karnataka, Andhra Pradesh, Rajasthan, Gujarat, and beyond.',
                style: TextStyle(height: 1.45),
              ),
              const SizedBox(height: 12),
              Text(
                'Storage Engine: ${appState.hasSqlite ? "SQLite Local Database + Preferences" : "Local On-Device Persistence"}',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => WelcomeScreen(
                    appState: appState,
                    openedFromAbout: true,
                  ),
                ),
              );
            },
            child: const Text('Replay Intro'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showLearningHistorySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.72,
        builder: (_, controller) {
          final items = appState.learningHistory;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Selection & Design History',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                    if (items.isNotEmpty)
                      TextButton(
                        onPressed: () async {
                          await appState.clearLearningHistory();
                          if (ctx.mounted) Navigator.of(ctx).pop();
                        },
                        child: const Text('Clear'),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: items.isEmpty
                    ? const Center(
                        child: Text(
                          'Explore motifs, read Cultural History lessons, or save a design to track your activity.',
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView.separated(
                        controller: controller,
                        padding: const EdgeInsets.all(16),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final act = items[i];
                          return ListTile(
                            leading: Icon(
                              act.activityType == 'created'
                                  ? Icons.brush_rounded
                                  : act.activityType == 'lesson'
                                      ? Icons.menu_book_rounded
                                      : act.activityType == 'favourited'
                                          ? Icons.favorite_rounded
                                          : Icons.explore_rounded,
                              color: AppColors.terracotta,
                            ),
                            title: Text(act.title),
                            subtitle: Text(act.detail),
                            trailing: Text(
                              '${act.timestamp.month}/${act.timestamp.day}',
                              style: Theme.of(ctx).textTheme.labelSmall,
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirmClearAll(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset All Saved Data?'),
        content: const Text(
          'This removes your custom designs, favourites, study notes, and history for this account.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Erase Data'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await appState.clearAllData();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All user data cleared.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final p = appState.profile;
        final s = appState.settings;

        return Scaffold(
          appBar: AppBar(
            title: const Text('My Profile'),
            actions: [
              IconButton(
                tooltip: 'Edit Profile',
                onPressed: () => _editProfile(context, p),
                icon: const Icon(Icons.edit_rounded),
              ),
              IconButton(
                tooltip: 'Log Out',
                onPressed: () => _confirmLogout(context),
                icon: const Icon(Icons.logout_rounded),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 68,
                            height: 68,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.maroon.withValues(alpha: 0.12),
                              border: Border.all(
                                color: AppColors.gold,
                                width: 1.5,
                              ),
                            ),
                            child: const CustomPaint(
                              painter: MotiflyLogoPainter(),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        p.displayName,
                                        style: theme.textTheme.titleLarge
                                            ?.copyWith(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    if (appState.isGuest)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.goldSoft,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: const Text(
                                          'GUEST',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.inkDark,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                if (p.email.isNotEmpty)
                                  Text(
                                    p.email,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                Text(
                                  '${p.roleTitle} • ${p.homeState}',
                                  style: const TextStyle(
                                    color: AppColors.terracotta,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (p.bio.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            p.bio,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _StatChip(
                            label: 'Explored',
                            value:
                                '${appState.exploredMotifIds.length}/${MotifCatalog.motifs.length}',
                          ),
                          _StatChip(
                            label: 'Favourites',
                            value: '${appState.favourites.length}',
                          ),
                          _StatChip(
                            label: 'Designs',
                            value: '${appState.savedDesigns.length}',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.collections_bookmark_rounded,
                          color: AppColors.terracotta),
                      title: const Text('Saved Designs & Favourites'),
                      subtitle: const Text(
                          'View, edit, export, or delete your motifs'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => CollectionScreen(appState: appState),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.history_rounded,
                          color: AppColors.heritageGreen),
                      title: const Text('Design & Selection History'),
                      subtitle: Text(
                          '${appState.learningHistory.length} recorded actions'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _showLearningHistorySheet(context),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.menu_book_rounded,
                          color: AppColors.goldDeep),
                      title: const Text('Learn Cultural History'),
                      subtitle: const Text('Indian art forms & symbolism'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                CulturalLibraryScreen(appState: appState),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                      child: Text(
                        'Preferences & Database',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    ListTile(
                      leading: const Icon(Icons.palette_outlined),
                      title: const Text('App Theme'),
                      trailing: SegmentedButton<ThemeMode>(
                        showSelectedIcon: false,
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text('Light'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text('Dark'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.system,
                            label: Text('Auto'),
                          ),
                        ],
                        selected: {s.themeMode},
                        onSelectionChanged: (sel) {
                          appState.updateSettings(
                            s.copyWith(themeMode: sel.first),
                          );
                        },
                      ),
                    ),
                    SwitchListTile(
                      secondary: const Icon(Icons.track_changes_rounded),
                      title: const Text('Maintain Selection & Design History'),
                      value: s.trackLearningHistory,
                      onChanged: (v) {
                        appState.updateSettings(
                          s.copyWith(trackLearningHistory: v),
                        );
                      },
                    ),
                    SwitchListTile(
                      secondary: const Icon(Icons.grid_on_rounded),
                      title: const Text('Show Designer Guides by Default'),
                      value: s.showStudioGuidesByDefault,
                      onChanged: (v) {
                        appState.updateSettings(
                          s.copyWith(showStudioGuidesByDefault: v),
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.storage_rounded,
                          color: AppColors.heritageGreen),
                      title: const Text('Local SQLite Storage'),
                      subtitle: Text(
                        appState.hasSqlite
                            ? 'SQLite active for users, motifs, saved designs, favourites & history.'
                            : 'Local storage active for all user records.',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.info_outline_rounded,
                          color: AppColors.maroon),
                      title: const Text('About Motifly Designer'),
                      subtitle: const Text(
                          'Cultural purpose, regional styles & version'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _showAboutDialog(context),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.logout_rounded,
                          color: AppColors.terracotta),
                      title: const Text('Log Out / Switch Account'),
                      subtitle: Text(
                        appState.isGuest
                            ? 'Register or sign in with email'
                            : 'Signed in as ${p.email}',
                      ),
                      onTap: () => _confirmLogout(context),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.delete_forever_rounded,
                          color: theme.colorScheme.error),
                      title: Text(
                        'Clear Account Data',
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                      subtitle: const Text(
                          'Erase saved designs, favourites, and notes'),
                      onTap: () => _confirmClearAll(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;

  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.terracotta,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}
