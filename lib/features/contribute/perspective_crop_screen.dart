// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

import 'dart:math' as math;
import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:image/image.dart' as img;

import '../../core/theme/theme.dart';
import '../../core/widgets/widgets.dart';

class _RectifyArgs {
  final Uint8List imageBytes;
  final double tlX, tlY;
  final double trX, trY;
  final double blX, blY;
  final double brX, brY;

  const _RectifyArgs({
    required this.imageBytes,
    required this.tlX,
    required this.tlY,
    required this.trX,
    required this.trY,
    required this.blX,
    required this.blY,
    required this.brX,
    required this.brY,
  });
}

Uint8List? _rectifyImageIsolate(_RectifyArgs args) {
  final decoded = img.decodeImage(args.imageBytes);
  if (decoded == null) return null;

  final src = img.bakeOrientation(decoded);
  final double w = src.width.toDouble();
  final double h = src.height.toDouble();

  final tl = img.Point(
    (args.tlX * w).clamp(0, w - 1),
    (args.tlY * h).clamp(0, h - 1),
  );
  final tr = img.Point(
    (args.trX * w).clamp(0, w - 1),
    (args.trY * h).clamp(0, h - 1),
  );
  final bl = img.Point(
    (args.blX * w).clamp(0, w - 1),
    (args.blY * h).clamp(0, h - 1),
  );
  final br = img.Point(
    (args.brX * w).clamp(0, w - 1),
    (args.brY * h).clamp(0, h - 1),
  );

  double dist(img.Point a, img.Point b) {
    final dx = a.x - b.x;
    final dy = a.y - b.y;
    return math.sqrt(dx * dx + dy * dy);
  }

  final int rawOutW = math.max(dist(tl, tr), dist(bl, br)).round();
  final int rawOutH = math.max(dist(tl, bl), dist(tr, br)).round();
  final int maxOut = math.max(rawOutW, rawOutH);
  final double scale = maxOut > 1280 ? 1280.0 / maxOut : 1.0;

  final int outW = (rawOutW * scale).round().clamp(2, 1280);
  final int outH = (rawOutH * scale).round().clamp(2, 1280);

  final dest = img.Image(width: outW, height: outH);
  img.copyRectify(
    src,
    topLeft: tl,
    topRight: tr,
    bottomLeft: bl,
    bottomRight: br,
    interpolation: img.Interpolation.nearest,
    toImage: dest,
  );

  return Uint8List.fromList(img.encodeJpg(dest, quality: 82));
}

class PerspectiveCropResult {
  final Uint8List bytes;
  final List<Offset> corners;

  const PerspectiveCropResult({
    required this.bytes,
    required this.corners,
  });
}

class PerspectiveCropScreen extends StatefulWidget {
  final Uint8List rawImageBytes;
  final int imageWidth;
  final int imageHeight;
  final List<Offset>? initialCorners;

  const PerspectiveCropScreen({
    super.key,
    required this.rawImageBytes,
    required this.imageWidth,
    required this.imageHeight,
    this.initialCorners,
  });

  @override
  State<PerspectiveCropScreen> createState() => _PerspectiveCropScreenState();
}

class _PerspectiveCropScreenState extends State<PerspectiveCropScreen> {
  static const int _minOffWidth = 640;
  static const int _minOffHeight = 160;

  bool _isProcessing = false;

