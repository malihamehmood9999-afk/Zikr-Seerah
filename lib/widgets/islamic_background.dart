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
          colors: [
            AppColors.primary,
            AppColors.primaryDark,
          ],
        ),
      ),
      child: child,
    );
  }
}