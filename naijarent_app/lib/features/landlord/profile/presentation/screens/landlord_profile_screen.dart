import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';

class LandlordProfileScreen extends StatelessWidget {
  const LandlordProfileScreen({super.key});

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
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: Colors.white.withValues(alpha: 0.2),
                            child: const Icon(Icons.person_rounded, size: 40, color: Colors.white),
                          ),
                          Positioned(
                            bottom: 0, right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(color: AppColors.info, shape: BoxShape.circle),
                              child: const Icon(Icons.verified_rounded, size: 14, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text('Landlord User', style: AppTypography.headlineMedium.copyWith(color: Colors.white)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.star_rounded, size: 14, color: AppColors.secondary),
                          const SizedBox(width: 4),
                          Text('4.8 Rating', style: AppTypography.bodySmall.copyWith(color: Colors.white70)),
                          const SizedBox(width: 12),
                          Text('•', style: TextStyle(color: Colors.white54)),
                          const SizedBox(width: 12),
                          Text('Verified', style: AppTypography.bodySmall.copyWith(color: Colors.white70)),
                        ],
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
                _section('Account', [
                  _tile(Icons.person_outline, 'Personal Information'),
                  _tile(Icons.badge_outlined, 'Verification Documents'),
                  _tile(Icons.account_balance_outlined, 'Bank Account'),
                ]),
                _section('Subscription', [
                  _tile(Icons.workspace_premium_rounded, 'Current Plan: Free'),
                  _tile(Icons.upgrade_rounded, 'Upgrade Plan'),
                  _tile(Icons.rocket_launch_outlined, 'Boost Listings'),
                ]),
                _section('Support', [
                  _tile(Icons.help_outline_rounded, 'Help Center'),
                  _tile(Icons.policy_outlined, 'Privacy Policy'),
                  _tile(Icons.description_outlined, 'Terms & Conditions'),
                ]),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.logout_rounded, color: AppColors.error),
                    label: Text('Log Out', style: AppTypography.button.copyWith(color: AppColors.error)),
                    style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 48), side: const BorderSide(color: AppColors.error)),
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

  Widget _section(String title, List<Widget> tiles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          child: Text(title, style: AppTypography.labelLarge.copyWith(color: AppColors.textTertiary)),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.divider)),
          child: Column(children: tiles),
        ),
      ],
    );
  }

  Widget _tile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary, size: 22),
      title: Text(title, style: AppTypography.bodyMedium),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary),
      onTap: () {},
    );
  }
}
