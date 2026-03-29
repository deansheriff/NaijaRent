import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {'icon': Icons.check_circle_outline, 'color': AppColors.success,
       'title': 'Inspection Confirmed', 'message': 'Your inspection for 3 Bed Flat in Lekki has been confirmed for March 30 at 2:00 PM',
       'time': '10 min ago', 'isRead': false},
      {'icon': Icons.message_outlined, 'color': AppColors.info,
       'title': 'New Message', 'message': 'Adeleke Properties replied to your inquiry',
       'time': '1 hour ago', 'isRead': false},
      {'icon': Icons.favorite_outline, 'color': AppColors.accent,
       'title': 'Price Drop Alert', 'message': 'A property you saved has reduced its rent by ₦200,000',
       'time': '3 hours ago', 'isRead': true},
      {'icon': Icons.apartment_rounded, 'color': AppColors.primary,
       'title': 'New Listing Match', 'message': '5 new properties match your search preferences',
       'time': 'Yesterday', 'isRead': true},
      {'icon': Icons.payment_rounded, 'color': AppColors.secondary,
       'title': 'Payment Successful', 'message': 'Your agency fee payment of ₦350,000 was successful',
       'time': '2 days ago', 'isRead': true},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Notifications'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text('Mark all read', style: AppTypography.labelMedium.copyWith(color: AppColors.primary)),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: notifications.length,
        separatorBuilder: (_, __) => const Divider(height: 1, indent: 72, color: AppColors.divider),
        itemBuilder: (context, index) {
          final n = notifications[index];
          return Container(
            color: (n['isRead'] as bool) ? null : AppColors.primarySurface.withValues(alpha: 0.3),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              leading: Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: (n['color'] as Color).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(n['icon'] as IconData, color: n['color'] as Color, size: 22),
              ),
              title: Text(n['title'] as String, style: AppTypography.titleMedium),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(n['message'] as String, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary), maxLines: 2),
                  const SizedBox(height: 4),
                  Text(n['time'] as String, style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiary)),
                ],
              ),
              onTap: () {},
            ),
          ).animate().fadeIn(duration: 300.ms, delay: Duration(milliseconds: index * 60));
        },
      ),
    );
  }
}
