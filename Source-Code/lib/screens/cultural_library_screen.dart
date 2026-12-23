import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../data/motif_catalog.dart';
import '../models/motif.dart';
import '../services/app_state.dart';
import '../widgets/motif_artwork_painter.dart';
import 'motif_detail_screen.dart';

class CulturalLibraryScreen extends StatefulWidget {
  final AppState appState;

  const CulturalLibraryScreen({super.key, required this.appState});

  @override
  State<CulturalLibraryScreen> createState() => _CulturalLibraryScreenState();
}

class _CulturalLibraryScreenState extends State<CulturalLibraryScreen> {
  String _selectedTopic = 'All';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final topics = <String>{
      'All',
      ...MotifCatalog.lessons.map((l) => l.topicType),
    }.toList();

    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final lessons = _selectedTopic == 'All'
            ? MotifCatalog.lessons
            : MotifCatalog.lessons
                .where((l) => l.topicType == _selectedTopic)
                .toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Learn Cultural History'),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              Card(
                color: AppColors.maroon,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'INDIAN CULTURAL HERITAGE',
                        style: TextStyle(
                          color: AppColors.goldSoft,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Art Forms, Symbols & Regional Traditions',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Completed ${widget.appState.completedLessonIds.length} of ${MotifCatalog.lessons.length} cultural modules.',
                        style: const TextStyle(color: AppColors.cream),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: topics.map((t) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(t),
                        selected: _selectedTopic == t,
                        onSelected: (_) => setState(() => _selectedTopic = t),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 14),
              ...lessons.map((lesson) {
                final done = widget.appState.isLessonCompleted(lesson.id);
                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _openLessonSheet(context, lesson),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Container(
                            width: 78,
                            height: 78,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: CustomPaint(
                              painter: MotifArtworkPainter(
                                type: lesson.showcaseArtwork,
                                palette: [
                                  AppColors.cream,
                                  AppColors.gold,
                                  lesson.accentColor,
                                ],
                                backgroundColor: lesson.accentColor,
                              ),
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
                                        lesson.topicType.toUpperCase(),
                                        style: const TextStyle(
                                          color: AppColors.terracotta,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.6,
                                        ),
                                      ),
                                    ),
                                    if (done)
                                      const Icon(
                                        Icons.check_circle_rounded,
                                        size: 18,
                                        color: AppColors.heritageGreen,
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  lesson.title,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  lesson.summary,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${lesson.region} • ${lesson.durationLabel}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: AppColors.heritageGreen,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _openLessonSheet(BuildContext context, CulturalLesson lesson) {
    final related = MotifCatalog.byId(lesson.relatedMotifId);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) {
        final theme = Theme.of(ctx);
        final isCompleted = widget.appState.isLessonCompleted(lesson.id);
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.88,
          maxChildSize: 0.96,
          builder: (_, scrollController) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 5,
                    decoration: BoxDecoration(
                      color: AppColors.borderWarm,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '${lesson.topicType.toUpperCase()} • ${lesson.region.toUpperCase()}',
                  style: const TextStyle(
                    color: AppColors.terracotta,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  lesson.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Historical Significance',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  lesson.historicalSignificance,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 16),
                Text(
                  'Traditional Applications',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                ...lesson.traditionalApplications.map(
                  (a) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_rounded,
                          size: 18,
                          color: AppColors.heritageGreen,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(a)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Key Takeaways',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                ...lesson.keyTakeaways.map(
                  (k) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Text('• $k'),
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.goldSoft.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.6),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.auto_awesome_rounded,
                          color: AppColors.goldDeep),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Cultural Fact: ${lesson.interestingFact}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    if (related != null)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => MotifDetailScreen(
                                  motif: related,
                                  appState: widget.appState,
                                ),
                              ),
                            );
                          },
                          child: const Text('Explore Motif'),
                        ),
                      ),
                    if (related != null) const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () async {
                          await widget.appState.markLessonCompleted(
                            lesson.id,
                            lesson.title,
                          );
                          if (ctx.mounted) Navigator.of(ctx).pop();
                        },
                        icon: Icon(
                          isCompleted
                              ? Icons.verified_rounded
                              : Icons.done_all_rounded,
                        ),
                        label: Text(
                          isCompleted ? 'Completed' : 'Mark Complete',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }
}
