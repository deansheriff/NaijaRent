import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chats = List.generate(5, (i) => {
      'name': 'Landlord ${i + 1}',
      'lastMessage': i == 0
          ? 'Yes, the apartment is still available'
          : i == 1
              ? 'When would you like to schedule an inspection?'
              : 'Thank you for your interest',
      'time': i == 0 ? '2m ago' : i == 1 ? '1h ago' : '${i}d ago',
      'unread': i == 0 ? 2 : 0,
      'property': 'Property in ${['Lekki', 'Yaba', 'Wuse', 'GRA', 'Ikeja'][i]}',
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Messages')),
      body: chats.isEmpty
          ? _emptyState()
          : ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: chats.length,
              separatorBuilder: (_, __) => const Divider(
                indent: 76,
                height: 1,
                color: AppColors.divider,
              ),
              itemBuilder: (context, index) {
                final chat = chats[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 4,
                  ),
                  leading: CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.primarySurface,
                    child: Text(
                      (chat['name'] as String).substring(0, 1),
                      style: AppTypography.titleLarge.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  title: Row(
                    children: [
                      Text(
                        chat['name'] as String,
                        style: AppTypography.titleMedium,
                      ),
                      const Spacer(),
                      Text(
                        chat['time'] as String,
                        style: AppTypography.labelSmall.copyWith(
                          color: (chat['unread'] as int) > 0
                              ? AppColors.primary
                              : AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 2),
                      Text(
                        chat['property'] as String,
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              chat['lastMessage'] as String,
                              style: AppTypography.bodySmall.copyWith(
                                color: (chat['unread'] as int) > 0
                                    ? AppColors.textPrimary
                                    : AppColors.textSecondary,
                                fontWeight: (chat['unread'] as int) > 0
                                    ? FontWeight.w500
                                    : FontWeight.w400,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if ((chat['unread'] as int) > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '${chat['unread']}',
                                style: AppTypography.labelSmall.copyWith(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  onTap: () {},
                ).animate().fadeIn(
                      duration: 300.ms,
                      delay: Duration(milliseconds: index * 80),
                    );
              },
            ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: 72,
            color: AppColors.textTertiary.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No messages yet',
            style: AppTypography.headlineSmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start a conversation by inquiring\nabout a property',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textTertiary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
