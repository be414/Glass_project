import 'package:flutter/material.dart';

/// Draws a simple, stylised pair of glasses using vector shapes.
/// Used in place of product photography so the app has no dependency
/// on external image assets - the frame color is fully parametric.
class GlassesPainter extends CustomPainter {
  final Color frameColor;
  final bool isSunglasses;
  final Color lensColor;

  GlassesPainter({
    required this.frameColor,
    this.isSunglasses = false,
    Color? lensColor,
  }) : lensColor =
           lensColor ??
           (isSunglasses
               ? frameColor.withValues(alpha: 0.55)
               : Colors.white.withValues(alpha: 0.35));

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w / 2, h / 2);

    final framePaint = Paint()
      ..color = frameColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = h * 0.06
      ..strokeCap = StrokeCap.round;

    final lensPaint = Paint()
      ..color = lensColor
      ..style = PaintingStyle.fill;

    final lensWidth = w * 0.34;
    final lensHeight = h * 0.42;
    final gap = w * 0.09;

    final leftCenter = Offset(center.dx - lensWidth / 2 - gap / 2, center.dy);
    final rightCenter = Offset(center.dx + lensWidth / 2 + gap / 2, center.dy);

    final leftRect = Rect.fromCenter(
      center: leftCenter,
      width: lensWidth,
      height: lensHeight,
    );
    final rightRect = Rect.fromCenter(
      center: rightCenter,
      width: lensWidth,
      height: lensHeight,
    );
    final leftRRect = RRect.fromRectAndRadius(
      leftRect,
      Radius.circular(lensHeight * 0.3),
    );
    final rightRRect = RRect.fromRectAndRadius(
      rightRect,
      Radius.circular(lensHeight * 0.3),
    );

    // Lenses (fill then stroke outline)
    canvas.drawRRect(leftRRect, lensPaint);
    canvas.drawRRect(rightRRect, lensPaint);
    canvas.drawRRect(leftRRect, framePaint);
    canvas.drawRRect(rightRRect, framePaint);

    // Bridge
    final bridgeStart = Offset(leftRect.right, center.dy - lensHeight * 0.12);
    final bridgeEnd = Offset(rightRect.left, center.dy - lensHeight * 0.12);
    canvas.drawLine(bridgeStart, bridgeEnd, framePaint);

    // Temple arms
    final leftArmStart = Offset(leftRect.left, center.dy - lensHeight * 0.05);
    final leftArmEnd = Offset(
      leftRect.left - w * 0.12,
      center.dy - lensHeight * 0.28,
    );
    canvas.drawLine(leftArmStart, leftArmEnd, framePaint);

    final rightArmStart = Offset(
      rightRect.right,
      center.dy - lensHeight * 0.05,
    );
    final rightArmEnd = Offset(
      rightRect.right + w * 0.12,
      center.dy - lensHeight * 0.28,
    );
    canvas.drawLine(rightArmStart, rightArmEnd, framePaint);
  }

  @override
  bool shouldRepaint(covariant GlassesPainter oldDelegate) {
    return oldDelegate.frameColor != frameColor ||
        oldDelegate.isSunglasses != isSunglasses ||
        oldDelegate.lensColor != lensColor;
  }
}

/// Convenience widget that wraps [GlassesPainter] in a sized box with
/// a soft background, ready to drop into product cards or banners.
class GlassesArt extends StatelessWidget {
  final Color frameColor;
  final bool isSunglasses;
  final double? width;
  final double? height;
  final Color? background;

  const GlassesArt({
    super.key,
    required this.frameColor,
    this.isSunglasses = false,
    this.width,
    this.height,
    this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: background ?? frameColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: CustomPaint(
        painter: GlassesPainter(
          frameColor: frameColor,
          isSunglasses: isSunglasses,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}
