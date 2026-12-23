import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/motif.dart';
import '../models/studio_models.dart';
import '../services/app_state.dart';
import '../widgets/motif_artwork_painter.dart';

class MotifDetailScreen extends StatefulWidget {
  final CulturalMotif motif;
  final AppState appState;

  const MotifDetailScreen({
    super.key,
    required this.motif,
    required this.appState,
  });

  @override
  State<MotifDetailScreen> createState() => _MotifDetailScreenState();
}

class _MotifDetailScreenState extends State<MotifDetailScreen> {
  late TextEditingController _noteController;
  bool _noteDirty = false;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(
      text: widget.appState.noteForMotif(widget.motif.id),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.appState.markMotifExplored(widget.motif.id);
    });
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  StudioTemplateType _resolveTemplate(String id) {
    return StudioTemplateType.values.firstWhere(
      (t) => t.name == id,
      orElse: () => StudioTemplateType.blank,
    );
  }

  Future<void> _saveNote() async {
    await widget.appState.saveMotifNote(
      widget.motif.id,
      _noteController.text,
    );
    if (!mounted) return;
    setState(() => _noteDirty = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Study note saved to your collection.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.motif;
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: widget.appState,
      builder: (context, _) {
        final isFav = widget.appState.isFavourite(m.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(m.name),
            actions: [
              IconButton(
                tooltip: isFav ? 'Remove favourite' : 'Save favourite',
                onPressed: () => widget.appState.toggleFavourite(m.id),
                icon: Icon(
                  isFav
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: isFav ? AppColors.maroon : null,
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              Center(
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.7),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: CustomPaint(
                    painter: MotifArtworkPainter(
                      type: m.artworkType,
                      palette: m.palette,
                      backgroundColor: m.cardBgColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Center(
                child: Text(
                  m.localName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.terracotta,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  _MetaPill(icon: Icons.place_rounded, text: m.state),
                  _MetaPill(icon: Icons.category_rounded, text: m.category.label),
                  _MetaPill(icon: Icons.brush_rounded, text: m.artStyle),
                  _MetaPill(icon: Icons.history_edu_rounded, text: m.originEra),
                ],
              ),
              const SizedBox(height: 18),

              // Traditional Colours card (Phase 4 explicit requirement)
              Card(
                margin: const EdgeInsets.only(bottom: 14),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.palette_rounded,
                              color: AppColors.terracotta),
                          const SizedBox(width: 8),
                          Text(
                            'Traditional Colours & Region of Origin',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Region of Origin: ${m.region}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: List.generate(
                          m.traditionalColourNames.length,
                          (i) {
                            final col = m.palette[i % m.palette.length];
                            return Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 18,
                                  height: 18,
                                  decoration: BoxDecoration(
                                    color: col,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.grey.shade400,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  m.traditionalColourNames[i],
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              FilledButton.icon(
                onPressed: () {
                  final tpl = _resolveTemplate(m.studioTemplateId);
                  widget.appState.openStudioWithTemplate(
                    tpl,
                    symmetry: m.defaultSymmetry,
                  );
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                icon: const Icon(Icons.brush_rounded),
                label: Text(
                  'Design with "${m.category.label}" Template (${m.defaultSymmetry}x)',
                ),
              ),
              const SizedBox(height: 16),

              Card(
                color: AppColors.heritageGreenSoft.withValues(
                  alpha: theme.brightness == Brightness.dark ? 0.18 : 0.7,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.lightbulb_rounded,
                            color: AppColors.heritageGreen,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Beginner Guide: How to Draw It',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: theme.brightness == Brightness.dark
                                  ? AppColors.heritageGreenSoft
                                  : AppColors.heritageGreen,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        m.beginnerExplanation,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              _DetailSection(
                icon: Icons.auto_stories_rounded,
                title: 'Cultural Background',
                body: '${m.culture} — ${m.culturalBackground}',
              ),
              _DetailSection(
                icon: Icons.account_balance_rounded,
                title: 'Historical Meaning',
                body: m.historicalMeaning,
              ),
              _DetailSection(
                icon: Icons.celebration_rounded,
                title: 'Traditional Usage & Symbolism',
                body: '${m.traditionalUsage}\n\nSymbolism: ${m.symbolicMeaning}',
              ),

              Card(
                margin: const EdgeInsets.only(bottom: 14),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.gesture_rounded,
                            color: AppColors.terracotta,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Quick Drawing Steps',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ...List.generate(m.drawingSteps.length, (i) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 11,
                                backgroundColor: AppColors.terracotta,
                                child: Text(
                                  '${i + 1}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  m.drawingSteps[i],
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),

              if (m.funFacts.isNotEmpty)
                Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.stars_rounded,
                              color: AppColors.goldDeep,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Interesting Cultural Facts',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ...m.funFacts.map(
                          (f) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Text('• $f', style: theme.textTheme.bodyMedium),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.edit_note_rounded,
                            color: AppColors.maroon,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Personal Study Notes',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _noteController,
                        maxLines: 3,
                        onChanged: (_) => setState(() => _noteDirty = true),
                        decoration: const InputDecoration(
                          hintText:
                              'Write observations, color ideas, or cultural notes...',
                        ),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: FilledButton.icon(
                          onPressed: _saveNote,
                          icon: const Icon(Icons.save_rounded, size: 18),
                          label: Text(_noteDirty ? 'Save Note' : 'Update Note'),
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

class _MetaPill extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MetaPill({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.terracotta),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _DetailSection({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.terracotta),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
