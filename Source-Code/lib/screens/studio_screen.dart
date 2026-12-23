import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../models/motif.dart';
import '../models/studio_models.dart';
import '../services/app_state.dart';
import '../services/export_service.dart';
import '../widgets/studio_canvas_painter.dart';

class StudioScreen extends StatefulWidget {
  final AppState appState;

  const StudioScreen({super.key, required this.appState});

  @override
  State<StudioScreen> createState() => _StudioScreenState();
}

class _StudioScreenState extends State<StudioScreen> {
  final List<StudioElement> _elements = [];
  final List<StudioElement> _redoStack = [];
  StudioElement? _activeElement;
  String? _selectedElementId;

  StudioToolType _selectedTool = StudioToolType.brush;
  StampShape _selectedStamp = StampShape.petal;
  StudioTemplateType _template = StudioTemplateType.rangoliLotus;
  int _symmetryCount = 8;
  bool _mirrorSymmetry = false;
  bool _showGuides = true;

  int _selectedPaletteIndex = 0;
  Color _activeColor = AppColors.terracotta;
  Color _backgroundColor = AppColors.cream;

  double _strokeWidth = 5.0;
  double _stampScale = 1.1;
  double _stampRotationDeg = 0.0;
  double _patternScale = 1.0;
  double _globalRotationDeg = 0.0;

  String? _editingDesignId;
  String _editingTitle = '';
  String _editingCategory = 'Rangoli';
  String _editingCulture = 'Indian Heritage';
  String _editingNotes = '';
  DateTime? _editingCreatedAt;
  bool _isBusy = false;

  static const _symmetryOptions = [1, 2, 4, 6, 8, 12];

  @override
  void initState() {
    super.initState();
    _showGuides = widget.appState.settings.showStudioGuidesByDefault;
    widget.appState.addListener(_checkPendingRequests);
    _checkPendingRequests();
  }

  @override
  void dispose() {
    widget.appState.removeListener(_checkPendingRequests);
    super.dispose();
  }

  void _checkPendingRequests() {
    final editDesign = widget.appState.pendingDesignToEdit;
    final pendingTpl = widget.appState.pendingTemplate;
    final pendingSym = widget.appState.pendingSymmetry;

    if (editDesign != null) {
      widget.appState.consumeStudioRequest();
      setState(() {
        _elements
          ..clear()
          ..addAll(editDesign.elements);
        _redoStack.clear();
        _selectedElementId = null;
        _template = editDesign.template;
        _backgroundColor = Color(editDesign.backgroundColorValue);
        _patternScale = editDesign.patternScale;
        _globalRotationDeg = editDesign.globalRotationDeg;
        _editingDesignId = editDesign.id;
        _editingTitle = editDesign.title;
        _editingCategory = editDesign.category;
        _editingCulture = editDesign.culture;
        _editingNotes = editDesign.notes;
        _editingCreatedAt = editDesign.createdAt;
      });
    } else if (pendingTpl != null) {
      widget.appState.consumeStudioRequest();
      setState(() {
        _elements.clear();
        _redoStack.clear();
        _selectedElementId = null;
        _template = pendingTpl;
        _symmetryCount = pendingSym ?? pendingTpl.recommendedSymmetry;
        _editingDesignId = null;
        _editingTitle = '';
        _patternScale = 1.0;
        _globalRotationDeg = 0.0;
      });
    }
  }

  StudioElement? get _selectedStampElement {
    if (_selectedElementId == null) return null;
    for (final e in _elements) {
      if (e.id == _selectedElementId) return e;
    }
    return null;
  }

  void _updateSelectedStamp({double? scale, double? rotation, int? color}) {
    if (_selectedElementId == null) return;
    final idx = _elements.indexWhere((e) => e.id == _selectedElementId);
    if (idx < 0) return;
    setState(() {
      _elements[idx] = _elements[idx].copyWith(
        stampScale: scale ?? _elements[idx].stampScale,
        rotationDeg: rotation ?? _elements[idx].rotationDeg,
        colorValue: color ?? _elements[idx].colorValue,
      );
    });
  }

