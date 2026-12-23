import 'package:flutter/material.dart';

enum StudioToolType {
  brush('Brush', Icons.brush_rounded),
  line('Line', Icons.show_chart_rounded),
  circle('Circle', Icons.circle_outlined),
  stamp('Patterns', Icons.auto_awesome_rounded),
  eraser('Eraser', Icons.cleaning_services_rounded);

  final String label;
  final IconData icon;
  const StudioToolType(this.label, this.icon);
}

enum StampShape {
  petal('Lotus Petal'),
  paisley('Paisley Drop'),
  diamond('Patola Diamond'),
  triangle('Warli Triangle'),
  bindu('Bindu Dot'),
  spiral('Kolam Loop'),
  diya('Temple Diya'),
  star('8-Point Star'),
  peacock('Mandana Crest'),
  kasuti('Kasuti Cross');

  final String label;
  const StampShape(this.label);
}

enum StudioTemplateType {
  blank('Blank Canvas', 'Freehand creative space', 4),
  kolamGrid('Kolam Pulli Grid', '5x5 Tamil dot matrix', 4),
  rangoliLotus('Rangoli / Athapookkalam', 'Concentric floral guide rings', 8),
  paisleyBoteh('Paisley / Kalamkari', 'Classic curved teardrop frame', 1),
  mandalaSacred('Sacred Mandala / Lippan', '12-sector geometric compass', 12),
  warliFrame('Warli / Chittara Frame', 'Double triangular tribal border', 2),
  madhubaniBorder('Madhubani / Patola', 'Double-line heritage border', 4);

  final String label;
  final String description;
  final int recommendedSymmetry;
  const StudioTemplateType(
    this.label,
    this.description,
    this.recommendedSymmetry,
  );
}

/// Normalized coordinate (0.0 .. 1.0 relative to square studio canvas)
class NormalizedPoint {
  final double x;
  final double y;

  const NormalizedPoint(this.x, this.y);

  Map<String, dynamic> toJson() => {'x': x, 'y': y};

  factory NormalizedPoint.fromJson(Map<String, dynamic> json) {
    return NormalizedPoint(
      (json['x'] as num).toDouble(),
      (json['y'] as num).toDouble(),
    );
  }
}

/// One vector action on the Studio canvas (stroke, line, circle, or movable motif pattern).
class StudioElement {
  final String id;
  final StudioToolType tool;
  final List<NormalizedPoint> points;
  final int colorValue;
  final double strokeWidth; // logical width on 400px base canvas
  final int symmetryCount; // 1, 2, 4, 6, 8, 12
  final bool mirrorSymmetry;
  final StampShape? stampShape;
  final double stampScale;
  final double rotationDeg;

  const StudioElement({
    required this.id,
    required this.tool,
    required this.points,
    required this.colorValue,
    required this.strokeWidth,
    required this.symmetryCount,
    required this.mirrorSymmetry,
    this.stampShape,
    this.stampScale = 1.0,
    this.rotationDeg = 0.0,
  });

