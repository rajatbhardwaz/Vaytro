import 'package:flutter/material.dart';
import 'package:vaytro/core/widgets/app_card.dart';
import 'package:vaytro/core/widgets/app_screen_wrapper.dart';

class TripsTab extends StatelessWidget {
  const TripsTab({super.key, this.showEmptyState = false});

  final bool showEmptyState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppScreenWrapper(
      child: showEmptyState
          ? _TripsEmptyState(theme: theme, colorScheme: colorScheme)
          : _TripsContent(theme: theme, colorScheme: colorScheme),
    );
  }
}

class _TripsContent extends StatelessWidget {
  const _TripsContent({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TripsSectionTitle(theme: theme, title: 'Upcoming Trips'),
        const SizedBox(height: 14),
        _UpcomingTripCard(theme: theme, colorScheme: colorScheme),
        const SizedBox(height: 20),
        _TripsSectionTitle(theme: theme, title: 'Past Trips'),
        const SizedBox(height: 14),
        _PastTripCard(
          theme: theme,
          colorScheme: colorScheme,
          destination: 'Rajasthan Heritage',
          date: 'Dec 2024',
          status: 'Completed',
        ),
        const SizedBox(height: 12),
        _PastTripCard(
          theme: theme,
          colorScheme: colorScheme,
          destination: 'Kerala Backwaters',
          date: 'Nov 2024',
          status: 'Completed',
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _TripsSectionTitle extends StatelessWidget {
  const _TripsSectionTitle({
    required this.theme,
    required this.title,
  });

  final ThemeData theme;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 18,
      ),
    );
  }
}

class _UpcomingTripCard extends StatelessWidget {
  const _UpcomingTripCard({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.flight_rounded,
                  color: colorScheme.primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rajasthan Heritage Tour',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Jan 15 – Jan 22, 2025',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              '14 days to go',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.primary,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PastTripCard extends StatelessWidget {
  const _PastTripCard({
    required this.theme,
    required this.colorScheme,
    required this.destination,
    required this.date,
    required this.status,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;
  final String destination;
  final String date;
  final String status;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () {},
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.map_rounded,
              color: colorScheme.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  destination,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              status,
              style: theme.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.primary,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TripsEmptyState extends StatelessWidget {
  const _TripsEmptyState({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 32),
        Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            color: colorScheme.onSurface.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Icon(
            Icons.luggage_rounded,
            size: 64,
            color: colorScheme.onSurface.withValues(alpha: 0.25),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'No trips yet',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Start planning your first adventure and it will show up here.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurface.withValues(alpha: 0.65),
            fontSize: 14,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.primary,
              foregroundColor: colorScheme.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
            ),
            child: Text(
              'Start Planning',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
