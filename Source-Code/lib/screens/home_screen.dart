import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../data/motif_catalog.dart';
import '../models/motif.dart';
import '../services/app_state.dart';
import '../widgets/heritage_pattern_bg.dart';
import '../widgets/motif_artwork_painter.dart';
import 'collection_screen.dart';
import 'cultural_library_screen.dart';
import 'motif_detail_screen.dart';
import 'regional_heritage_screen.dart';

class HomeScreen extends StatelessWidget {
  final AppState appState;

  const HomeScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final featured = MotifCatalog.motifs.first;
        final progressPct = (appState.learningProgressRatio * 100).round();

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar.large(
                expandedHeight: 132,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                  title: Row(
                    children: [
                      const SizedBox(
                        width: 28,
                        height: 28,
                        child: CustomPaint(painter: MotiflyLogoPainter()),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Motifly Designer',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  IconButton(
                    tooltip: 'Regional Heritage',
                    icon: const Icon(Icons.map_rounded),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              RegionalHeritageScreen(appState: appState),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    tooltip: 'Saved Designs',
                    icon: const Icon(Icons.collections_bookmark_rounded),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CollectionScreen(appState: appState),
                        ),
                      );
                    },
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Welcome Hero Banner
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              AppColors.maroon,
                              AppColors.terracotta,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.terracotta.withValues(alpha: 0.28),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          AppColors.gold.withValues(alpha: 0.25),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      appState.isGuest
                                          ? 'GUEST HERITAGE MODE'
                                          : 'CULTURE & HERITAGE STUDIO',
                                      style: const TextStyle(
                                        color: AppColors.goldSoft,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.8,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Namaste, ${appState.profile.displayName}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Explore Indian cultural motifs across states, understand their history, and design your own heritage art.',
                                    style: TextStyle(
                                      color: AppColors.cream,
                                      fontSize: 13,
                                      height: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: [
                                      _HeroBadge(
                                        icon: Icons.favorite_rounded,
                                        label:
                                            '${appState.favourites.length} Favourites',
                                      ),
                                      _HeroBadge(
                                        icon: Icons.palette_rounded,
                                        label:
                                            '${appState.savedDesigns.length} Saved Designs',
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            SizedBox(
                              width: 84,
                              height: 84,
                              child: CustomPaint(
                                painter: MotifArtworkPainter(
                                  type: MotifArtworkType.sacredLotusMandala,
                                  palette: const [
                                    AppColors.gold,
                                    AppColors.cream,
                                    AppColors.goldSoft,
                                    AppColors.heritageGreenSoft,
                                  ],
                                  backgroundColor: Colors.transparent,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      const HeritageBorderStrip(color: AppColors.terracotta),
                      const SizedBox(height: 16),

                      // Phase 3: Complete 6-tile Home Dashboard
                      Text(
                        'Dashboard',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 1.24,
                        children: [
                          _DashboardTile(
                            title: 'Explore Cultural Motifs',
                            subtitle:
                                '${MotifCatalog.motifs.length} motifs across India',
                            icon: Icons.explore_rounded,
                            color: AppColors.terracotta,
                            onTap: () => appState.setTab(1),
                          ),
                          _DashboardTile(
                            title: 'Design Your Own Motif',
                            subtitle: 'Combine patterns & symmetry',
                            icon: Icons.brush_rounded,
                            color: AppColors.maroon,
                            onTap: () => appState.setTab(2),
                          ),
                          _DashboardTile(
                            title: 'Regional Heritage',
                            subtitle:
                                '${MotifCatalog.stateHeritages.length} Indian states',
                            icon: Icons.map_rounded,
                            color: const Color(0xFF1C355E),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => RegionalHeritageScreen(
                                    appState: appState,
                                  ),
                                ),
                              );
                            },
                          ),
                          _DashboardTile(
                            title: 'Learn Cultural History',
                            subtitle:
                                '${MotifCatalog.lessons.length} illustrated guides',
                            icon: Icons.menu_book_rounded,
                            color: AppColors.heritageGreen,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      CulturalLibraryScreen(appState: appState),
                                ),
                              );
                            },
                          ),
                          _DashboardTile(
                            title: 'Saved Designs',
                            subtitle:
                                '${appState.savedDesigns.length} saved • ${appState.favourites.length} favs',
                            icon: Icons.collections_bookmark_rounded,
                            color: AppColors.goldDeep,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      CollectionScreen(appState: appState),
                                ),
                              );
                            },
                          ),
                          _DashboardTile(
                            title: 'My Profile',
                            subtitle: appState.isGuest
                                ? 'Guest session & settings'
                                : 'Account & SQLite data',
                            icon: Icons.person_rounded,
                            color: AppColors.terracottaDark,
                            onTap: () => appState.setTab(3),
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      // Learning Progress Card
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.school_rounded,
                                        color: AppColors.heritageGreen,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Cultural Learning Progress',
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '$progressPct%',
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      color: AppColors.terracotta,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: appState.learningProgressRatio,
                                  minHeight: 8,
                                  backgroundColor: isDark
                                      ? AppColors.darkBorder
                                      : AppColors.warmSand,
                                  color: AppColors.heritageGreen,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${appState.exploredMotifIds.length}/${MotifCatalog.motifs.length} motifs explored • ${appState.completedLessonIds.length}/${MotifCatalog.lessons.length} history lessons read',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Featured Heritage Motif Spotlight
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Featured Heritage Motif',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          TextButton(
                            onPressed: () => appState.setTab(1),
                            child: const Text('See All'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Card(
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => MotifDetailScreen(
                                  motif: featured,
                                  appState: appState,
                                ),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              SizedBox(
                                width: 120,
                                height: 120,
                                child: CustomPaint(
                                  painter: MotifArtworkPainter(
                                    type: featured.artworkType,
                                    palette: featured.palette,
                                    backgroundColor: featured.cardBgColor,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${featured.state.toUpperCase()} • ${featured.category.label.toUpperCase()}',
                                        style: const TextStyle(
                                          color: AppColors.terracotta,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.7,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        featured.name,
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        featured.beginnerExplanation,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            theme.textTheme.bodySmall?.copyWith(
                                          color: theme
                                              .colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeroBadge extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HeroBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.goldSoft),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
