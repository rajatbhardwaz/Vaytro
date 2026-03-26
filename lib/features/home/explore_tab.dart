import 'package:flutter/material.dart';
import 'package:vaytro/core/widgets/app_card.dart';
import 'package:vaytro/core/widgets/app_screen_wrapper.dart';

class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppScreenWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ExploreSearchBar(theme: theme, colorScheme: colorScheme),
          const SizedBox(height: 20),
          _ExploreSectionTitle(theme: theme, title: 'Categories'),
          const SizedBox(height: 12),
          _ExploreCategories(theme: theme, colorScheme: colorScheme),
          const SizedBox(height: 20),
          _ExploreSectionTitle(theme: theme, title: 'Popular Destinations'),
          const SizedBox(height: 14),
          _PopularDestinationsList(
            theme: theme,
            colorScheme: colorScheme,
          ),
          const SizedBox(height: 20),
          _ExploreSectionTitle(theme: theme, title: 'Recommended For You'),
          const SizedBox(height: 14),
          _RecommendedHorizontalList(
            theme: theme,
            colorScheme: colorScheme,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ExploreSearchBar extends StatelessWidget {
  const _ExploreSearchBar({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            size: 22,
            color: Colors.white.withOpacity(0.6),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Search destinations, tours...',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: Colors.white.withOpacity(0.6),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExploreSectionTitle extends StatelessWidget {
  const _ExploreSectionTitle({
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

class _ExploreCategories extends StatelessWidget {
  const _ExploreCategories({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  static const List<_CategoryItem> _categories = [
    _CategoryItem(icon: Icons.terrain_rounded, label: 'Adventure'),
    _CategoryItem(icon: Icons.account_balance_rounded, label: 'Culture'),
    _CategoryItem(icon: Icons.park_rounded, label: 'Nature'),
    _CategoryItem(icon: Icons.diamond_rounded, label: 'Luxury'),
    _CategoryItem(icon: Icons.savings_rounded, label: 'Budget'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = _categories[index];
          return AppCard(
            onTap: () {},
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  item.icon,
                  size: 20,
                  color: Colors.white.withOpacity(0.9),
                ),
                const SizedBox(width: 8),
                Text(
                  item.label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CategoryItem {
  const _CategoryItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

class _PopularDestinationsList extends StatelessWidget {
  const _PopularDestinationsList({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  static const List<_DestinationItem> _destinations = [
    _DestinationItem(
      title: 'Rajasthan Heritage',
      location: 'India',
      rating: 4.9,
      price: '₹18,999',
    ),
    _DestinationItem(
      title: 'Kerala Backwaters',
      location: 'India',
      rating: 4.8,
      price: '₹12,499',
    ),
    _DestinationItem(
      title: 'Himalayan Trek',
      location: 'Himachal',
      rating: 4.7,
      price: '₹9,999',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        _destinations.length,
        (index) {
          final item = _destinations[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _DestinationCard(
              theme: theme,
              colorScheme: colorScheme,
              item: item,
            ),
          );
        },
      ),
    );
  }
}

class _DestinationItem {
  const _DestinationItem({
    required this.title,
    required this.location,
    required this.rating,
    required this.price,
  });
  final String title;
  final String location;
  final double rating;
  final String price;
}

class _DestinationCard extends StatelessWidget {
  const _DestinationCard({
    required this.theme,
    required this.colorScheme,
    required this.item,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;
  final _DestinationItem item;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () {},
      child: Row(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    fontSize: 16,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: Colors.white.withOpacity(0.6),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      item.location,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.star_rounded,
                      size: 16,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      item.rating.toString(),
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      item.price,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.primary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecommendedHorizontalList extends StatelessWidget {
  const _RecommendedHorizontalList({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        separatorBuilder: (context, index) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          return _RecommendedCard(
            theme: theme,
            colorScheme: colorScheme,
            title: 'Weekend Getaway',
            location: 'Goa',
            price: '₹7,499',
          );
        },
      ),
    );
  }
}

class _RecommendedCard extends StatelessWidget {
  const _RecommendedCard({
    required this.theme,
    required this.colorScheme,
    required this.title,
    required this.location,
    required this.price,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;
  final String title;
  final String location;
  final String price;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () {},
      padding: EdgeInsets.zero,
      child: SizedBox(
        width: 160,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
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
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontSize: 15,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    location,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    price,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.primary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
