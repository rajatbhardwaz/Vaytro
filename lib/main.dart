import 'package:flutter/material.dart';
import 'package:vaytro/core/theme/app_colors.dart';
import 'package:vaytro/core/theme/app_theme.dart';
import 'package:vaytro/features/home/main_navigation_screen.dart';

void main() {
  runApp(const VaytroApp());
}

class VaytroApp extends StatelessWidget {
  const VaytroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VAYTRO',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _isLightPhase = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _isLightPhase = true;
      });
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor =
        _isLightPhase ? AppColors.lightBackground : AppColors.darkBackground;
    final textColor = _isLightPhase
        ? AppColors.primaryRed
        : AppColors.darkPrimaryText;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      color: backgroundColor,
      child: Center(
        child: Text(
          "VAYTRO",
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
    );
  }
}