  StudioElement copyWith({
    List<NormalizedPoint>? points,
    int? colorValue,
    double? strokeWidth,
    int? symmetryCount,
    bool? mirrorSymmetry,
    StampShape? stampShape,
    double? stampScale,
    double? rotationDeg,
  }) {
    return StudioElement(
      id: id,
      tool: tool,
      points: points ?? this.points,
      colorValue: colorValue ?? this.colorValue,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      symmetryCount: symmetryCount ?? this.symmetryCount,
      mirrorSymmetry: mirrorSymmetry ?? this.mirrorSymmetry,
      stampShape: stampShape ?? this.stampShape,
      stampScale: stampScale ?? this.stampScale,
      rotationDeg: rotationDeg ?? this.rotationDeg,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'tool': tool.name,
        'points': points.map((p) => p.toJson()).toList(),
        'colorValue': colorValue,
        'strokeWidth': strokeWidth,
        'symmetryCount': symmetryCount,
        'mirrorSymmetry': mirrorSymmetry,
        'stampShape': stampShape?.name,
        'stampScale': stampScale,
        'rotationDeg': rotationDeg,
      };

  factory StudioElement.fromJson(Map<String, dynamic> json) {
    final toolName = json['tool'] as String? ?? 'brush';
    final stampName = json['stampShape'] as String?;
    return StudioElement(
      id: json['id'] as String? ?? '',
      tool: StudioToolType.values.firstWhere(
        (e) => e.name == toolName,
        orElse: () => StudioToolType.brush,
      ),
      points: (json['points'] as List<dynamic>? ?? const [])
          .map((p) => NormalizedPoint.fromJson(p as Map<String, dynamic>))
          .toList(),
      colorValue: json['colorValue'] as int? ?? 0xFFC85A32,
      strokeWidth: (json['strokeWidth'] as num?)?.toDouble() ?? 4.0,
      symmetryCount: json['symmetryCount'] as int? ?? 4,
      mirrorSymmetry: json['mirrorSymmetry'] as bool? ?? false,
      stampShape: stampName == null
          ? null
          : StampShape.values.firstWhere(
              (s) => s.name == stampName,
              orElse: () => StampShape.petal,
            ),
      stampScale: (json['stampScale'] as num?)?.toDouble() ?? 1.0,
      rotationDeg: (json['rotationDeg'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

/// Complete saved custom motif design stored in SQLite / My Collection.
class SavedDesign {
  final String id;
  final String title;
  final String category;
  final String culture;
  final String notes;
  final StudioTemplateType template;
  final int backgroundColorValue;
  final double patternScale;
  final double globalRotationDeg;
  final List<StudioElement> elements;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SavedDesign({
    required this.id,
    required this.title,
    required this.category,
    required this.culture,
    required this.notes,
    required this.template,
    required this.backgroundColorValue,
    required this.patternScale,
    required this.globalRotationDeg,
    required this.elements,
    required this.createdAt,
    required this.updatedAt,
  });

  SavedDesign copyWith({
    String? title,
    String? category,
    String? culture,
    String? notes,
    StudioTemplateType? template,
    int? backgroundColorValue,
    double? patternScale,
    double? globalRotationDeg,
    List<StudioElement>? elements,
    DateTime? updatedAt,
  }) {
    return SavedDesign(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      culture: culture ?? this.culture,
      notes: notes ?? this.notes,
      template: template ?? this.template,
      backgroundColorValue: backgroundColorValue ?? this.backgroundColorValue,
      patternScale: patternScale ?? this.patternScale,
      globalRotationDeg: globalRotationDeg ?? this.globalRotationDeg,
      elements: elements ?? this.elements,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'culture': culture,
        'notes': notes,
        'template': template.name,
        'backgroundColorValue': backgroundColorValue,
        'patternScale': patternScale,
        'globalRotationDeg': globalRotationDeg,
        'elements': elements.map((e) => e.toJson()).toList(),
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory SavedDesign.fromJson(Map<String, dynamic> json) {
    final tplName = json['template'] as String? ?? 'blank';
    return SavedDesign(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Untitled Motif',
      category: json['category'] as String? ?? 'Custom',
      culture: json['culture'] as String? ?? 'Indian Heritage',
      notes: json['notes'] as String? ?? '',
      template: StudioTemplateType.values.firstWhere(
        (t) => t.name == tplName,
        orElse: () => StudioTemplateType.blank,
      ),
      backgroundColorValue:
          json['backgroundColorValue'] as int? ?? 0xFFFDF6EC,
      patternScale: (json['patternScale'] as num?)?.toDouble() ?? 1.0,
      globalRotationDeg:
          (json['globalRotationDeg'] as num?)?.toDouble() ?? 0.0,
      elements: (json['elements'] as List<dynamic>? ?? const [])
          .map((e) => StudioElement.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
