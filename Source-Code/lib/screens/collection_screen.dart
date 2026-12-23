import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../data/motif_catalog.dart';
import '../models/motif.dart';
import '../models/studio_models.dart';
import '../services/app_state.dart';
import '../services/export_service.dart';
import '../widgets/motif_card.dart';
import '../widgets/studio_canvas_painter.dart';
import 'motif_detail_screen.dart';

class CollectionScreen extends StatefulWidget {
  final AppState appState;

  const CollectionScreen({super.key, required this.appState});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  String _categoryFilter = 'All';
  String _cultureFilter = 'All Cultures';
  bool _newestFirst = true;

  List<SavedDesign> _filteredDesigns(List<SavedDesign> all) {
    final list = all.where((d) {
      if (_categoryFilter != 'All' && d.category != _categoryFilter) {
        return false;
      }
      if (_cultureFilter != 'All Cultures' && d.culture != _cultureFilter) {
        return false;
      }
      return true;
    }).toList();
    list.sort((a, b) => _newestFirst
        ? b.updatedAt.compareTo(a.updatedAt)
        : a.updatedAt.compareTo(b.updatedAt));
    return list;
  }

  String _formatDate(DateTime dt) {
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '${dt.year}-$m-$d';
  }

  Future<void> _editDesignInfo(SavedDesign design) async {
    final titleCtrl = TextEditingController(text: design.title);
    final notesCtrl = TextEditingController(text: design.notes);
    String category = design.category;
    String culture = design.culture;

    final categories = MotifCategory.values.map((c) => c.label).toList();
    if (!categories.contains(category)) categories.add(category);

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Edit Design Notes & Details'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: categories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => category = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Notes'),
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
      await widget.appState.updateDesignMetadata(
        designId: design.id,
        title: titleCtrl.text.trim().isEmpty
            ? design.title
            : titleCtrl.text.trim(),
        category: category,
        culture: culture,
        notes: notesCtrl.text.trim(),
      );
    }
  }

  Future<void> _confirmDelete(SavedDesign design) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Design?'),
        content: Text('Delete "${design.title}" from My Collection?'),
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
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await widget.appState.deleteDesign(design.id);
    }
  }

  Future<void> _exportSaved(
      SavedDesign d, ExportImageFormat fmt, bool share) async {
    final res = share
        ? await ExportService.shareDesign(
            title: d.title,
            culture: d.culture,
            elements: d.elements,
            backgroundColor: Color(d.backgroundColorValue),
            template: d.template,
            patternScale: d.patternScale,
            globalRotationDeg: d.globalRotationDeg,
            format: fmt,
          )
        : await ExportService.exportToFile(
            title: d.title,
            elements: d.elements,
            backgroundColor: Color(d.backgroundColorValue),
            template: d.template,
            patternScale: d.patternScale,
            globalRotationDeg: d.globalRotationDeg,
            format: fmt,
          );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(res.message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 2,
      child: AnimatedBuilder(
        animation: widget.appState,
        builder: (context, _) {
          final allDesigns = widget.appState.savedDesigns;
          final designs = _filteredDesigns(allDesigns);
          final favMotifs = widget.appState.favourites
              .map(MotifCatalog.byId)
              .whereType<CulturalMotif>()
              .toList();

          final designCategories = <String>{
            'All',
            ...allDesigns.map((d) => d.category),
          }.toList();
          final designCultures = <String>{
            'All Cultures',
            ...allDesigns.map((d) => d.culture),
          }.toList();

          return Scaffold(
            appBar: AppBar(
              title: const Text('My Collection'),
              bottom: TabBar(
                tabs: [
                  Tab(text: 'Custom Designs (${allDesigns.length})'),
                  Tab(text: 'Favourites (${favMotifs.length})'),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                // Tab 1: Saved Custom Designs
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                      child: Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: designCategories
                                      .contains(_categoryFilter)
                                  ? _categoryFilter
                                  : 'All',
                              isDense: true,
                              decoration: const InputDecoration(
                                labelText: 'Category',
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                              ),
                              items: designCategories
                                  .map((c) => DropdownMenuItem(
                                      value: c, child: Text(c)))
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) {
                                  setState(() => _categoryFilter = v);
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue:
                                  designCultures.contains(_cultureFilter)
                                      ? _cultureFilter
                                      : 'All Cultures',
                              isDense: true,
                              decoration: const InputDecoration(
                                labelText: 'Culture',
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                              ),
                              items: designCultures
                                  .map((c) => DropdownMenuItem(
                                      value: c,
                                      child: Text(
                                        c,
                                        overflow: TextOverflow.ellipsis,
                                      )))
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) {
                                  setState(() => _cultureFilter = v);
                                }
                              },
                            ),
                          ),
                          IconButton(
                            tooltip: _newestFirst
                                ? 'Sorted newest first'
                                : 'Sorted oldest first',
                            icon: Icon(
                              _newestFirst
                                  ? Icons.arrow_downward_rounded
                                  : Icons.arrow_upward_rounded,
                            ),
                            onPressed: () {
                              setState(() => _newestFirst = !_newestFirst);
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: designs.isEmpty
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.palette_outlined,
                                      size: 52,
                                      color: AppColors.inkMuted,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'No saved custom motifs yet',
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    const Text(
                                      'Create a cultural motif in the Studio and tap Save to build your personal gallery.',
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 14),
                                    FilledButton.icon(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        widget.appState.setTab(2);
                                      },
                                      icon: const Icon(Icons.brush_rounded),
                                      label: const Text('Open Design Studio'),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.all(12),
                              itemCount: designs.length,
                              itemBuilder: (context, idx) {
                                final d = designs[idx];
                                return Card(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: 86,
                                          height: 86,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            border: Border.all(
                                              color: AppColors.borderWarm,
                                            ),
                                          ),
                                          clipBehavior: Clip.antiAlias,
                                          child: CustomPaint(
                                            painter: StudioCanvasPainter(
                                              elements: d.elements,
                                              backgroundColor:
                                                  Color(d.backgroundColorValue),
                                              template: d.template,
                                              showGuides: false,
                                              patternScale: d.patternScale,
                                              globalRotationDeg:
                                                  d.globalRotationDeg,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                d.title,
                                                style: theme
                                                    .textTheme.titleSmall
                                                    ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                              const SizedBox(height: 3),
                                              Text(
                                                '${d.category} • ${d.culture} • ${_formatDate(d.updatedAt)}',
                                                style: theme.textTheme.bodySmall
                                                    ?.copyWith(
                                                  color: theme.colorScheme
                                                      .onSurfaceVariant,
                                                ),
                                              ),
                                              if (d.notes.isNotEmpty) ...[
                                                const SizedBox(height: 6),
                                                Text(
                                                  d.notes,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style:
                                                      theme.textTheme.bodySmall,
                                                ),
                                              ],
                                              const SizedBox(height: 8),
                                              Wrap(
                                                spacing: 6,
                                                children: [
                                                  ActionChip(
                                                    label: const Text('Edit'),
                                                    avatar: const Icon(
                                                      Icons.brush_rounded,
                                                      size: 15,
                                                    ),
                                                    onPressed: () {
                                                      widget.appState
                                                          .openStudioToEditDesign(
                                                              d);
                                                      Navigator.of(context)
                                                          .popUntil((r) =>
                                                              r.isFirst);
                                                    },
                                                  ),
                                                  ActionChip(
                                                    label: const Text('Notes'),
                                                    avatar: const Icon(
                                                      Icons.edit_note_rounded,
                                                      size: 15,
                                                    ),
                                                    onPressed: () =>
                                                        _editDesignInfo(d),
                                                  ),
                                                  PopupMenuButton<String>(
                                                    onSelected: (val) {
                                                      if (val == 'png') {
                                                        _exportSaved(
                                                            d,
                                                            ExportImageFormat
                                                                .png,
                                                            false);
                                                      } else if (val == 'jpg') {
                                                        _exportSaved(
                                                            d,
                                                            ExportImageFormat
                                                                .jpg,
                                                            false);
                                                      } else if (val ==
                                                          'share') {
                                                        _exportSaved(
                                                            d,
                                                            ExportImageFormat
                                                                .png,
                                                            true);
                                                      } else if (val ==
                                                          'delete') {
                                                        _confirmDelete(d);
                                                      }
                                                    },
                                                    itemBuilder: (_) => const [
                                                      PopupMenuItem(
                                                        value: 'png',
                                                        child:
                                                            Text('Export PNG'),
                                                      ),
                                                      PopupMenuItem(
                                                        value: 'jpg',
                                                        child:
                                                            Text('Export JPG'),
                                                      ),
                                                      PopupMenuItem(
                                                        value: 'share',
                                                        child:
                                                            Text('Share Motif'),
                                                      ),
                                                      PopupMenuItem(
                                                        value: 'delete',
                                                        child: Text('Delete'),
                                                      ),
                                                    ],
                                                    child: const Chip(
                                                      label: Text('More'),
                                                      avatar: Icon(
                                                        Icons.more_horiz_rounded,
                                                        size: 16,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),

                // Tab 2: Favourite Traditional Motifs
                favMotifs.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.favorite_border_rounded,
                                size: 52,
                                color: AppColors.inkMuted,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'No favourite motifs yet',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Tap the heart on any traditional motif in Explore to bookmark it here.',
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.78,
                        ),
                        itemCount: favMotifs.length,
                        itemBuilder: (context, idx) {
                          final motif = favMotifs[idx];
                          return MotifCard(
                            motif: motif,
                            isFavourite: true,
                            onToggleFavourite: () =>
                                widget.appState.toggleFavourite(motif.id),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => MotifDetailScreen(
                                    motif: motif,
                                    appState: widget.appState,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ],
            ),
          );
        },
      ),
    );
  }
}
