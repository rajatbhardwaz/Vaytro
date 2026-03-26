import 'package:flutter/material.dart';
import 'package:vaytro/core/theme/app_colors.dart';
import 'package:vaytro/core/widgets/app_screen_wrapper.dart';
import 'package:vaytro/features/planning/logic/planning_engine.dart';
import 'package:vaytro/features/planning/presentation/planning_screen.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  PlanResult? _activeTrip;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    return AppScreenWrapper(
      title: 'VAYTRO',
      child: FadeTransition(
        opacity: fadeAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeaderSection(
              theme: theme,
              colorScheme: colorScheme,
            ),
            const SizedBox(height: 20),
            _QuickActionsRow(
                    theme: theme,
                    colorScheme: colorScheme,
                    onStartPlanning: () async {
                      final confirmedPlan = await Navigator.push<PlanResult?>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PlanningScreen(),
                        ),
                      );
                      if (!mounted) return;
                      if (confirmedPlan != null) {
                        setState(() {
                          _activeTrip = confirmedPlan;
                        });
                      }
                    },
                    onExploreTours: () {
                      // Placeholder tap handler for now.
                    },
                  ),
                  const SizedBox(height: 20),
                  _ActiveTripCard(plan: _activeTrip),
                  const SizedBox(height: 20),
                  _InspirationSection(theme: theme, colorScheme: colorScheme),
                  const SizedBox(height: 20),
            _RecentActivitySection(theme: theme, colorScheme: colorScheme),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _ActiveTripCard extends StatelessWidget {
  const _ActiveTripCard({required this.plan});

  final PlanResult? plan;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = Colors.black;
    final primaryText = Colors.white;
    final secondaryText = Colors.white.withOpacity(0.6);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white.withOpacity(isDark ? 0.06 : 0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Active Trip',
            style: theme.textTheme.labelLarge?.copyWith(
              color: secondaryText,
            ),
          ),
          const SizedBox(height: 8),
          if (plan == null) ...[
            Text(
              'No active trips yet.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: secondaryText,
              ),
            ),
          ] else ...[
            Text(
              plan!.destination,
              style: theme.textTheme.titleMedium?.copyWith(
                color: primaryText,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '12 days left',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: primaryText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Current weather: ${plan!.weatherTemperature}°C • ${plan!.weatherCondition}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: secondaryText,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final totalWidth = constraints.maxWidth;
                  final progressWidth = totalWidth * 0.35;
                  return Stack(
                    children: [
                      Container(
                        height: 6,
                        width: totalWidth,
                        color: secondaryText.withValues(alpha: 0.1),
                      ),
                      Container(
                        height: 6,
                        width: progressWidth,
                        color: secondaryText.withValues(alpha: 0.35),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    final primaryText = Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black;
    final secondaryText =
        colorScheme.onSurface.withValues(alpha: 0.65);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Evening, Rajat',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: primaryText,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Plan something extraordinary.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: secondaryText,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colorScheme.surface,
            border: Border.all(
              color: colorScheme.onSurface.withValues(alpha: 0.08),
            ),
          ),
          child: Icon(
            Icons.person_outline,
            size: 20,
            color: colorScheme.onSurface.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }
}

class _QuickActionsRow extends StatelessWidget {
  const _QuickActionsRow({
    required this.theme,
    required this.colorScheme,
    required this.onStartPlanning,
    required this.onExploreTours,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;
  final VoidCallback onStartPlanning;
  final VoidCallback onExploreTours;

  @override
  Widget build(BuildContext context) {
    final cardColor = Colors.black;
    final secondaryText = Colors.white.withOpacity(0.6);

    Widget buildCard({
      required String title,
      required String subtitle,
      required VoidCallback onTap,
      bool showArrow = false,
    }) {
      return _TapScale(
        onTap: onTap,
        child: Container(
          height: 120,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(22),
            border: Border(
              left: const BorderSide(
                color: AppColors.primaryRed,
                width: 2,
              ),
              top: BorderSide(
                color: Colors.white.withOpacity(0.05),
              ),
              right: BorderSide(
                color: Colors.white.withOpacity(0.05),
              ),
              bottom: BorderSide(
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: secondaryText,
                  height: 1.4,
                ),
              ),
              if (showArrow)
                Align(
                  alignment: Alignment.bottomRight,
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: secondaryText,
                  ),
                ),
            ],
          ),
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          child: buildCard(
            title: 'Start Planning',
            subtitle: 'Create a new smart itinerary.',
            onTap: onStartPlanning,
            showArrow: true,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: buildCard(
            title: 'Explore Tours',
            subtitle: 'Browse curated experiences.',
            onTap: onExploreTours,
          ),
        ),
      ],
    );
  }
}

class _InspirationSection extends StatelessWidget {
  const _InspirationSection({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  static const _items = [
    ('Jaipur', 'Heritage forts & bazaars'),
    ('Goa', 'Coastal escapes & cafes'),
    ('Kerala', 'Backwaters & greenery'),
    ('Leh', 'Mountain passes & silence'),
  ];

  @override
  Widget build(BuildContext context) {
    final cardColor = Colors.black;
    final placeholderColor =
        colorScheme.onSurface.withValues(alpha: 0.08);
    final secondaryText = Colors.white.withOpacity(0.6);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recommended For You',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 210,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final item = _items[index];
              return _TapScale(
                onTap: () {},
                child: Container(
                  width: 180,
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.05),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 110,
                        decoration: BoxDecoration(
                          color: placeholderColor,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(22),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.$1,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                letterSpacing: 0.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.$2,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: secondaryText,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _RecentActivitySection extends StatelessWidget {
  const _RecentActivitySection({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  static const _items = [
    'Goa coastal escape',
    'Jaipur heritage weekend',
    'Himachal road trip',
  ];

  @override
  Widget build(BuildContext context) {
    final cardColor = Colors.black;
    final secondaryText = Colors.white.withOpacity(0.6);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activity',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Column(
          children: _items
              .map(
                (title) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _TapScale(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.05),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.flight_takeoff_outlined,
                            size: 18,
                            color: secondaryText,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              title,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _TapScale extends StatefulWidget {
  const _TapScale({
    required this.child,
    this.onTap,
  });

  final Widget child;
  final VoidCallback? onTap;

  @override
  State<_TapScale> createState() => _TapScaleState();
}

class _TapScaleState extends State<_TapScale> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() {
      _pressed = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

