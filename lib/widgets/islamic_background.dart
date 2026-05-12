import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class IslamicBackground extends StatelessWidget {
  final Widget child;
  const IslamicBackground({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.cream, AppColors.cream.withOpacity(0.95)],
        ),
      ),
      child: CustomPaint(
        painter: IslamicPatternPainter(),
        child: child,
      ),
    );
  }
}

class IslamicPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.gold.withOpacity(0.03)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (double i = 0; i < size.width; i += 40) {
      for (double j = 0; j < size.height; j += 40) {
        canvas.drawCircle(Offset(i, j), 8, paint);
        canvas.drawRect(Rect.fromCenter(center: Offset(i, j), width: 12, height: 12), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}