  // 4 vertici normalizzati (0..1): TL, TR, BL, BR
  late List<Offset> _corners;
  int? _activeCornerIndex;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialCorners;
    if (initial != null && initial.length == 4) {
      _corners = List<Offset>.from(initial);
    } else {
      _resetCorners();
    }
  }

  void _resetCorners() {
    _corners = [
      const Offset(0.0, 0.0),
      const Offset(1.0, 0.0),
      const Offset(0.0, 1.0),
      const Offset(1.0, 1.0),
    ];
  }

  Rect _computeImageRect(Size areaSize, int imgW, int imgH) {
    final double imgAspect = imgW / imgH;
    final double areaAspect = areaSize.width / areaSize.height;

    double drawW;
    double drawH;
    if (imgAspect > areaAspect) {
      drawW = areaSize.width;
      drawH = drawW / imgAspect;
    } else {
      drawH = areaSize.height;
      drawW = drawH * imgAspect;
    }
    final double left = (areaSize.width - drawW) / 2;
    final double top = (areaSize.height - drawH) / 2;
    return Rect.fromLTWH(left, top, drawW, drawH);
  }

  Offset _toWidgetOffset(Offset normalized, Rect imageRect) {
    return Offset(
      imageRect.left + normalized.dx * imageRect.width,
      imageRect.top + normalized.dy * imageRect.height,
    );
  }

  void _onPanStart(DragStartDetails details, Rect imageRect) {
    final pos = details.localPosition;
    int? closestIdx;
    double minDist = 48.0;

    for (int i = 0; i < 4; i++) {
      final pt = _toWidgetOffset(_corners[i], imageRect);
      final d = (pt - pos).distance;
      if (d < minDist) {
        minDist = d;
        closestIdx = i;
      }
    }
    setState(() => _activeCornerIndex = closestIdx);
  }

  void _onPanUpdate(DragUpdateDetails details, Rect imageRect) {
    final idx = _activeCornerIndex;
    if (idx == null || imageRect.width <= 0 || imageRect.height <= 0) return;

    final pos = details.localPosition;
    double nx = ((pos.dx - imageRect.left) / imageRect.width).clamp(0.0, 1.0);
    double ny = ((pos.dy - imageRect.top) / imageRect.height).clamp(0.0, 1.0);

    final bool enforceMin =
        widget.imageWidth >= _minOffWidth &&
        widget.imageHeight >= _minOffHeight;
    final double minDx = enforceMin
        ? (_minOffWidth / widget.imageWidth).clamp(0.0, 0.95)
        : 0.05;
    final double minDy = enforceMin
        ? (_minOffHeight / widget.imageHeight).clamp(0.0, 0.95)
        : 0.05;

    switch (idx) {
      case 0: // Top-Left
        final maxX = (_corners[1].dx - minDx).clamp(0.0, 1.0);
        final maxY = (_corners[2].dy - minDy).clamp(0.0, 1.0);
        nx = nx.clamp(0.0, maxX);
        ny = ny.clamp(0.0, maxY);
      case 1: // Top-Right
        final minX = (_corners[0].dx + minDx).clamp(0.0, 1.0);
        final maxY = (_corners[3].dy - minDy).clamp(0.0, 1.0);
        nx = nx.clamp(minX, 1.0);
        ny = ny.clamp(0.0, maxY);
      case 2: // Bottom-Left
        final maxX = (_corners[3].dx - minDx).clamp(0.0, 1.0);
        final minY = (_corners[0].dy + minDy).clamp(0.0, 1.0);
        nx = nx.clamp(0.0, maxX);
        ny = ny.clamp(minY, 1.0);
      case 3: // Bottom-Right
        final minX = (_corners[2].dx + minDx).clamp(0.0, 1.0);
        final minY = (_corners[1].dy + minDy).clamp(0.0, 1.0);
        nx = nx.clamp(minX, 1.0);
        ny = ny.clamp(minY, 1.0);
    }

    if (nx != _corners[idx].dx || ny != _corners[idx].dy) {
      setState(() {
        _corners[idx] = Offset(nx, ny);
      });
    }
  }

  void _onPanEnd(DragEndDetails _) {
    setState(() => _activeCornerIndex = null);
  }

  Future<void> _confirmCrop() async {
    if (_isProcessing) return;

    setState(() => _isProcessing = true);
    try {
      final cropped = await compute(
        _rectifyImageIsolate,
        _RectifyArgs(
          imageBytes: widget.rawImageBytes,
          tlX: _corners[0].dx,
          tlY: _corners[0].dy,
          trX: _corners[1].dx,
          trY: _corners[1].dy,
          blX: _corners[2].dx,
          blY: _corners[2].dy,
          brX: _corners[3].dx,
          brY: _corners[3].dy,
        ),
      );
      if (!mounted) return;
      if (cropped == null) {
        setState(() => _isProcessing = false);
        return;
      }
      Navigator.pop(
        context,
        PerspectiveCropResult(
          bytes: cropped,
          corners: List<Offset>.from(_corners),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: _isProcessing ? null : () => Navigator.pop(context),
        ),
        title: Text(
          "contribute.crop.title".tr(),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _isProcessing ? null : () => setState(_resetCorners),
            child: Text(
              "contribute.crop.reset".tr(),
              style: TextStyle(
                color: colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final areaSize = constraints.biggest;
                  final imageRect = _computeImageRect(
                    areaSize,
                    widget.imageWidth,
                    widget.imageHeight,
                  );
                  final widgetCorners = _corners
                      .map((c) => _toWidgetOffset(c, imageRect))
                      .toList();

                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onPanStart: (d) => _onPanStart(d, imageRect),
                    onPanUpdate: (d) => _onPanUpdate(d, imageRect),
                    onPanEnd: _onPanEnd,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Positioned.fromRect(
                          rect: imageRect,
                          child: Image.memory(
                            widget.rawImageBytes,
                            fit: BoxFit.fill,
                            gaplessPlayback: true,
                          ),
                        ),
                        CustomPaint(
                          size: areaSize,
                          painter: _QuadCropPainter(
                            corners: widgetCorners,
                            activeCornerIndex: _activeCornerIndex,
                            primaryColor: colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              color: Colors.black,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "contribute.crop.hint".tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.78),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: AppPrimaryButton(
                      onPressed: _isProcessing ? null : _confirmCrop,
                      isLoading: _isProcessing,
                      label: "contribute.crop.confirm".tr(),
                      fullWidth: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuadCropPainter extends CustomPainter {
  final List<Offset> corners; // [TL, TR, BL, BR]
  final int? activeCornerIndex;
  final Color primaryColor;

  _QuadCropPainter({
    required this.corners,
    required this.activeCornerIndex,
    required this.primaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (corners.length != 4) return;
    final tl = corners[0];
    final tr = corners[1];
    final bl = corners[2];
    final br = corners[3];

    final quadPath = Path()
      ..moveTo(tl.dx, tl.dy)
      ..lineTo(tr.dx, tr.dy)
      ..lineTo(br.dx, br.dy)
      ..lineTo(bl.dx, bl.dy)
      ..close();

    final fullPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final scrimPath = Path.combine(
      PathOperation.difference,
      fullPath,
      quadPath,
    );

    canvas.drawPath(
      scrimPath,
      Paint()..color = Colors.black.withValues(alpha: 0.58),
    );

    // Griglia 3x3 prospettica per facilitare il raddrizzamento delle righe
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.28)
      ..strokeWidth = 1.0;

    for (int i = 1; i <= 2; i++) {
      final t = i / 3.0;
      final topPt = Offset.lerp(tl, tr, t)!;
      final bottomPt = Offset.lerp(bl, br, t)!;
      canvas.drawLine(topPt, bottomPt, gridPaint);

      final leftPt = Offset.lerp(tl, bl, t)!;
      final rightPt = Offset.lerp(tr, br, t)!;
      canvas.drawLine(leftPt, rightPt, gridPaint);
    }

    // Bordo del quadrilatero
    canvas.drawPath(
      quadPath,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );

    // 4 maniglie circolari
    for (int i = 0; i < 4; i++) {
      final c = corners[i];
      final bool isActive = i == activeCornerIndex;
      final double radius = isActive ? 14.0 : 11.0;

      canvas.drawCircle(
        c,
        radius,
        Paint()..color = primaryColor,
      );
      canvas.drawCircle(
        c,
        radius,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _QuadCropPainter oldDelegate) {
    return oldDelegate.corners != corners ||
        oldDelegate.activeCornerIndex != activeCornerIndex ||
        oldDelegate.primaryColor != primaryColor;
  }
}
