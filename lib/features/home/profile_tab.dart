import 'package:flutter/material.dart';
import 'package:vaytro/core/widgets/app_card.dart';
import 'package:vaytro/core/widgets/app_screen_wrapper.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppScreenWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProfileHeader(theme: theme, colorScheme: colorScheme),
          const SizedBox(height: 20),
          _QuickStatsRow(theme: theme, colorScheme: colorScheme),
          const SizedBox(height: 20),
          _ProfileSectionTitle(theme: theme, title: 'Settings'),
          const SizedBox(height: 12),
          _SettingsSection(theme: theme, colorScheme: colorScheme),
          const SizedBox(height: 20),
          _LogoutButton(theme: theme, colorScheme: colorScheme),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.person_rounded,
            size: 32,
            color: colorScheme.primary,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Travel Explorer',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'explorer@vaytro.com',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.65),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickStatsRow extends StatelessWidget {
  const _QuickStatsRow({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _StatItem(
            theme: theme,
            colorScheme: colorScheme,
            value: '12',
            label: 'Trips',
          ),
          _StatItem(
            theme: theme,
            colorScheme: colorScheme,
            value: '5',
            label: 'Countries',
          ),
          _StatItem(
            theme: theme,
            colorScheme: colorScheme,
            value: '8',
            label: 'Saved',
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.theme,
    required this.colorScheme,
    required this.value,
    required this.label,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: colorScheme.primary,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: Colors.white.withOpacity(0.6),
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

class _ProfileSectionTitle extends StatelessWidget {
  const _ProfileSectionTitle({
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

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  static const List<_SettingItem> _items = [
    _SettingItem(icon: Icons.person_outline_rounded, label: 'Account'),
    _SettingItem(icon: Icons.notifications_outlined, label: 'Notifications'),
    _SettingItem(icon: Icons.palette_outlined, label: 'Theme'),
    _SettingItem(icon: Icons.lock_outline_rounded, label: 'Privacy'),
    _SettingItem(icon: Icons.help_outline_rounded, label: 'Help'),
  ];

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: List.generate(
          _items.length * 2 - 1,
          (index) {
            if (index.isOdd) {
              return Divider(
                height: 1,
                indent: 48,
                color: Colors.white.withOpacity(0.08),
              );
            }
            final item = _items[index ~/ 2];
            return _SettingsTile(
              theme: theme,
              colorScheme: colorScheme,
              icon: item.icon,
              label: item.label,
            );
          },
        ),
      ),
    );
  }
}

class _SettingItem {
  const _SettingItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.theme,
    required this.colorScheme,
    required this.icon,
    required this.label,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(
                icon,
                size: 22,
                color: Colors.white.withOpacity(0.7),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 15,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 22,
                color: Colors.white.withOpacity(0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  const _LogoutButton({
    required this.theme,
    required this.colorScheme,
  });

  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.error,
          side: BorderSide(color: colorScheme.error.withValues(alpha: 0.5)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout_rounded, size: 20, color: colorScheme.error),
            const SizedBox(width: 10),
            Text(
              'Log out',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.error,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
