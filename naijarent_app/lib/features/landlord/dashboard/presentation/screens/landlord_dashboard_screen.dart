import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../../app/router.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';
import '../../../../../core/constants/nigerian_constants.dart';

class LandlordDashboardScreen extends StatelessWidget {
  const LandlordDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── App Bar ───────────────────────────────────
          SliverAppBar(
            floating: true,
            snap: true,
            expandedHeight: 120,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Dashboard', style: AppTypography.headlineLarge.copyWith(color: Colors.white)),
                                Text('Welcome back, Landlord', style: AppTypography.bodySmall.copyWith(color: Colors.white70)),
                              ],
                            ),
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white.withValues(alpha: 0.2),
                              child: const Icon(Icons.person, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── KPI Cards ─────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: _kpiCard('Active Listings', '5', Icons.apartment_rounded, AppColors.primary)),
                      const SizedBox(width: 12),
                      Expanded(child: _kpiCard('Total Views', '1,234', Icons.visibility_rounded, AppColors.info)),
                    ],
                  ).animate().fadeIn(duration: 400.ms),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _kpiCard('Inquiries', '28', Icons.inbox_rounded, AppColors.secondary)),
                      const SizedBox(width: 12),
                      Expanded(child: _kpiCard('Rented', '3', Icons.check_circle_rounded, AppColors.success)),
                    ],
                  ).animate(delay: 100.ms).fadeIn(duration: 400.ms),
                ],
              ),
            ),
          ),

          // ── Quick Actions ────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Quick Actions', style: AppTypography.headlineSmall),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _actionButton(
                        context,
                        Icons.add_home_rounded,
                        'Add Listing',
                        AppColors.primary,
                        () => context.push(RoutePaths.landlordCreateListing),
                      ),
                      const SizedBox(width: 12),
                      _actionButton(context, Icons.analytics_rounded, 'Analytics', AppColors.info, () {}),
                      const SizedBox(width: 12),
                      _actionButton(context, Icons.account_balance_wallet, 'Payouts', AppColors.success, () {}),
                    ],
                  ),
                ],
              ),
            ).animate(delay: 200.ms).fadeIn(duration: 400.ms),
          ),

          // ── Recent Activity ──────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
              child: Text('Recent Activity', style: AppTypography.headlineSmall),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final activities = [
                  {'icon': Icons.visibility, 'color': AppColors.info, 'text': 'Your listing "3 Bed Lekki" got 12 new views', 'time': '2h ago'},
                  {'icon': Icons.inbox, 'color': AppColors.secondary, 'text': 'New inquiry from John about "Mini Flat Yaba"', 'time': '5h ago'},
                  {'icon': Icons.calendar_today, 'color': AppColors.primary, 'text': 'Inspection scheduled for tomorrow at 2PM', 'time': '1d ago'},
                  {'icon': Icons.star, 'color': AppColors.secondary, 'text': 'You received a 5-star rating from a tenant', 'time': '2d ago'},
                  {'icon': Icons.check_circle, 'color': AppColors.success, 'text': 'Your listing "Duplex GRA" has been verified', 'time': '3d ago'},
                ];
                if (index >= activities.length) return null;
                final a = activities[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36, height: 36,
                          decoration: BoxDecoration(
                            color: (a['color'] as Color).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(a['icon'] as IconData, size: 18, color: a['color'] as Color),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(a['text'] as String, style: AppTypography.bodySmall, maxLines: 2),
                              const SizedBox(height: 2),
                              Text(a['time'] as String, style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiary)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 300.ms, delay: Duration(milliseconds: 300 + index * 80)),
                );
              },
              childCount: 5,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _kpiCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(height: 12),
          Text(value, style: AppTypography.headlineLarge),
          const SizedBox(height: 4),
          Text(label, style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _actionButton(BuildContext ctx, IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withValues(alpha: 0.2)),
          ),
          child: Column(
            children: [
              Icon(icon, size: 28, color: color),
              const SizedBox(height: 8),
              Text(label, style: AppTypography.labelMedium.copyWith(color: color)),
            ],
          ),
        ),
      ),
    );
  }
}
