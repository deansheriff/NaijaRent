import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../../app/router.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';
import '../../../../../core/constants/nigerian_constants.dart';

class MyListingsScreen extends StatelessWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final listings = List.generate(5, (i) => {
      'id': '$i',
      'title': ['3 Bed Flat Lekki', 'Mini Flat Yaba', 'Duplex GRA', 'Self-Contained Wuse', 'Studio Ikeja'][i],
      'status': ['active', 'active', 'rented', 'paused', 'active'][i],
      'price': [3500000, 800000, 5000000, 400000, 1200000][i],
      'views': [234, 156, 89, 45, 312][i],
      'inquiries': [12, 8, 3, 1, 15][i],
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Listings'),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list_rounded), onPressed: () {}),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(RoutePaths.landlordCreateListing),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Listing'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: listings.length,
        itemBuilder: (context, index) {
          final listing = listings[index];
          return _listingTile(listing, index);
        },
      ),
    );
  }

  Widget _listingTile(Map<String, dynamic> listing, int index) {
    final statusColor = switch (listing['status'] as String) {
      'active' => AppColors.success,
      'paused' => AppColors.warning,
      'rented' => AppColors.info,
      _ => AppColors.textTertiary,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 60, height: 60,
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.apartment_rounded, color: AppColors.textTertiary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(listing['title'] as String, style: AppTypography.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      NigerianConstants.formatNairaFull(listing['price'] as int) + '/year',
                      style: AppTypography.priceSmall.copyWith(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  (listing['status'] as String).toUpperCase(),
                  style: AppTypography.labelSmall.copyWith(color: statusColor, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.divider),
          const SizedBox(height: 12),
          Row(
            children: [
              _statChip(Icons.visibility_rounded, '${listing['views']} views'),
              const SizedBox(width: 16),
              _statChip(Icons.inbox_rounded, '${listing['inquiries']} inquiries'),
              const Spacer(),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_horiz_rounded, color: AppColors.textSecondary),
                onSelected: (v) {},
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'edit', child: Text('Edit')),
                  const PopupMenuItem(value: 'pause', child: Text('Pause')),
                  const PopupMenuItem(value: 'duplicate', child: Text('Duplicate')),
                  const PopupMenuItem(value: 'delete', child: Text('Delete')),
                ],
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms, delay: Duration(milliseconds: index * 80));
  }

  Widget _statChip(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.textTertiary),
        const SizedBox(width: 4),
        Text(label, style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary)),
      ],
    );
  }
}
