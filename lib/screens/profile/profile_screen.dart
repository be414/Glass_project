import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../auth/login_screen.dart';
import '../cart/cart_screen.dart';
import '../wishlist/wishlist_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final user = auth.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: context.colors.card,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: context.colors.border),
              ),
              child: Row(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.primaryLight,
                        child: Text(
                          (user?.fullName.isNotEmpty ?? false)
                              ? user!.fullName[0].toUpperCase()
                              : 'V',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: CircleAvatar(
                          radius: 9,
                          backgroundColor: AppColors.primary,
                          child: const Icon(
                            Icons.check,
                            size: 11,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.fullName ?? 'Guest',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user?.email ?? '',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight.withValues(
                              alpha: 0.5,
                            ),
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: const Text(
                            'Premium Member',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _SectionLabel('ACCOUNT'),
            _SettingsTile(
              icon: Icons.person_outline,
              iconColor: AppColors.primary,
              label: 'Edit Profile',
              onTap: () => _showEditProfileSheet(context),
            ),
            _SettingsTile(
              icon: Icons.receipt_long_outlined,
              iconColor: AppColors.primary,
              label: 'My Orders',
              onTap: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const CartScreen())),
            ),
            _SettingsTile(
              icon: Icons.favorite_border,
              iconColor: AppColors.danger,
              label: 'Wishlist',
              onTap: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const WishlistScreen())),
            ),
            const SizedBox(height: AppSpacing.lg),
            _SectionLabel('PREFERENCES'),
            _SettingsTile(
              icon: Icons.notifications_none,
              iconColor: context.colors.textSecondary,
              label: 'Notifications',
              onTap: () {},
            ),
            _SettingsTile(
              icon: Icons.language,
              iconColor: context.colors.textSecondary,
              label: 'Language',
              subtitle: 'English (US)',
              onTap: () => _showLanguagePicker(context),
            ),
            _SettingsTile(
              icon: Icons.dark_mode_outlined,
              iconColor: context.colors.textSecondary,
              label: 'Dark Mode',
              trailing: Switch(
                value: themeProvider.isDarkMode,
                activeThumbColor: AppColors.primary,
                onChanged: (v) => themeProvider.toggleDarkMode(v),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _SectionLabel('SUPPORT'),
            _SettingsTile(
              icon: Icons.info_outline,
              iconColor: context.colors.textSecondary,
              label: 'About Vision Glasses',
              onTap: () => _showAbout(context),
            ),
            _SettingsTile(
              icon: Icons.help_outline,
              iconColor: context.colors.textSecondary,
              label: 'Help & Support',
              onTap: () {},
            ),
            const SizedBox(height: AppSpacing.lg),
            OutlineButton(
              label: 'Logout',
              icon: Icons.logout,
              onPressed: () => _confirmLogout(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            Center(
              child: Text(
                'Version 1.0.0',
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<AuthProvider>().logout();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: AppColors.danger),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditProfileSheet(BuildContext context) {
    final auth = context.read<AuthProvider>();
    final nameController = TextEditingController(
      text: auth.currentUser?.fullName ?? '',
    );
    final phoneController = TextEditingController(
      text: auth.currentUser?.phone ?? '',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          top: AppSpacing.lg,
          bottom: MediaQuery.of(sheetContext).viewInsets.bottom + AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Edit Profile',
              style: Theme.of(sheetContext).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(labelText: 'Phone Number'),
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              label: 'Save Changes',
              onPressed: () {
                auth.updateProfile(
                  fullName: nameController.text,
                  phone: phoneController.text,
                );
                Navigator.of(sheetContext).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children:
              ['English (US)', 'Arabic (AR)', 'French (FR)', 'Spanish (ES)']
                  .map(
                    (lang) => ListTile(
                      title: Text(lang),
                      onTap: () => Navigator.of(sheetContext).pop(),
                    ),
                  )
                  .toList(),
        ),
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Vision Glasses',
      applicationVersion: '1.0.0',
      applicationLegalese: 'Find your perfect pair, anywhere.',
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm, top: AppSpacing.sm),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: context.colors.border),
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          radius: 18,
          backgroundColor: iconColor.withValues(alpha: 0.12),
          child: Icon(icon, size: 18, color: iconColor),
        ),
        title: Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: subtitle != null ? Text(subtitle!) : null,
        trailing: trailing ?? const Icon(Icons.chevron_right),
      ),
    );
  }
}
