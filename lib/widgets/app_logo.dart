import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Reusable Logo Widget - ويدجت اللوجو
/// يمكن استخدامه في أي شاشة بأحجام وأنماط مختلفة
class AppLogo extends StatelessWidget {
  final double size;
  final bool showBorder;
  final bool showShadow;
  final Color? borderColor;

  const AppLogo({
    super.key,
    this.size = 80,
    this.showBorder = true,
    this.showShadow = true,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: showBorder
            ? Border.all(
                color: borderColor ?? AppColors.gold.withValues(alpha: 0.3),
                width: 1.5,
              )
            : null,
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
      child: ClipOval(
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.all(size * 0.12),
          child: Image.asset(
            'assets/logo.png',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.balance,
                size: size * 0.5,
                color: AppColors.primary,
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Premium Logo with Golden Ring - لوجو فخم مع إطار ذهبي
/// Used in splash, welcome, and auth screens
class PremiumLogo extends StatelessWidget {
  final double size;
  final double ringWidth;
  final double padding;
  
  const PremiumLogo({
    super.key,
    this.size = 140,
    this.ringWidth = 2,
    this.padding = 8,
  });
  
  @override
  Widget build(BuildContext context) {
    final ringSize = size + 15;
    
    return Stack(
      alignment: Alignment.center,
      children: [
        // Golden ring with glow
        Container(
          width: ringSize,
          height: ringSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.gold,
              width: ringWidth,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.gold.withValues(alpha: 0.1),
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
        // White logo container
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipOval(
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Image.asset(
                'assets/logo.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.balance,
                    size: size * 0.5,
                    color: AppColors.primary,
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Small Logo for AppBars - لوجو صغير للـ AppBar
class AppLogoSmall extends StatelessWidget {
  const AppLogoSmall({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppLogo(
      size: 40,
      showBorder: false,
      showShadow: false,
    );
  }
}

/// Logo with Text - لوجو مع النص
class AppLogoWithText extends StatelessWidget {
  final double logoSize;
  final double fontSize;
  final bool vertical;
  final Color? textColor;

  const AppLogoWithText({
    super.key,
    this.logoSize = 60,
    this.fontSize = 20,
    this.vertical = true,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final content = [
      AppLogo(size: logoSize),
      SizedBox(width: vertical ? 0 : 12, height: vertical ? 12 : 0),
      Text(
        'المستشار',
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: textColor ?? AppColors.textDark,
          letterSpacing: 1,
        ),
      ),
    ];

    return vertical
        ? Column(
            mainAxisSize: MainAxisSize.min,
            children: content,
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: content,
          );
  }
}

/// Decorative Gold Line - خط ذهبي ديكور
class GoldDivider extends StatelessWidget {
  final double width;
  final double height;

  const GoldDivider({
    super.key,
    this.width = 80,
    this.height = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppColors.gold.withValues(alpha: 0.6),
            AppColors.gold,
            AppColors.gold.withValues(alpha: 0.6),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(height / 2),
      ),
    );
  }
}

/// Legal Header Widget - هيدر قانوني للشاشات
class LegalHeader extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final bool showLogo;
  final double logoSize;

  const LegalHeader({
    super.key,
    this.title,
    this.subtitle,
    this.showLogo = true,
    this.logoSize = 70,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showLogo) ...[
          AppLogo(size: logoSize),
          const SizedBox(height: 16),
          const GoldDivider(),
          const SizedBox(height: 16),
        ],
        if (title != null)
          Text(
            title!,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.textDark,
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMuted,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
