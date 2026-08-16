import 'dart:math';
import 'package:flutter/material.dart';
import 'package:green_shop/core/values/app_colors.dart';

/// Latar bertekstur kertas kraft — gradasi krem lembut ditambah butiran
/// halus & serat tipis (digambar sekali lewat [CustomPainter], seed
/// tetap supaya polanya konsisten tiap render, bukan acak tiap frame).
class PaperTexture extends StatelessWidget {
  final Widget? child;
  final Color baseColor;
  final Color? altColor;

  const PaperTexture({super.key, this.child, this.baseColor = AppColors.background, this.altColor});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [baseColor, altColor ?? AppColors.backgroundAlt],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const RepaintBoundary(child: CustomPaint(painter: _PaperGrainPainter())),
          if (child != null) child!,
        ],
      ),
    );
  }
}

class _PaperGrainPainter extends CustomPainter {
  const _PaperGrainPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(42);

    final dotPaint = Paint()..color = AppColors.textPrimary.withOpacity(0.035);
    final speckleCount = (size.width * size.height / 1600).clamp(90, 320).toInt();
    for (var i = 0; i < speckleCount; i++) {
      final dx = random.nextDouble() * size.width;
      final dy = random.nextDouble() * size.height;
      final r = random.nextDouble() * 1.1 + 0.3;
      canvas.drawCircle(Offset(dx, dy), r, dotPaint);
    }

    final fiberPaint = Paint()
      ..color = AppColors.primary.withOpacity(0.025)
      ..strokeWidth = 1;
    final fiberCount = (size.height / 60).clamp(10, 30).toInt();
    for (var i = 0; i < fiberCount; i++) {
      final startX = random.nextDouble() * size.width;
      final startY = random.nextDouble() * size.height;
      final length = random.nextDouble() * 36 + 12;
      final angle = random.nextDouble() * pi;
      final end = Offset(startX + cos(angle) * length, startY + sin(angle) * length);
      canvas.drawLine(Offset(startX, startY), end, fiberPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
