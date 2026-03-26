import 'package:flutter/material.dart';

import '../logic/planning_engine.dart';
import 'confirm_booking_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.plan});

  final PlanResult plan;

  static IconData _weatherIcon(String condition) {
    switch (condition) {
      case 'Sunny':
        return Icons.wb_sunny;
      case 'Rainy':
        return Icons.water_drop_outlined;
      case 'Cloudy':
        return Icons.cloud_outlined;
      default:
        return Icons.wb_sunny;
    }
  }

  static List<String> _smartEnhancements(PlanResult plan) {
    final list = <String>[];
    if (plan.weatherCondition == 'Rainy') {
      list.add('Add indoor activities');
    }
    if (plan.weatherTemperature > 35) {
      list.add('Avoid afternoon travel');
    }
    if (plan.budget > 30000) {
      list.add('Flexible schedule recommended');
    }
    if (list.length < 2) {
      list.add('Plan morning activities');
    }
    return list.take(3).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final grey = colorScheme.onSurface.withValues(alpha: 0.65);

    return Scaffold(
      appBar: AppBar(
        title: Text('Plan: ${plan.destination}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.onSurface.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${plan.weatherTemperature}°',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            plan.weatherCondition,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: grey,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Icon(
                        _weatherIcon(plan.weatherCondition),
                        size: 32,
                        color: colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    plan.weatherSuggestion,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: grey,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _Section(
              title: 'Smart Enhancements',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _smartEnhancements(plan)
                    .map((text) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            text,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurface.withValues(alpha: 0.8),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 24),
            _Section(
              title: 'Suggested Route',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: plan.route.asMap().entries.map((e) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${e.key + 1}.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(e.value)),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),
            _Section(
              title: 'Top 3 Places',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: plan.topPlaces.map((p) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Icon(Icons.place, size: 18, color: colorScheme.primary),
                        const SizedBox(width: 8),
                        Expanded(child: Text(p)),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),
            _Section(
              title: 'Budget Breakdown',
              child: Column(
                children: plan.budgetBreakdown.entries.map((e) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(e.key),
                        Text(
                          '₹${e.value.toStringAsFixed(0)}',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),
            _Section(
              title: 'You may also like',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: plan.youMayAlsoLike.map((d) {
                  return Chip(label: Text(d));
                }).toList(),
              ),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: () async {
                final confirmedPlan = await Navigator.push<PlanResult?>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ConfirmBookingScreen(plan: plan),
                  ),
                );
                if (confirmedPlan != null) {
                  Navigator.pop<PlanResult>(context, confirmedPlan);
                }
              },
              child: const Text('Confirm & Book'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}
