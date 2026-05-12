import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'auth_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // 3 seconds baad Auth screen pe jayega
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const AuthScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,  // Dark Green Background
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo / Icon
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: AppColors.gold.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.mosque,
                size: 80,
                color: AppColors.gold,
              ),
            ),
            const SizedBox(height: 30),

            // App Name
            const Text(
              '🕌 Zikr & Seerah',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.gold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 15),

            // Arabic Text
            const Text(
              'ٱلسَّلَامُ عَلَيْكُمْ',
              style: TextStyle(
                fontSize: 20,
                fontFamily: 'serif',
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 10),

            const Text(
              'Assalamualaikum',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 50),

            // Loading Indicator
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.gold),
              backgroundColor: Colors.white24,
            ),
          ],
        ),
      ),
    );
  }
}