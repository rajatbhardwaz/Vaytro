import 'package:flutter/material.dart';
import 'package:vaytro/core/theme/app_colors.dart';

/// Global layout constants for consistent density across the app.
abstract class AppLayout {
  static const double horizontalPadding = 14;
  static const double verticalPadding = 20;
  static const double sectionSpacing = 20;
  static const double itemSpacing = 12;
  static const double cardRadius = 22;
  static const double cardPadding = 16;
}

/// Reusable screen wrapper applying default padding, background, and optional AppBar.
class AppScreenWrapper extends StatelessWidget {
  const AppScreenWrapper({
    super.key,
    required this.child,
    this.title,
    this.appBar,
  });

  final Widget child;
  final String? title;
  final PreferredSizeWidget? appBar;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor =
        isDark ? AppColors.darkBackground : AppColors.lightBackground;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: appBar ??
          (title != null
              ? AppBar(
                  title: Text(
                    title!,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                  ),
                  elevation: 0,
                )
              : null),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppLayout.horizontalPadding,
              vertical: AppLayout.verticalPadding,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
