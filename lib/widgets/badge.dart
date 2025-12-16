import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Status badge component - Legal Theme
class AppBadge extends StatelessWidget {
  final String text;
  final BadgeType type;
  final bool showDot;

  const AppBadge({
    super.key,
    required this.text,
    this.type = BadgeType.primary,
    this.showDot = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(
          color: _borderColor,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: _textColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: TextStyle(
              color: _textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Color get _backgroundColor {
    switch (type) {
      case BadgeType.primary:
        return AppColors.primaryBg;
      case BadgeType.success:
        return AppColors.successBg;
      case BadgeType.warning:
        return AppColors.goldBg;
      case BadgeType.error:
        return AppColors.errorBg;
      case BadgeType.neutral:
        return AppColors.bgLight;
      case BadgeType.gold:
        return AppColors.goldBg;
    }
  }

  Color get _borderColor {
    switch (type) {
      case BadgeType.primary:
        return AppColors.primary.withValues(alpha: 0.3);
      case BadgeType.success:
        return AppColors.success.withValues(alpha: 0.3);
      case BadgeType.warning:
        return AppColors.gold.withValues(alpha: 0.3);
      case BadgeType.error:
        return AppColors.error.withValues(alpha: 0.3);
      case BadgeType.neutral:
        return AppColors.border;
      case BadgeType.gold:
        return AppColors.gold.withValues(alpha: 0.5);
    }
  }

  Color get _textColor {
    switch (type) {
      case BadgeType.primary:
        return AppColors.primary;
      case BadgeType.success:
        return AppColors.success;
      case BadgeType.warning:
        return AppColors.gold;
      case BadgeType.error:
        return AppColors.error;
      case BadgeType.neutral:
        return AppColors.textMuted;
      case BadgeType.gold:
        return AppColors.goldDark;
    }
  }
}

enum BadgeType { primary, success, warning, error, neutral, gold }
