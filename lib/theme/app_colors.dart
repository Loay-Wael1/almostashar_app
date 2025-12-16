import 'package:flutter/material.dart';

/// App color constants - Legal Professional Theme
/// ألوان التطبيق - ثيم قانوني احترافي
class AppColors {
  AppColors._();

  // Primary - Navy Blue (كحلي رسمي)
  static const Color primary = Color(0xFF1A2B4A);       // Deep Navy
  static const Color primaryLight = Color(0xFF2D4A6F); // Lighter Navy
  static const Color primaryDark = Color(0xFF0D1B2A);  // Dark Navy
  static const Color primaryBg = Color(0x1A1A2B4A);    // Navy with opacity

  // Accent - Gold (ذهبي للفخامة)
  static const Color gold = Color(0xFFD4AF37);         // Classic Gold
  static const Color goldLight = Color(0xFFE8C547);    // Light Gold
  static const Color goldDark = Color(0xFFB8960C);     // Dark Gold
  static const Color goldBg = Color(0x1AD4AF37);       // Gold with opacity

  // Text
  static const Color textDark = Color(0xFF1A2B4A);     // Navy text
  static const Color textMuted = Color(0xFF5C6B7E);    // Muted text
  static const Color textLight = Color(0xFF8A95A5);    // Light text
  static const Color textOnDark = Color(0xFFF5F1E8);   // Cream text on dark

  // Background
  static const Color bgLight = Color(0xFFF8F6F0);      // Light Cream
  static const Color bgPage = Color(0xFFFAF9F6);       // Page Cream
  static const Color surface = Color(0xFFFFFFFF);      // White
  static const Color bgDark = Color(0xFF1A2B4A);       // Navy background

  // Border
  static const Color border = Color(0xFFE0DDD4);       // Cream border
  static const Color borderLight = Color(0xFFF0EDE6); // Lighter border
  static const Color borderGold = Color(0xFFD4AF37);  // Gold border

  // Status
  static const Color success = Color(0xFF2D6A4F);      // Legal Green
  static const Color successBg = Color(0x1A2D6A4F);
  static const Color warning = Color(0xFFD4AF37);      // Gold warning
  static const Color warningBg = Color(0x1AD4AF37);
  static const Color error = Color(0xFF9B2C2C);        // Deep Red
  static const Color errorBg = Color(0x1A9B2C2C);
  static const Color info = Color(0xFF2D4A6F);         // Navy info
  static const Color infoBg = Color(0x1A2D4A6F);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryDark, primary, primaryLight],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [goldDark, gold, goldLight],
  );
}

