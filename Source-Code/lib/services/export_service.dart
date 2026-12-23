import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/studio_models.dart';
import '../widgets/studio_canvas_painter.dart';

enum ExportImageFormat {
  png('PNG', 'png', 'Lossless crisp artwork'),
  jpg('JPG', 'jpg', 'Compact shareable photo');

  final String label;
  final String ext;
  final String subtitle;
  const ExportImageFormat(this.label, this.ext, this.subtitle);
}

class ExportResult {
  final bool success;
  final String message;
  final String? savedPath;

  const ExportResult({
    required this.success,
    required this.message,
    this.savedPath,
  });
}

class ExportService {
  ExportService._();

  /// Renders a design offscreen at high resolution (1080x1080) without guides.
  static Future<Uint8List> renderDesignBytes({
    required List<StudioElement> elements,
    required Color backgroundColor,
    required StudioTemplateType template,
    required double patternScale,
    required double globalRotationDeg,
    required ExportImageFormat format,
    int sizePx = 1080,
  }) async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(
      recorder,
      Rect.fromLTWH(0, 0, sizePx.toDouble(), sizePx.toDouble()),
    );

    final painter = StudioCanvasPainter(
      elements: elements,
      backgroundColor: backgroundColor,
      template: template,
      showGuides: false,
      patternScale: patternScale,
      globalRotationDeg: globalRotationDeg,
    );
    painter.paint(canvas, Size(sizePx.toDouble(), sizePx.toDouble()));

    final picture = recorder.endRecording();
    final uiImage = await picture.toImage(sizePx, sizePx);
    final byteData =
        await uiImage.toByteData(format: ui.ImageByteFormat.rawRgba);
    if (byteData == null) {
      throw Exception('Failed to encode motif image bytes.');
    }

    final rgba = byteData.buffer.asUint8List();
    final decoded = img.Image.fromBytes(
      width: sizePx,
      height: sizePx,
      bytes: rgba.buffer,
      order: img.ChannelOrder.rgba,
    );

    if (format == ExportImageFormat.png) {
      return Uint8List.fromList(img.encodePng(decoded));
    } else {
      return Uint8List.fromList(img.encodeJpg(decoded, quality: 92));
    }
  }

  static String _sanitizeFileName(String title) {
    final cleaned = title
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return cleaned.isEmpty ? 'motifly_design' : cleaned;
  }

  static Future<ExportResult> exportToFile({
    required String title,
    required List<StudioElement> elements,
    required Color backgroundColor,
    required StudioTemplateType template,
    required double patternScale,
    required double globalRotationDeg,
    required ExportImageFormat format,
  }) async {
    try {
      final bytes = await renderDesignBytes(
        elements: elements,
        backgroundColor: backgroundColor,
        template: template,
        patternScale: patternScale,
        globalRotationDeg: globalRotationDeg,
        format: format,
      );

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName =
          '${_sanitizeFileName(title)}_$timestamp.${format.ext}';

      if (kIsWeb) {
        return ExportResult(
          success: true,
          message:
              'Prepared ${format.label} image (${(bytes.length / 1024).toStringAsFixed(0)} KB). Use Share on mobile APK to save directly to device.',
        );
      }

      Directory targetDir;
      if (Platform.isAndroid) {
        final publicDownloads = Directory('/storage/emulated/0/Download');
        if (await publicDownloads.exists()) {
          final motiflyFolder = Directory('${publicDownloads.path}/Motifly');
          if (!await motiflyFolder.exists()) {
            await motiflyFolder.create(recursive: true);
          }
          targetDir = motiflyFolder;
        } else {
          targetDir = (await getExternalStorageDirectory()) ??
              await getApplicationDocumentsDirectory();
        }
      } else {
        targetDir = (await getDownloadsDirectory()) ??
            await getApplicationDocumentsDirectory();
      }

      final file = File('${targetDir.path}/$fileName');
      await file.writeAsBytes(bytes, flush: true);

      return ExportResult(
        success: true,
        savedPath: file.path,
        message: 'Saved ${format.label} to ${file.path}',
      );
    } catch (e) {
      return ExportResult(
        success: false,
        message: 'Could not export ${format.label}: $e',
      );
    }
  }

  static Future<ExportResult> shareDesign({
    required String title,
    required String culture,
    required List<StudioElement> elements,
    required Color backgroundColor,
    required StudioTemplateType template,
    required double patternScale,
    required double globalRotationDeg,
    ExportImageFormat format = ExportImageFormat.png,
  }) async {
    try {
      final bytes = await renderDesignBytes(
        elements: elements,
        backgroundColor: backgroundColor,
        template: template,
        patternScale: patternScale,
        globalRotationDeg: globalRotationDeg,
        format: format,
      );

      final mime = format == ExportImageFormat.png ? 'image/png' : 'image/jpeg';
      final fileName = '${_sanitizeFileName(title)}.${format.ext}';

      if (kIsWeb) {
        final xFile = XFile.fromData(bytes, mimeType: mime, name: fileName);
        await Share.shareXFiles(
          [xFile],
          text:
              'Created "$title" ($culture) using Motifly – Cultural Motif Designer!',
        );
        return const ExportResult(
          success: true,
          message: 'Share sheet opened.',
        );
      }

      final tempDir = await getTemporaryDirectory();
      final tempFile = File('${tempDir.path}/$fileName');
      await tempFile.writeAsBytes(bytes, flush: true);

      await Share.shareXFiles(
        [XFile(tempFile.path, mimeType: mime)],
        text:
            'Created "$title" ($culture) using Motifly – Cultural Motif Designer!',
      );
      return const ExportResult(
        success: true,
        message: 'Design ready to share.',
      );
    } catch (e) {
      return ExportResult(
        success: false,
        message: 'Could not share design: $e',
      );
    }
  }
}