  NormalizedPoint _toNormalized(Offset localPos, Size boxSize) {
    final x = (localPos.dx / boxSize.width).clamp(0.0, 1.0);
    final y = (localPos.dy / boxSize.height).clamp(0.0, 1.0);
    return NormalizedPoint(x, y);
  }

  void _onPanStart(DragStartDetails details, Size boxSize) {
    final pt = _toNormalized(details.localPosition, boxSize);
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    setState(() {
      _redoStack.clear();
      _activeElement = StudioElement(
        id: id,
        tool: _selectedTool,
        points: [pt],
        colorValue: _activeColor.toARGB32(),
        strokeWidth: _strokeWidth,
        symmetryCount: _symmetryCount,
        mirrorSymmetry: _mirrorSymmetry,
        stampShape: _selectedTool == StudioToolType.stamp ? _selectedStamp : null,
        stampScale: _stampScale,
        rotationDeg: _stampRotationDeg,
      );
    });
  }

  void _onPanUpdate(DragUpdateDetails details, Size boxSize) {
    if (_activeElement == null) return;
    final pt = _toNormalized(details.localPosition, boxSize);
    setState(() {
      if (_activeElement!.tool == StudioToolType.brush ||
          _activeElement!.tool == StudioToolType.eraser) {
        _activeElement = _activeElement!.copyWith(
          points: [..._activeElement!.points, pt],
        );
      } else {
        _activeElement = _activeElement!.copyWith(
          points: [_activeElement!.points.first, pt],
        );
      }
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (_activeElement == null) return;
    setState(() {
      _elements.add(_activeElement!);
      if (_activeElement!.tool == StudioToolType.stamp) {
        _selectedElementId = _activeElement!.id;
      }
      _activeElement = null;
    });
  }

  /// Combines multiple traditional motifs into layered concentric rings on canvas.
  void _combinePresetMotifs() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Combine Cultural Motifs',
                style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Add multi-motif cultural compositions onto your canvas—then customize colours, rotate, or add strokes.',
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.auto_awesome_rounded,
                    color: AppColors.terracotta),
                title: const Text('Kolam + Lotus + Diya Fusion'),
                subtitle: const Text('8x radial petals, central bindu & lamps'),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _addCombinedLayers([
                    StudioElement(
                      id: '${DateTime.now().microsecondsSinceEpoch}_1',
                      tool: StudioToolType.stamp,
                      points: const [NormalizedPoint(0.5, 0.5)],
                      colorValue: AppColors.gold.toARGB32(),
                      strokeWidth: 4,
                      symmetryCount: 1,
                      mirrorSymmetry: false,
                      stampShape: StampShape.bindu,
                      stampScale: 1.4,
                    ),
                    StudioElement(
                      id: '${DateTime.now().microsecondsSinceEpoch}_2',
                      tool: StudioToolType.stamp,
                      points: const [NormalizedPoint(0.5, 0.31)],
                      colorValue: AppColors.terracotta.toARGB32(),
                      strokeWidth: 4,
                      symmetryCount: 8,
                      mirrorSymmetry: false,
                      stampShape: StampShape.petal,
                      stampScale: 1.15,
                    ),
                    StudioElement(
                      id: '${DateTime.now().microsecondsSinceEpoch}_3',
                      tool: StudioToolType.stamp,
                      points: const [NormalizedPoint(0.5, 0.16)],
                      colorValue: AppColors.maroon.toARGB32(),
                      strokeWidth: 4,
                      symmetryCount: 8,
                      mirrorSymmetry: false,
                      stampShape: StampShape.diya,
                      stampScale: 0.9,
                    ),
                  ]);
                },
              ),
              ListTile(
                leading:
                    const Icon(Icons.hub_rounded, color: AppColors.heritageGreen),
                title: const Text('Patola Diamond + Paisley Border'),
                subtitle: const Text('4x Patola jewels + 8x Kashmiri paisley'),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _addCombinedLayers([
                    StudioElement(
                      id: '${DateTime.now().microsecondsSinceEpoch}_4',
                      tool: StudioToolType.stamp,
                      points: const [NormalizedPoint(0.5, 0.36)],
                      colorValue: AppColors.heritageGreen.toARGB32(),
                      strokeWidth: 4,
                      symmetryCount: 4,
                      mirrorSymmetry: false,
                      stampShape: StampShape.diamond,
                      stampScale: 1.2,
                    ),
                    StudioElement(
                      id: '${DateTime.now().microsecondsSinceEpoch}_5',
                      tool: StudioToolType.stamp,
                      points: const [NormalizedPoint(0.5, 0.18)],
                      colorValue: AppColors.gold.toARGB32(),
                      strokeWidth: 3.5,
                      symmetryCount: 8,
                      mirrorSymmetry: true,
                      stampShape: StampShape.paisley,
                      stampScale: 0.95,
                    ),
                  ]);
                },
              ),
              ListTile(
                leading:
                    const Icon(Icons.star_rounded, color: AppColors.goldDeep),
                title: const Text('Warli + Mandana Star Medallion'),
                subtitle: const Text('12x triangles + central 8-point star'),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _addCombinedLayers([
                    StudioElement(
                      id: '${DateTime.now().microsecondsSinceEpoch}_6',
                      tool: StudioToolType.stamp,
                      points: const [NormalizedPoint(0.5, 0.5)],
                      colorValue: AppColors.gold.toARGB32(),
                      strokeWidth: 4,
                      symmetryCount: 1,
                      mirrorSymmetry: false,
                      stampShape: StampShape.star,
                      stampScale: 1.6,
                    ),
                    StudioElement(
                      id: '${DateTime.now().microsecondsSinceEpoch}_7',
                      tool: StudioToolType.stamp,
                      points: const [NormalizedPoint(0.5, 0.2)],
                      colorValue: AppColors.terracotta.toARGB32(),
                      strokeWidth: 4,
                      symmetryCount: 12,
                      mirrorSymmetry: false,
                      stampShape: StampShape.triangle,
                      stampScale: 0.85,
                    ),
                  ]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addCombinedLayers(List<StudioElement> layers) {
    setState(() {
      _redoStack.clear();
      _elements.addAll(layers);
      if (layers.isNotEmpty) {
        _selectedElementId = layers.last.id;
      }
    });
  }

  void _undo() {
    if (_elements.isEmpty) return;
    setState(() {
      final removed = _elements.removeLast();
      _redoStack.add(removed);
      if (_selectedElementId == removed.id) _selectedElementId = null;
    });
  }

  void _redo() {
    if (_redoStack.isEmpty) return;
    setState(() {
      _elements.add(_redoStack.removeLast());
    });
  }

  Future<void> _confirmReset() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset Canvas?'),
        content: const Text(
          'This clears all current strokes and combined patterns on the canvas.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (ok == true) {
      setState(() {
        _elements.clear();
        _redoStack.clear();
        _selectedElementId = null;
        _patternScale = 1.0;
        _globalRotationDeg = 0.0;
      });
    }
  }

  void _openPreview() {
    showDialog(
      context: context,
      builder: (ctx) => Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: Text(
                      'Final Design Preview',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                    onPressed: () => Navigator.of(ctx).pop(),
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: AppColors.gold, width: 2),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: CustomPaint(
                        painter: StudioCanvasPainter(
                          elements: _elements,
                          backgroundColor: _backgroundColor,
                          template: _template,
                          showGuides: false,
                          patternScale: _patternScale,
                          globalRotationDeg: _globalRotationDeg,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openSaveDialog() async {
    final titleController = TextEditingController(
      text: _editingTitle.isNotEmpty
          ? _editingTitle
          : '${_template.label} Motif',
    );
    final notesController = TextEditingController(text: _editingNotes);
    String selectedCat = _editingCategory;
    String selectedCulture = _editingCulture;

    final categories = MotifCategory.values.map((c) => c.label).toList();
    const cultures = [
      'Indian Heritage',
      'Tamil Heritage',
      'Malayali Heritage',
      'Mithila Folk Art',
      'Warli Tribal',
      'Rajasthani Folk Heritage',
      'Patola Heritage',
      'Kashmiri Craft',
    ];
    if (!categories.contains(selectedCat)) selectedCat = categories.first;
    if (!cultures.contains(selectedCulture)) selectedCulture = cultures.first;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(
            _editingDesignId != null ? 'Update Saved Motif' : 'Save Motif Design',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Design Title'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: selectedCat,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: categories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => selectedCat = v);
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: selectedCulture,
                  decoration: const InputDecoration(labelText: 'Culture / Style'),
                  items: cultures
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => selectedCulture = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Personal Notes (optional)',
                  ),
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

    if (saved == true) {
      final now = DateTime.now();
      final design = SavedDesign(
        id: _editingDesignId ?? now.microsecondsSinceEpoch.toString(),
        title: titleController.text.trim().isEmpty
            ? 'Untitled Motif'
            : titleController.text.trim(),
        category: selectedCat,
        culture: selectedCulture,
        notes: notesController.text.trim(),
        template: _template,
        backgroundColorValue: _backgroundColor.toARGB32(),
        patternScale: _patternScale,
        globalRotationDeg: _globalRotationDeg,
        elements: List<StudioElement>.from(_elements),
        createdAt: _editingCreatedAt ?? now,
        updatedAt: now,
      );
      await widget.appState.saveCustomDesign(design);
      if (!mounted) return;
      setState(() {
        _editingDesignId = design.id;
        _editingTitle = design.title;
        _editingCategory = design.category;
        _editingCulture = design.culture;
        _editingNotes = design.notes;
        _editingCreatedAt = design.createdAt;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Saved "${design.title}" to Saved Designs!')),
      );
    }
  }

  Future<void> _openExportMenu() async {
    if (_isBusy) return;
    await showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Export or Share Motif',
                style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.image_rounded, color: AppColors.terracotta),
                title: const Text('Download as PNG'),
                subtitle: const Text('High-resolution 1080×1080 lossless image'),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _runExport(ExportImageFormat.png, share: false);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_rounded, color: AppColors.goldDeep),
                title: const Text('Download as JPG'),
                subtitle: const Text('Compact 1080×1080 JPEG image'),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _runExport(ExportImageFormat.jpg, share: false);
                },
              ),
              ListTile(
                leading: const Icon(Icons.share_rounded, color: AppColors.heritageGreen),
                title: const Text('Share Completed Design'),
                subtitle: const Text('Send PNG via WhatsApp, Mail, or System Share'),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _runExport(ExportImageFormat.png, share: true);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _runExport(ExportImageFormat format, {required bool share}) async {
    setState(() => _isBusy = true);
    final title = _editingTitle.isNotEmpty
        ? _editingTitle
        : '${_template.label}_motif';
    final result = share
        ? await ExportService.shareDesign(
            title: title,
            culture: _editingCulture,
            elements: _elements,
            backgroundColor: _backgroundColor,
            template: _template,
            patternScale: _patternScale,
            globalRotationDeg: _globalRotationDeg,
            format: format,
          )
        : await ExportService.exportToFile(
            title: title,
            elements: _elements,
            backgroundColor: _backgroundColor,
            template: _template,
            patternScale: _patternScale,
            globalRotationDeg: _globalRotationDeg,
            format: format,
          );
    if (!mounted) return;
    setState(() => _isBusy = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result.message),
        backgroundColor: result.success ? null : Theme.of(context).colorScheme.error,
      ),
    );
  }

  void _openTransformSheet() {
    final sel = _selectedStampElement;
    showModalBottomSheet(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Resize, Rotate & Background',
                  style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 12),
                if (sel != null) ...[
                  Text(
                    'Selected Pattern (${sel.stampShape?.label ?? "Layer"})',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.terracotta,
                    ),
                  ),
                  Text('Pattern Size: ${sel.stampScale.toStringAsFixed(2)}x'),
                  Slider(
                    value: sel.stampScale.clamp(0.4, 2.6),
                    min: 0.4,
                    max: 2.6,
                    onChanged: (v) {
                      _updateSelectedStamp(scale: v);
                      setLocal(() {});
                    },
                  ),
                  Text('Pattern Rotation: ${sel.rotationDeg.round()}°'),
                  Slider(
                    value: sel.rotationDeg.clamp(0, 360),
                    min: 0,
                    max: 360,
                    onChanged: (v) {
                      _updateSelectedStamp(rotation: v);
                      setLocal(() {});
                    },
                  ),
                  const Divider(),
                ],
                Text('Overall Pattern Scale: ${_patternScale.toStringAsFixed(2)}x'),
                Slider(
                  value: _patternScale,
                  min: 0.6,
                  max: 1.5,
                  onChanged: (v) {
                    setLocal(() {});
                    setState(() => _patternScale = v);
                  },
                ),
                Text('Overall Rotation: ${_globalRotationDeg.round()}°'),
                Slider(
                  value: _globalRotationDeg,
                  min: 0,
                  max: 360,
                  onChanged: (v) {
                    setLocal(() {});
                    setState(() => _globalRotationDeg = v);
                  },
                ),
                Text(
                  _selectedTool == StudioToolType.stamp
                      ? 'Next Stamp Size: ${_stampScale.toStringAsFixed(1)}x'
                      : 'Brush / Line Width: ${_strokeWidth.round()} px',
                ),
                Slider(
                  value: _selectedTool == StudioToolType.stamp
                      ? _stampScale
                      : _strokeWidth,
                  min: _selectedTool == StudioToolType.stamp ? 0.5 : 2,
                  max: _selectedTool == StudioToolType.stamp ? 2.5 : 18,
                  onChanged: (v) {
                    setLocal(() {});
                    setState(() {
                      if (_selectedTool == StudioToolType.stamp) {
                        _stampScale = v;
                      } else {
                        _strokeWidth = v;
                      }
                    });
                  },
                ),
                const SizedBox(height: 6),
                const Text(
                  'Choose Background',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: AppConstants.canvasBackgrounds.map((bg) {
                    final selected =
                        bg.color.toARGB32() == _backgroundColor.toARGB32();
                    return ChoiceChip(
                      label: Text(bg.name),
                      selected: selected,
                      avatar: CircleAvatar(
                        backgroundColor: bg.color,
                        radius: 10,
                      ),
                      onSelected: (_) {
                        setLocal(() {});
                        setState(() => _backgroundColor = bg.color);
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openTemplateSheet() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
          children: [
            Text(
              'Select Traditional Pattern Template',
              style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 10),
            ...StudioTemplateType.values.map((tpl) {
              final selected = tpl == _template;
              return ListTile(
                leading: Icon(
                  selected ? Icons.radio_button_checked : Icons.grid_on_rounded,
                  color: selected ? AppColors.terracotta : null,
                ),
                title: Text(tpl.label),
                subtitle: Text(
                  '${tpl.description} • Suggested ${tpl.recommendedSymmetry}x symmetry',
                ),
                onTap: () {
                  setState(() {
                    _template = tpl;
                    _symmetryCount = tpl.recommendedSymmetry;
                  });
                  Navigator.of(ctx).pop();
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppConstants.studioPalettes[_selectedPaletteIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _editingTitle.isNotEmpty ? _editingTitle : 'Motif Design Editor',
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            tooltip: 'Undo',
            onPressed: _elements.isEmpty ? null : _undo,
            icon: const Icon(Icons.undo_rounded),
          ),
          IconButton(
            tooltip: 'Redo',
            onPressed: _redoStack.isEmpty ? null : _redo,
            icon: const Icon(Icons.redo_rounded),
          ),
          IconButton(
            tooltip: 'Preview Final Design',
            onPressed: _openPreview,
            icon: const Icon(Icons.visibility_rounded),
          ),
          IconButton(
            tooltip: 'Save Design',
            onPressed: _openSaveDialog,
            icon: const Icon(Icons.bookmark_add_rounded),
          ),
          IconButton(
            tooltip: 'Export / Share',
            onPressed: _openExportMenu,
            icon: _isBusy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.ios_share_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          // Top Quick Controls: Template, Combine Motifs, Symmetry, Mirror, Guides, Transform, Reset
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                ActionChip(
                  avatar: const Icon(Icons.grid_4x4_rounded, size: 16),
                  label: Text(_template.label),
                  onPressed: _openTemplateSheet,
                ),
                const SizedBox(width: 8),
                ActionChip(
                  avatar: const Icon(Icons.layers_rounded, size: 16),
                  label: const Text('Combine Motifs'),
                  onPressed: _combinePresetMotifs,
                ),
                const SizedBox(width: 8),
                PopupMenuButton<int>(
                  initialValue: _symmetryCount,
                  onSelected: (v) => setState(() => _symmetryCount = v),
                  itemBuilder: (_) => _symmetryOptions
                      .map((s) => PopupMenuItem(
                            value: s,
                            child: Text('${s}x Radial Symmetry'),
                          ))
                      .toList(),
                  child: Chip(
                    avatar: const Icon(Icons.hub_rounded, size: 16),
                    label: Text('${_symmetryCount}x Symmetry'),
                  ),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Mirror'),
                  selected: _mirrorSymmetry,
                  onSelected: (v) => setState(() => _mirrorSymmetry = v),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Guides'),
                  selected: _showGuides,
                  onSelected: (v) => setState(() => _showGuides = v),
                ),
                const SizedBox(width: 8),
                ActionChip(
                  avatar: const Icon(Icons.tune_rounded, size: 16),
                  label: const Text('Rotate / Size / BG'),
                  onPressed: _openTransformSheet,
                ),
                const SizedBox(width: 8),
                ActionChip(
                  avatar: const Icon(Icons.delete_sweep_rounded, size: 16),
                  label: const Text('Reset'),
                  onPressed: _confirmReset,
                ),
              ],
            ),
          ),

          // Interactive Drawing Canvas
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final boxSize =
                          Size(constraints.maxWidth, constraints.maxHeight);
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: AppColors.gold.withValues(alpha: 0.6),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: GestureDetector(
                          onPanStart: (d) => _onPanStart(d, boxSize),
                          onPanUpdate: (d) => _onPanUpdate(d, boxSize),
                          onPanEnd: _onPanEnd,
                          child: CustomPaint(
                            size: boxSize,
                            painter: StudioCanvasPainter(
                              elements: _elements,
                              activeElement: _activeElement,
                              selectedElementId: _selectedElementId,
                              backgroundColor: _backgroundColor,
                              template: _template,
                              showGuides: _showGuides,
                              patternScale: _patternScale,
                              globalRotationDeg: _globalRotationDeg,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),

          // Cultural Patterns / Symbols Picker when Stamp tool is active
          if (_selectedTool == StudioToolType.stamp)
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: StampShape.values.map((s) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(s.label),
                      selected: _selectedStamp == s,
                      onSelected: (_) => setState(() => _selectedStamp = s),
                    ),
                  );
                }).toList(),
              ),
            ),

          // Traditional Palette Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
            child: Row(
              children: [
                PopupMenuButton<int>(
                  tooltip: 'Switch traditional palette',
                  onSelected: (idx) {
                    setState(() {
                      _selectedPaletteIndex = idx;
                      _activeColor =
                          AppConstants.studioPalettes[idx].colors.first;
                    });
                  },
                  itemBuilder: (_) => List.generate(
                    AppConstants.studioPalettes.length,
                    (i) => PopupMenuItem(
                      value: i,
                      child: Text(AppConstants.studioPalettes[i].name),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.palette_rounded, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          palette.name.split(' ').first,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: palette.colors.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, i) {
                        final c = palette.colors[i];
                        final selected =
                            c.toARGB32() == _activeColor.toARGB32() &&
                                _selectedTool != StudioToolType.eraser;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _activeColor = c;
                              if (_selectedTool == StudioToolType.eraser) {
                                _selectedTool = StudioToolType.brush;
                              }
                            });
                            if (_selectedElementId != null &&
                                _selectedTool == StudioToolType.stamp) {
                              _updateSelectedStamp(color: c.toARGB32());
                            }
                          },
                          child: Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: selected
                                    ? AppColors.terracotta
                                    : Colors.grey.shade400,
                                width: selected ? 3 : 1,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom Tool Selector
          Container(
            padding: const EdgeInsets.fromLTRB(8, 4, 8, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: StudioToolType.values.map((tool) {
                final active = _selectedTool == tool;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => setState(() => _selectedTool = tool),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? AppColors.terracotta.withValues(alpha: 0.16)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          tool.icon,
                          size: 20,
                          color: active ? AppColors.terracotta : null,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          tool.label,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight:
                                active ? FontWeight.w800 : FontWeight.w500,
                            color: active ? AppColors.terracotta : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
