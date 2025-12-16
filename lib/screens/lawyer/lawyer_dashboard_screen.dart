import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/cards.dart';
import '../../widgets/badge.dart';
import '../../widgets/app_logo.dart';

/// Lawyer Dashboard Screen - لوحة التحكم (المحامي)
/// Professional Legal Theme
class LawyerDashboardScreen extends StatelessWidget {
  final VoidCallback? onViewCases;
  final VoidCallback? onViewBids;

  const LawyerDashboardScreen({
    super.key,
    this.onViewCases,
    this.onViewBids,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with logo
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Logo
                    const AppLogo(size: 48, showBorder: false),
                    const SizedBox(width: 16),
                    // Greeting
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'مرحباً، أ. محمد',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              AppBadge(text: 'موثق', type: BadgeType.success, showDot: true),
                              const SizedBox(width: 8),
                              Text(
                                'محامٍ استئناف',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Settings icon
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.goldBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.gold.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Icon(
                        Icons.settings_outlined,
                        color: AppColors.gold,
                        size: 22,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Stats Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: _LawyerStatCard(
                        value: '8',
                        label: 'قضايا نشطة',
                        icon: Icons.folder_special,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _LawyerStatCard(
                        value: '12',
                        label: 'طلبات جديدة',
                        icon: Icons.inbox,
                        color: AppColors.gold,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 12),
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: _LawyerStatCard(
                        value: '4.8',
                        label: 'التقييم',
                        icon: Icons.star,
                        color: AppColors.goldDark,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _LawyerStatCard(
                        value: '15,000',
                        label: 'الأرباح (ج.م)',
                        icon: Icons.account_balance_wallet,
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // New Requests Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.local_offer, size: 20, color: AppColors.gold),
                        const SizedBox(width: 8),
                        Text(
                          'طلبات جديدة',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: onViewBids,
                      child: Text(
                        'عرض الكل',
                        style: TextStyle(color: AppColors.gold),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 8),
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    BidCard(
                      title: 'قضية نفقة',
                      description: 'أحتاج محامي متخصص في قضايا الأسرة للتعامل مع قضية نفقة',
                      time: 'منذ 2 ساعة',
                      budget: '3,000 - 5,000 ج.م',
                      onTap: () {},
                    ),
                    BidCard(
                      title: 'استشارة قانونية عقارية',
                      description: 'لدي سؤال بخصوص عقد إيجار ومشكلة مع المالك',
                      time: 'منذ 5 ساعات',
                      budget: '500 - 1,000 ج.م',
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}

class _LawyerStatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;

  const _LawyerStatCard({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  color.withValues(alpha: 0.1),
                  color.withValues(alpha: 0.2),
                ],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: color),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
