import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Lawyer Registration Step 2 - توثيق الحساب المهني
/// Premium Legal Theme
class LawyerRegisterStep2Screen extends StatefulWidget {
  final VoidCallback? onSubmit;
  final VoidCallback? onBack;

  const LawyerRegisterStep2Screen({
    super.key,
    this.onSubmit,
    this.onBack,
  });

  @override
  State<LawyerRegisterStep2Screen> createState() => _LawyerRegisterStep2ScreenState();
}

class _LawyerRegisterStep2ScreenState extends State<LawyerRegisterStep2Screen> {
  bool _syndicateCardUploaded = false;
  bool _nationalIdUploaded = false;
  bool _certificateUploaded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFF1A2B4A),
        child: SafeArea(
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: widget.onBack,
                      icon: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
                    ),
                    const Spacer(),
                    const Text(
                      'توثيق الحساب',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      
                      // Progress Steps
                      Row(
                        children: [
                          _buildStepIndicator(1, 'المعلومات', true, true),
                          Expanded(
                            child: Container(
                              height: 2,
                              color: AppColors.gold,
                            ),
                          ),
                          _buildStepIndicator(2, 'التوثيق', true, false),
                        ],
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Form Card
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Section header
                            Row(
                              children: [
                                Icon(Icons.verified_user, color: AppColors.primary),
                                const SizedBox(width: 12),
                                Text(
                                  'المستندات المطلوبة',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            
                            const SizedBox(height: 8),
                            Text(
                              'ارفع المستندات التالية لتوثيق حسابك',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 13,
                              ),
                            ),
                            
                            const SizedBox(height: 20),
                            
                            // Registration Number
                            Text(
                              'رقم القيد بالنقابة',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: 'أدخل رقم القيد',
                                hintStyle: TextStyle(color: Colors.grey.shade400),
                                prefixIcon: Icon(Icons.badge_outlined, color: AppColors.gold),
                                filled: true,
                                fillColor: Colors.grey.shade50,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: AppColors.gold, width: 2),
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 24),

                            // Upload Cards
                            _buildUploadCard(
                              icon: Icons.credit_card,
                              title: 'كارنيه النقابة',
                              isUploaded: _syndicateCardUploaded,
                              onTap: () => setState(() => _syndicateCardUploaded = true),
                            ),
                            
                            const SizedBox(height: 12),

                            _buildUploadCard(
                              icon: Icons.badge,
                              title: 'البطاقة الشخصية',
                              isUploaded: _nationalIdUploaded,
                              onTap: () => setState(() => _nationalIdUploaded = true),
                            ),
                            
                            const SizedBox(height: 12),

                            _buildUploadCard(
                              icon: Icons.workspace_premium,
                              title: 'شهادة مزاولة المهنة',
                              isUploaded: _certificateUploaded,
                              onTap: () => setState(() => _certificateUploaded = true),
                            ),
                            
                            const SizedBox(height: 24),

                            // Info notice
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.gold.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.info_outline, color: AppColors.gold, size: 20),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'سيتم مراجعة المستندات من قبل فريق المستشار',
                                      style: TextStyle(
                                        color: AppColors.primary,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            const SizedBox(height: 12),
                            
                            // Legal Disclaimer
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.grey.shade200,
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(alpha: 0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.gavel,
                                      color: AppColors.primary,
                                      size: 16,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'إقرار بصحة المستندات',
                                          style: TextStyle(
                                            color: AppColors.primary,
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'بتقديم هذه المستندات، أقر بأنني مسؤول مسؤولية كاملة عن صحة وسلامة جميع البيانات والوثائق المقدمة، وتُخلي المنصة مسؤوليتها عن أي بيانات غير صحيحة.',
                                          style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontSize: 11,
                                            height: 1.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Submit button
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton.icon(
                                onPressed: widget.onSubmit,
                                icon: const Icon(Icons.send, size: 20),
                                label: const Text(
                                  'إرسال للمراجعة',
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
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildStepIndicator(int step, String label, bool isActive, bool isCompleted) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: (isActive || isCompleted) ? AppColors.gold : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(
              color: (isActive || isCompleted) ? AppColors.gold : Colors.white.withValues(alpha: 0.5),
              width: 2,
            ),
          ),
          child: Center(
            child: isCompleted 
              ? const Icon(Icons.check, color: Colors.white, size: 18)
              : Text(
                  '$step',
                  style: TextStyle(
                    color: (isActive || isCompleted) ? Colors.white : Colors.white.withValues(alpha: 0.5),
                    fontWeight: FontWeight.bold,
                  ),
                ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: (isActive || isCompleted) ? AppColors.gold : Colors.white.withValues(alpha: 0.5),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
  
  Widget _buildUploadCard({
    required IconData icon,
    required String title,
    required bool isUploaded,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isUploaded ? AppColors.success.withValues(alpha: 0.1) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isUploaded ? AppColors.success : Colors.grey.shade200,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isUploaded ? AppColors.success.withValues(alpha: 0.15) : AppColors.gold.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                isUploaded ? Icons.check_circle : icon,
                color: isUploaded ? AppColors.success : AppColors.gold,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isUploaded ? AppColors.success.withValues(alpha: 0.1) : AppColors.gold.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                isUploaded ? 'تم ✓' : 'رفع',
                style: TextStyle(
                  color: isUploaded ? AppColors.success : AppColors.gold,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
