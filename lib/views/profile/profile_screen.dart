import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../providers/user_provider.dart';

/// Profile Screen - User Settings and Profile Management
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfile = ref.watch(userProfileProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                floating: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                title: Text(
                  'Profile',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: () {
                      _showLogoutDialog(context);
                    },
                  ),
                ],
              ),
              
              // Profile Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Avatar
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              AppTheme.accentGreen,
                              AppTheme.accentGreen.withOpacity(0.7),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.accentGreen.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            userProfile.username[0].toUpperCase(),
                            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                  color: AppTheme.darkBackground,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Username
                      Text(
                        userProfile.username,
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: 8),
                      
                      // Email
                      Text(
                        userProfile.email,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Subscription Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppTheme.accentGreen,
                              AppTheme.accentGreen.withOpacity(0.7),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star,
                              color: AppTheme.darkBackground,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${userProfile.subscriptionPlan} Member',
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                    color: AppTheme.darkBackground,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Settings Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Settings',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      
                      // Language Setting
                      _SettingCard(
                        icon: Icons.language,
                        title: 'Language',
                        subtitle: userProfile.language,
                        onTap: () => _showLanguageDialog(context, ref, userProfile.language),
                      ),
                      const SizedBox(height: 12),
                      
                      // Dark Mode Toggle
                      _SettingCard(
                        icon: Icons.dark_mode,
                        title: 'Dark Mode',
                        subtitle: userProfile.darkModeEnabled ? 'Enabled' : 'Disabled',
                        trailing: Switch(
                          value: userProfile.darkModeEnabled,
                          onChanged: (_) {
                            ref.read(userProfileProvider.notifier).toggleDarkMode();
                          },
                          activeColor: AppTheme.accentGreen,
                        ),
                        onTap: null,
                      ),
                      const SizedBox(height: 12),
                      
                      // Notifications Toggle
                      _SettingCard(
                        icon: Icons.notifications,
                        title: 'Notifications',
                        subtitle: userProfile.notificationsEnabled ? 'Enabled' : 'Disabled',
                        trailing: Switch(
                          value: userProfile.notificationsEnabled,
                          onChanged: (_) {
                            ref.read(userProfileProvider.notifier).toggleNotifications();
                          },
                          activeColor: AppTheme.accentGreen,
                        ),
                        onTap: null,
                      ),
                    ],
                  ),
                ),
              ),
              
              // Account Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Account',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      
                      _SettingCard(
                        icon: Icons.card_membership,
                        title: 'Subscription',
                        subtitle: 'Manage your subscription',
                        onTap: () {
                          _showSubscriptionDialog(context, userProfile.subscriptionExpiry);
                        },
                      ),
                      const SizedBox(height: 12),
                      
                      _SettingCard(
                        icon: Icons.favorite,
                        title: 'Favorite Sports',
                        subtitle: userProfile.favoriteSports.join(', '),
                        onTap: () {},
                      ),
                      const SizedBox(height: 12),
                      
                      _SettingCard(
                        icon: Icons.help_outline,
                        title: 'Help & Support',
                        subtitle: 'Get help with the app',
                        onTap: () {},
                      ),
                      const SizedBox(height: 12),
                      
                      _SettingCard(
                        icon: Icons.info_outline,
                        title: 'About',
                        subtitle: 'ToopTV v1.0.0',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
              
              // Bottom Padding
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, WidgetRef ref, String currentLanguage) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cardBackground,
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LanguageOption(
              language: 'English',
              isSelected: currentLanguage == 'English',
              onTap: () {
                ref.read(userProfileProvider.notifier).updateLanguage('English');
                Navigator.of(context).pop();
              },
            ),
            _LanguageOption(
              language: 'Dari',
              isSelected: currentLanguage == 'Dari',
              onTap: () {
                ref.read(userProfileProvider.notifier).updateLanguage('Dari');
                Navigator.of(context).pop();
              },
            ),
            _LanguageOption(
              language: 'Pashto',
              isSelected: currentLanguage == 'Pashto',
              onTap: () {
                ref.read(userProfileProvider.notifier).updateLanguage('Pashto');
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showSubscriptionDialog(BuildContext context, DateTime expiryDate) {
    final daysRemaining = expiryDate.difference(DateTime.now()).inDays;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cardBackground,
        title: const Text('Subscription'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Premium subscription is active.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'Days remaining: $daysRemaining',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.accentGreen,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Expires on: ${expiryDate.day}/${expiryDate.month}/${expiryDate.year}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Subscription renewed!')),
              );
            },
            child: const Text('Renew'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cardBackground,
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out successfully')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorRed,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

class _SettingCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.cardGradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.accentGreen.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: AppTheme.accentGreen,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
                if (trailing != null)
                  trailing!
                else if (onTap != null)
                  Icon(
                    Icons.arrow_forward_ios,
                    color: AppTheme.textSecondary,
                    size: 16,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String language;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.language,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(language),
      trailing: isSelected
          ? Icon(Icons.check, color: AppTheme.accentGreen)
          : null,
      onTap: onTap,
    );
  }
}

