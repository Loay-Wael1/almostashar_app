import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Lawyer Pending Approval Screen - شاشة انتظار الموافقة
/// Premium Legal Theme
class LawyerPendingScreen extends StatefulWidget {
  final VoidCallback? onGoToLogin;

  const LawyerPendingScreen({
    super.key,
    this.onGoToLogin,
  });

  @override
  State<LawyerPendingScreen> createState() => _LawyerPendingScreenState();
}

class _LawyerPendingScreenState extends State<LawyerPendingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFF1A2B4A),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 40),
                
                // Animated success icon
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: AppColors.success.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.success,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.success.withValues(alpha: 0.3),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.check_circle,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),
                    );
                  },
                ),
                
                const SizedBox(height: 32),
                
                // Title
                const Text(
                  'تم إرسال بياناتك بنجاح!',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 12),
                
                Text(
                  'سيتم مراجعة حسابك وإخطارك عند القبول',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 32),
                
                // Status card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Status timeline
                      _buildStatusRow(
                        icon: Icons.check_circle,
                        title: 'تم استلام البيانات',
                        isCompleted: true,
                      ),
                      _buildConnector(isCompleted: true),
                      _buildStatusRow(
                        icon: Icons.hourglass_top,
                        title: 'قيد المراجعة',
                        isActive: true,
                      ),
                      _buildConnector(isCompleted: false),
                      _buildStatusRow(
                        icon: Icons.verified,
                        title: 'تفعيل الحساب',
                        isPending: true,
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Info notice
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.info_outline, color: AppColors.gold, size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'يمكنك تسجيل الدخول ومتابعة حالة طلبك',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Login button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton.icon(
                          onPressed: widget.onGoToLogin,
                          icon: const Icon(Icons.login, size: 20),
                          label: const Text(
                            'تسجيل الدخول',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gold,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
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
      ),
    );
  }

  Widget _buildStatusRow({
    required IconData icon,
    required String title,
    bool isCompleted = false,
    bool isActive = false,
    bool isPending = false,
  }) {
    Color color;
    if (isCompleted) {
      color = AppColors.success;
    } else if (isActive) {
      color = AppColors.gold;
    } else {
      color = Colors.grey.shade400;
    }

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: (isCompleted || isActive) ? color.withValues(alpha: 0.15) : Colors.grey.shade100,
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child: Icon(
            isCompleted ? Icons.check : icon,
            size: 20,
            color: color,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: isPending ? Colors.grey : AppColors.primary,
              fontWeight: (isCompleted || isActive) ? FontWeight.bold : FontWeight.normal,
              fontSize: 15,
            ),
          ),
        ),
        if (isActive)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'جاري',
              style: TextStyle(
                color: AppColors.gold,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        if (isCompleted)
          Icon(Icons.verified, color: AppColors.success, size: 20),
      ],
    );
  }

  Widget _buildConnector({required bool isCompleted}) {
    return Container(
      margin: const EdgeInsets.only(right: 19, top: 4, bottom: 4),
      width: 2,
      height: 24,
      color: isCompleted ? AppColors.success : Colors.grey.shade300,
    );
  }
}
