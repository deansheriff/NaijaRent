import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';

class TenantProfileScreen extends StatelessWidget {
  const TenantProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        child: const Icon(
                          Icons.person_rounded,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Tenant User',
                        style: AppTypography.headlineMedium.copyWith(color: Colors.white),
                      ),
                      Text(
                        'tenant@example.com',
                        style: AppTypography.bodySmall.copyWith(
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 16),
                _profileSection('Account', [
                  _profileTile(Icons.person_outline, 'Personal Information'),
                  _profileTile(Icons.badge_outlined, 'ID Verification'),
                  _profileTile(Icons.work_outline, 'Employment Details'),
                ]),
                _profileSection('Preferences', [
                  _profileTile(Icons.tune_rounded, 'Rental Preferences'),
                  _profileTile(Icons.notifications_outlined, 'Notifications'),
                  _profileTile(Icons.dark_mode_outlined, 'Appearance'),
                ]),
                _profileSection('Payments', [
                  _profileTile(Icons.payment_rounded, 'Payment Methods'),
                  _profileTile(Icons.receipt_long_outlined, 'Transaction History'),
                ]),
                _profileSection('Support', [
                  _profileTile(Icons.help_outline_rounded, 'Help Center'),
                  _profileTile(Icons.policy_outlined, 'Privacy Policy'),
                  _profileTile(Icons.description_outlined, 'Terms & Conditions'),
                ]),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.logout_rounded, color: AppColors.error),
                    label: Text(
                      'Log Out',
                      style: AppTypography.button.copyWith(color: AppColors.error),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                      side: const BorderSide(color: AppColors.error),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileSection(String title, List<Widget> tiles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          child: Text(
            title,
            style: AppTypography.labelLarge.copyWith(color: AppColors.textTertiary),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(children: tiles),
        ),
      ],
    );
  }

  Widget _profileTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary, size: 22),
      title: Text(title, style: AppTypography.bodyMedium),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary),
      onTap: () {},
    );
  }
}
