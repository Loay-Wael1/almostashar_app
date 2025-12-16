import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/cards.dart';
import '../../widgets/common.dart';
import '../../widgets/app_logo.dart';

/// Role selection screen - اختيار نوع الحساب
/// Professional Legal Theme
class RoleSelectionScreen extends StatelessWidget {
  final VoidCallback? onClientSelected;
  final VoidCallback? onLawyerSelected;
  final VoidCallback? onBack;

  const RoleSelectionScreen({
    super.key,
    this.onClientSelected,
    this.onLawyerSelected,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      appBar: CustomAppBar(
        showBack: true,
        onBack: onBack,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Small logo at top
              Center(
                child: Column(
                  children: [
                    const AppLogo(size: 60),
                    const SizedBox(height: 12),
                    const GoldDivider(width: 60),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              Text(
                'اختر نوع حسابك',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'حدد الطريقة التي ستستخدم بها المنصة',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 32),
              
              // Client role card with legal icon
              RoleCard(
                title: 'عميل',
                description: 'أبحث عن محامٍ لمساعدتي في قضيتي',
                icon: Icons.person_outline,
                onTap: onClientSelected,
              ),
              
              // Lawyer role card with gavel icon
              RoleCard(
                title: 'محامٍ',
                description: 'أريد تقديم خدماتي القانونية للعملاء',
                icon: Icons.gavel,
                onTap: onLawyerSelected,
              ),
              
              const Spacer(),
              
              // Bottom decoration
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.balance,
                      size: 28,
                      color: AppColors.gold.withValues(alpha: 0.4),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'العدل أساس الملك',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
