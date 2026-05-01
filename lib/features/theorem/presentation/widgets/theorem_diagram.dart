import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class TheoremDiagram extends StatelessWidget {
  final String imageKey;

  const TheoremDiagram({
    super.key,
    required this.imageKey,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.surface, width: 1.2),
      ),
      child: CustomPaint(
        size: const Size(220, 220),
        painter: DiagramPainter(imageKey),
      ),
    );
  }
}

class DiagramPainter extends CustomPainter {
  final String imageKey;

  const DiagramPainter(this.imageKey);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.ink
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    switch (imageKey) {
      case 'triangle_right':
        _drawRightTriangle(canvas, size, paint);
        break;
      case 'triangle_isosceles':
        _drawIsoscelesTriangle(canvas, size, paint);
        break;
      case 'circle_tangent':
        _drawCircleTangent(canvas, size, paint);
        break;
      case 'golden_ratio':
        _drawGoldenRatio(canvas, size, paint);
        break;
      case 'parabola':
        _drawParabola(canvas, size, paint);
        break;
      default:
        _drawRightTriangle(canvas, size, paint);
        break;
    }
  }

  void _drawRightTriangle(Canvas canvas, Size size, Paint paint) {
    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.8)
      ..lineTo(size.width * 0.8, size.height * 0.8)
      ..lineTo(size.width * 0.8, size.height * 0.2)
      ..close();
    canvas.drawPath(path, paint);
  }

  void _drawIsoscelesTriangle(Canvas canvas, Size size, Paint paint) {
    final path = Path()
      ..moveTo(size.width * 0.5, size.height * 0.2)
      ..lineTo(size.width * 0.2, size.height * 0.8)
      ..lineTo(size.width * 0.8, size.height * 0.8)
      ..close();
    canvas.drawPath(path, paint);
  }

  void _drawCircleTangent(Canvas canvas, Size size, Paint paint) {
    final center = Offset(size.width * 0.5, size.height * 0.5);
    final radius = size.width * 0.28;
    canvas.drawCircle(center, radius, paint);
    canvas.drawLine(
      Offset(center.dx + radius, center.dy),
      Offset(size.width * 0.9, center.dy),
      paint,
    );
    canvas.drawLine(
      center,
      Offset(center.dx + radius, center.dy),
      paint,
    );
  }

  void _drawGoldenRatio(Canvas canvas, Size size, Paint paint) {
    final rect = Rect.fromLTWH(
      size.width * 0.2,
      size.height * 0.2,
      size.width * 0.6,
      size.height * 0.6,
    );
    canvas.drawRect(rect, paint);
    final spiral = Path();
    spiral.addArc(rect, 3.14, 3.14 / 1.5);
    canvas.drawPath(spiral, paint);
  }

  void _drawParabola(Canvas canvas, Size size, Paint paint) {
    final path = Path();
    path.moveTo(size.width * 0.2, size.height * 0.8);
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.2,
      size.width * 0.8,
      size.height * 0.8,
    );
    canvas.drawPath(path, paint);
    canvas.drawLine(
      Offset(size.width * 0.2, size.height * 0.8),
      Offset(size.width * 0.8, size.height * 0.8),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant DiagramPainter oldDelegate) {
    return oldDelegate.imageKey != imageKey;
  }
}
