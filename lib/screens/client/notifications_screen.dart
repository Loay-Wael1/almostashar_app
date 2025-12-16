import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Notifications Screen - الإشعارات
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'icon': Icons.gavel,
        'color': AppColors.gold,
        'title': 'موعد جلسة قادمة',
        'message': 'جلسة قضية النفقة يوم 20 ديسمبر الساعة 10 صباحاً',
        'time': 'منذ ساعة',
        'isNew': true,
      },
      {
        'icon': Icons.local_offer,
        'color': Colors.green,
        'title': 'عرض جديد',
        'message': 'أ. محمد أحمد قدّم عرضاً على طلبك',
        'time': 'منذ 3 ساعات',
        'isNew': true,
      },
      {
        'icon': Icons.chat,
        'color': Colors.blue,
        'title': 'رسالة جديدة',
        'message': 'لديك رسالة من أ. سارة خالد',
        'time': 'منذ 5 ساعات',
        'isNew': true,
      },
      {
        'icon': Icons.check_circle,
        'color': Colors.green,
        'title': 'تم قبول العرض',
        'message': 'تم قبول عرضك على قضية عمالية بنجاح',
        'time': 'أمس',
        'isNew': false,
      },
      {
        'icon': Icons.description,
        'color': Colors.orange,
        'title': 'مستند جديد',
        'message': 'تم إضافة مستند جديد لقضية النفقة',
        'time': 'منذ يومين',
        'isNew': false,
      },
      {
        'icon': Icons.star,
        'color': Colors.amber,
        'title': 'قيّم المحامي',
        'message': 'يرجى تقييم تجربتك مع أ. أحمد سمير',
        'time': 'منذ 3 أيام',
        'isNew': false,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(context),
            
            // Mark all as read
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${notifications.where((n) => n['isNew'] == true).length} إشعارات جديدة',
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 13,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'تحديد الكل كمقروء',
                      style: TextStyle(color: AppColors.gold, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            
            // Notifications list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  final notif = notifications[index];
                  return _NotificationCard(
                    icon: notif['icon'] as IconData,
                    color: notif['color'] as Color,
                    title: notif['title'] as String,
                    message: notif['message'] as String,
                    time: notif['time'] as String,
                    isNew: notif['isNew'] as bool,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2B4A),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
            ),
          ),
          const SizedBox(width: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(Icons.notifications, color: AppColors.gold, size: 24),
          ),
          const SizedBox(width: 14),
          const Text(
            'الإشعارات',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String message;
  final String time;
  final bool isNew;

  const _NotificationCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.message,
    required this.time,
    required this.isNew,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isNew ? AppColors.gold.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isNew ? Border.all(color: AppColors.gold.withValues(alpha: 0.3)) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    if (isNew)
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  message,
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
