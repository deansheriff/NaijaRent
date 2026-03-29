import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';

class InquiriesScreen extends StatelessWidget {
  const InquiriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Inquiries')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: 5,
        itemBuilder: (context, index) {
          final inquiries = [
            {'name': 'Adewale Johnson', 'property': '3 Bed Flat Lekki', 'message': 'Is this property still available?', 'time': '2h ago', 'status': 'pending'},
            {'name': 'Chioma Nwosu', 'property': 'Mini Flat Yaba', 'message': 'I would like to schedule an inspection', 'time': '5h ago', 'status': 'responded'},
            {'name': 'Ibrahim Musa', 'property': 'Self-Contained Wuse', 'message': 'What is included in the service charge?', 'time': '1d ago', 'status': 'pending'},
            {'name': 'Grace Okafor', 'property': '3 Bed Flat Lekki', 'message': 'Can the rent be negotiated?', 'time': '2d ago', 'status': 'responded'},
            {'name': 'Peter Dami', 'property': 'Studio Ikeja', 'message': 'Is parking available?', 'time': '3d ago', 'status': 'closed'},
          ];
          final inq = inquiries[index];
          final statusColor = switch (inq['status']) { 'pending' => AppColors.warning, 'responded' => AppColors.success, _ => AppColors.textTertiary };

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: inq['status'] == 'pending' ? AppColors.warning.withValues(alpha: 0.3) : AppColors.divider),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.primarySurface,
                      child: Text(inq['name']!.substring(0, 1), style: AppTypography.titleMedium.copyWith(color: AppColors.primary)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(inq['name']!, style: AppTypography.titleMedium),
                          Text(inq['property']!, style: AppTypography.labelSmall.copyWith(color: AppColors.primary)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
                      child: Text(inq['status']!.toUpperCase(), style: AppTypography.labelSmall.copyWith(color: statusColor, fontWeight: FontWeight.w600, fontSize: 9)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(inq['message']!, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(inq['time']!, style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiary)),
                    const Spacer(),
                    if (inq['status'] == 'pending')
                      TextButton(onPressed: () {}, child: Text('Reply', style: AppTypography.labelMedium.copyWith(color: AppColors.primary))),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
