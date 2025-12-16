import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Welcome screen - شاشة الترحيب
/// Premium Legal Platform Design - تصميم فخم
class WelcomeScreen extends StatelessWidget {
  final VoidCallback? onLogin;
  final VoidCallback? onClientRegister;
  final VoidCallback? onLawyerRegister;

  const WelcomeScreen({
    super.key,
    this.onLogin,
    this.onClientRegister,
    this.onLawyerRegister,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFF1A2B4A), // Solid navy
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 2),
              
              // Premium Logo with golden ring - Hero Animation
              Hero(
                tag: 'app_logo',
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Outer golden glow
                    Container(
                      width: 210,
                      height: 210,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFD4AF37).withValues(alpha: 0.08),
                            blurRadius: 25,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                    ),
                    // Golden ring
                    Container(
                      width: 195,
                      height: 195,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFD4AF37),
                          width: 2,
                        ),
                      ),
                    ),
                    // White logo container
                    Container(
                      width: 175,
                      height: 175,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Image.asset(
                            'assets/logo.png',
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.balance,
                                size: 100,
                                color: const Color(0xFF1A2B4A),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
              
              // App Name
              Text(
                'المستشار',
                style: TextStyle(
                  fontSize: 46,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 4,
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      offset: const Offset(0, 4),
                      blurRadius: 15,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Elegant golden divider
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildLine(),
                  const SizedBox(width: 16),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD4AF37),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 16),
                  _buildLine(),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Tagline
              Text(
                'منصتك القانونية الموثوقة',
                style: TextStyle(
                  color: const Color(0xFFD4AF37),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.5,
                ),
              ),
              
              const Spacer(flex: 1),
              
              // Premium trust indicators
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _PremiumBadge(icon: Icons.verified, label: 'محامين معتمدين'),
                    _PremiumBadge(icon: Icons.lock_outline, label: 'خصوصية تامة'),
                    _PremiumBadge(icon: Icons.speed, label: 'خدمة سريعة'),
                  ],
                ),
              ),
              
              const Spacer(flex: 1),
              
              // Buttons with premium styling
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36),
                child: Column(
                  children: [
                    // Login - Premium gold
                    Container(
                      width: double.infinity,
                      height: 58,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD4AF37),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFD4AF37).withValues(alpha: 0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onLogin,
                          borderRadius: BorderRadius.circular(16),
                          child: Center(
                            child: Text(
                              'تسجيل الدخول',
                              style: TextStyle(
                                color: const Color(0xFF1A2B4A),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Register - Elegant outline
                    Container(
                      width: double.infinity,
                      height: 58,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.35),
                          width: 1.5,
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onClientRegister,
                          borderRadius: BorderRadius.circular(16),
                          child: const Center(
                            child: Text(
                              'إنشاء حساب جديد',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 36),
              
              // Lawyer invitation - Elegant design
              Column(
                children: [
                  // Decorative line
                  Container(
                    width: 40,
                    height: 1,
                    color: const Color(0xFFD4AF37).withValues(alpha: 0.3),
                  ),
                  const SizedBox(height: 20),
                  // Lawyer text
                  Text(
                    'هل أنت محامٍ؟',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 13,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Join button
                  GestureDetector(
                    onTap: onLawyerRegister,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.arrow_back_ios,
                          size: 12,
                          color: const Color(0xFFD4AF37),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'انضم كمحامٍ معتمد',
                          style: TextStyle(
                            color: const Color(0xFFD4AF37),
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildLine() {
    return Container(
      width: 50,
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFD4AF37).withValues(alpha: 0.1),
            const Color(0xFFD4AF37),
            const Color(0xFFD4AF37).withValues(alpha: 0.1),
          ],
        ),
      ),
    );
  }
}

class _PremiumBadge extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PremiumBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFFD4AF37).withValues(alpha: 0.25),
              width: 1,
            ),
          ),
          child: Icon(
            icon,
            color: const Color(0xFFD4AF37),
            size: 24,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.75),
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
