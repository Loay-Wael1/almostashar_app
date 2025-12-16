import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'lawyer_profile_screen.dart';

/// Create New Service Request Screen - إنشاء طلب خدمة جديد
class CreateRequestScreen extends StatefulWidget {
  final String? preSelectedService;
  final String? preSelectedLawyerName;
  final String? preSelectedPrice;
  final bool isDirectLawyerRequest; // true = من بروفايل محامي معين

  const CreateRequestScreen({
    super.key, 
    this.preSelectedService,
    this.preSelectedLawyerName,
    this.preSelectedPrice,
    this.isDirectLawyerRequest = false,
  });

  @override
  State<CreateRequestScreen> createState() => _CreateRequestScreenState();
}

class _CreateRequestScreenState extends State<CreateRequestScreen> {
  String? _selectedServiceType;
  String? _selectedRegion;
  int _sendOption = 1; // 1 = all lawyers, 2 = specific lawyer
  Map<String, dynamic>? _selectedLawyer;
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _budgetController = TextEditingController();

  final List<String> _serviceTypes = [
    'استشارة قانونية',
    'صياغة عقد',
    'إقامة دعوى',
    'حضور جلسة',
    'مراجعة مستندات',
    'تفاوض وتسوية',
  ];

  @override
  void initState() {
    super.initState();
    // Set pre-selected service if provided
    if (widget.preSelectedService != null && 
        _serviceTypes.contains(widget.preSelectedService)) {
      _selectedServiceType = widget.preSelectedService;
    }
    
    // If coming from lawyer profile, pre-select the lawyer
    if (widget.isDirectLawyerRequest && widget.preSelectedLawyerName != null) {
      _sendOption = 2;
      _selectedLawyer = _lawyers.firstWhere(
        (l) => l['name'] == widget.preSelectedLawyerName,
        orElse: () => _lawyers.first,
      );
    }
    
    _updatePriceBasedOnSelection();
  }

  final List<String> _regions = [
    'القاهرة',
    'الجيزة',
    'الإسكندرية',
    'الدقهلية',
    'الشرقية',
    'المنوفية',
    'القليوبية',
    'أخرى',
  ];

  // كل محامي له أسعار خدماته الخاصة
  final List<Map<String, dynamic>> _lawyers = [
    {
      'name': 'أ. محمد أحمد', 
      'specialty': 'قانون الأسرة', 
      'rating': 4.9, 
      'verified': true,
      'experience': '15 سنة',
      'services': {
        'استشارة قانونية': '300',
        'صياغة عقد': '500',
        'إقامة دعوى': '2000',
        'حضور جلسة': '400',
        'مراجعة مستندات': '200',
        'تفاوض وتسوية': '600',
      }
    },
    {
      'name': 'أ. سارة خالد', 
      'specialty': 'قانون العمل', 
      'rating': 4.8, 
      'verified': true,
      'experience': '10 سنوات',
      'services': {
        'استشارة قانونية': '350',
        'صياغة عقد': '450',
        'إقامة دعوى': '1800',
        'حضور جلسة': '350',
        'مراجعة مستندات': '180',
        'تفاوض وتسوية': '550',
      }
    },
    {
      'name': 'أ. أحمد محمود', 
      'specialty': 'القانون الجنائي', 
      'rating': 4.7, 
      'verified': false,
      'experience': '8 سنوات',
      'services': {
        'استشارة قانونية': '400',
        'صياغة عقد': '600',
        'إقامة دعوى': '2500',
        'حضور جلسة': '500',
        'مراجعة مستندات': '250',
        'تفاوض وتسوية': '700',
      }
    },
    {
      'name': 'أ. فاطمة علي', 
      'specialty': 'قانون الشركات', 
      'rating': 4.9, 
      'verified': true,
      'experience': '12 سنة',
      'services': {
        'استشارة قانونية': '500',
        'صياغة عقد': '800',
        'إقامة دعوى': '3000',
        'حضور جلسة': '600',
        'مراجعة مستندات': '300',
        'تفاوض وتسوية': '1000',
      }
    },
    {
      'name': 'أ. عمر حسن', 
      'specialty': 'القانون المدني', 
      'rating': 4.6, 
      'verified': true,
      'experience': '20 سنة',
      'services': {
        'استشارة قانونية': '250',
        'صياغة عقد': '400',
        'إقامة دعوى': '1500',
        'حضور جلسة': '300',
        'مراجعة مستندات': '150',
        'تفاوض وتسوية': '450',
      }
    },
    {
      'name': 'أ. نورا إبراهيم', 
      'specialty': 'أحوال شخصية', 
      'rating': 4.8, 
      'verified': true,
      'experience': '7 سنوات',
      'services': {
        'استشارة قانونية': '280',
        'صياغة عقد': '420',
        'إقامة دعوى': '1700',
        'حضور جلسة': '320',
        'مراجعة مستندات': '170',
        'تفاوض وتسوية': '500',
      }
    },
  ];

  // تحديث السعر بناءً على المحامي والخدمة المختارة
  void _updatePriceBasedOnSelection() {
    if (_sendOption == 2 && _selectedLawyer != null && _selectedServiceType != null) {
      final services = _selectedLawyer!['services'] as Map<String, String>?;
      if (services != null && services.containsKey(_selectedServiceType)) {
        _budgetController.text = services[_selectedServiceType]!;
      }
    }
  }

  // هل السعر مقفول؟ نعم لو اخترت محامي معين
  bool get _isPriceLocked => _sendOption == 2 && _selectedLawyer != null;

  // الحصول على السعر الحالي
  String? get _currentPrice {
    if (_sendOption == 2 && _selectedLawyer != null && _selectedServiceType != null) {
      final services = _selectedLawyer!['services'] as Map<String, String>?;
      if (services != null && services.containsKey(_selectedServiceType)) {
        return services[_selectedServiceType];
      }
    }
    return null;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  void _showLawyerPicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _LawyerPickerSheet(
        lawyers: _lawyers,
        selectedLawyer: _selectedLawyer,
        onSelect: (lawyer) {
          setState(() {
            _selectedLawyer = lawyer;
            _updatePriceBasedOnSelection();
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            // Header with gradient matching app style
            _buildAppHeader(context),
            
            // Form content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Main form card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Service type
                          _buildFormField(
                            label: 'نوع الخدمة',
                            icon: Icons.category_outlined,
                            child: _buildDropdown(
                              hint: 'اختر نوع الخدمة',
                              value: _selectedServiceType,
                              items: _serviceTypes,
                              onChanged: (value) {
                                setState(() {
                                  _selectedServiceType = value;
                                  _updatePriceBasedOnSelection();
                                });
                              },
                            ),
                          ),
                          
                          _buildDivider(),
                          
                          // Title
                          _buildFormField(
                            label: 'عنوان الطلب',
                            icon: Icons.edit_outlined,
                            child: TextField(
                              controller: _titleController,
                              decoration: _inputDecoration('مثال: استشارة بخصوص عقد عمل'),
                            ),
                          ),
                          
                          _buildDivider(),
                          
                          // Description
                          _buildFormField(
                            label: 'وصف المشكلة',
                            icon: Icons.description_outlined,
                            child: TextField(
                              controller: _descriptionController,
                              maxLines: 3,
                              decoration: _inputDecoration('اشرح مشكلتك بالتفصيل...'),
                            ),
                          ),
                          
                          _buildDivider(),
                          
                          // Region
                          _buildFormField(
                            label: 'المحافظة',
                            icon: Icons.location_on_outlined,
                            child: _buildDropdown(
                              hint: 'اختر المحافظة',
                              value: _selectedRegion,
                              items: _regions,
                              onChanged: (value) => setState(() => _selectedRegion = value),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Price & Send options card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Send option toggle
                          Row(
                            children: [
                              Icon(Icons.send_outlined, color: AppColors.gold, size: 20),
                              const SizedBox(width: 10),
                              Text(
                                'إرسال إلى',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                _buildToggleOption(1, 'كل المحامين', Icons.groups_outlined),
                                const SizedBox(width: 4),
                                _buildToggleOption(2, 'محامي محدد', Icons.person_outline),
                              ],
                            ),
                          ),
                          
                          // Lawyer picker if option 2
                          if (_sendOption == 2) ...[
                            const SizedBox(height: 16),
                            _buildLawyerSection(),
                          ],
                          
                          const SizedBox(height: 20),
                          
                          // Price section
                          Row(
                            children: [
                              Icon(
                                _isPriceLocked ? Icons.lock_outline : Icons.payments_outlined, 
                                color: _isPriceLocked ? AppColors.success : AppColors.gold, 
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                _isPriceLocked ? 'سعر الخدمة' : 'الميزانية',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              if (_isPriceLocked && _currentPrice != null) ...[
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.success.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    'محدد من المحامي',
                                    style: TextStyle(
                                      color: AppColors.success,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 14),
                          _buildPriceInput(),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Submit button
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [const Color(0xFF1A2B4A), const Color(0xFF2D4066)],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF1A2B4A).withValues(alpha: 0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Row(
                                children: [
                                  Icon(Icons.check_circle, color: Colors.white),
                                  const SizedBox(width: 10),
                                  Text('تم إرسال طلبك بنجاح!'),
                                ],
                              ),
                              backgroundColor: AppColors.success,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.send, size: 20),
                            const SizedBox(width: 10),
                            Text(
                              'إرسال الطلب',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // Header matching app style
  Widget _buildAppHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF1A2B4A),
            const Color(0xFF243656),
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A2B4A).withValues(alpha: 0.2),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
                ),
              ),
              const Spacer(),
              Column(
                children: [
                  Text(
                    'طلب خدمة جديدة',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'املأ البيانات التالية',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const SizedBox(width: 48),
            ],
          ),
          
          // Selected lawyer banner if applicable
          if (_sendOption == 2 && _selectedLawyer != null) ...[
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: AppColors.gold,
                    child: Icon(Icons.person, color: Colors.white, size: 14),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _selectedLawyer!['name'],
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.verified, color: AppColors.gold, size: 16),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
  
  // Form field wrapper
  Widget _buildFormField({required String label, required IconData icon, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.gold, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
  
  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Divider(color: Colors.grey.shade100, thickness: 1),
    );
  }
  
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
  
  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          hint: Text(hint, style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
          value: value,
          icon: Icon(Icons.keyboard_arrow_down, color: AppColors.textMuted),
          items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
  
  Widget _buildToggleOption(int value, String label, IconData icon) {
    final isSelected = _sendOption == value;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _sendOption = value;
            if (value == 1) {
              _budgetController.clear();
            } else {
              _updatePriceBasedOnSelection();
              if (_selectedLawyer == null) _showLawyerPicker();
            }
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: isSelected ? Colors.white : AppColors.textMuted),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildLawyerSection() {
    if (_selectedLawyer == null) {
      return GestureDetector(
        onTap: _showLawyerPicker,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.gold.withValues(alpha: 0.4), width: 1.5),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person_add_outlined, color: AppColors.gold, size: 28),
              ),
              const SizedBox(height: 12),
              Text(
                'اختر محامي',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'اضغط لاختيار محامي من القائمة',
                style: TextStyle(color: AppColors.textMuted, fontSize: 12),
              ),
            ],
          ),
        ),
      );
    }
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Avatar
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primary.withValues(alpha: 0.8)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    _selectedLawyer!['name'].toString().isNotEmpty 
                        ? _selectedLawyer!['name'].toString()[0] 
                        : 'م',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          _selectedLawyer!['name'],
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(Icons.verified, color: AppColors.gold, size: 16),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.gold.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _selectedLawyer!['specialty'],
                        style: TextStyle(
                          color: AppColors.gold,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          _selectedLawyer!['rating']?.toString() ?? '4.8',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Icon(Icons.work_outline, color: AppColors.textMuted, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          '${_selectedLawyer!['experience'] ?? '10'}+ سنة',
                          style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Selected badge
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check, color: AppColors.success, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Action buttons row
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _showLawyerPicker,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.swap_horiz, color: AppColors.textMuted, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          'تغيير',
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => LawyerProfileScreen(
                          lawyerName: _selectedLawyer!['name'],
                          specialty: _selectedLawyer!['specialty'],
                          rating: double.tryParse(_selectedLawyer!['rating']?.toString() ?? '4.8'),
                          isVerified: true,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person_outline, color: AppColors.primary, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          'عرض الملف',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildPriceInput() {
    if (_isPriceLocked && _currentPrice != null) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gold.withValues(alpha: 0.1), AppColors.gold.withValues(alpha: 0.05)],
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _currentPrice!,
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                ),
              ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  'جنيه',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    } else if (_isPriceLocked && _selectedServiceType == null) {
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.amber.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.info_outline, color: Colors.amber.shade700, size: 18),
            const SizedBox(width: 10),
            Text(
              'اختر نوع الخدمة أولاً لعرض السعر',
              style: TextStyle(color: Colors.amber.shade800, fontSize: 13),
            ),
          ],
        ),
      );
    }
    
    return TextField(
      controller: _budgetController,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary),
      decoration: InputDecoration(
        hintText: 'أدخل الميزانية',
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 16, fontWeight: FontWeight.normal),
        suffixText: 'جنيه',
        suffixStyle: TextStyle(color: AppColors.textMuted, fontSize: 14),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
    );
  }
}

// ============ LAWYER PICKER BOTTOM SHEET ============
class _LawyerPickerSheet extends StatefulWidget {
  final List<Map<String, dynamic>> lawyers;
  final Map<String, dynamic>? selectedLawyer;
  final Function(Map<String, dynamic>) onSelect;

  const _LawyerPickerSheet({
    required this.lawyers,
    required this.selectedLawyer,
    required this.onSelect,
  });

  @override
  State<_LawyerPickerSheet> createState() => _LawyerPickerSheetState();
}

class _LawyerPickerSheetState extends State<_LawyerPickerSheet> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filteredLawyers = widget.lawyers.where((lawyer) {
      return lawyer['name'].toString().contains(_searchQuery) ||
             lawyer['specialty'].toString().contains(_searchQuery);
    }).toList();

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header with gradient background
          Container(
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [const Color(0xFF1A2B4A), const Color(0xFF2D4066)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.people_alt_outlined, color: AppColors.gold, size: 24),
                    const SizedBox(width: 10),
                    Text(
                      'اختر المحامي',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${filteredLawyers.length} محامٍ متاح',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 16),
                
                // Search
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'ابحث باسم المحامي أو التخصص...',
                    hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
                    prefixIcon: Icon(Icons.search, color: Colors.white.withValues(alpha: 0.7)),
                    filled: true,
                    fillColor: Colors.white.withValues(alpha: 0.15),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ],
            ),
          ),
          
          // Lawyers Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.70,
              ),
              itemCount: filteredLawyers.length,
              itemBuilder: (context, index) {
                final lawyer = filteredLawyers[index];
                final isSelected = widget.selectedLawyer?['name'] == lawyer['name'];
                
                return _LawyerGridCardPicker(
                  lawyer: lawyer,
                  isSelected: isSelected,
                  onSelect: () => widget.onSelect(lawyer),
                  onViewProfile: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => LawyerProfileScreen(
                          lawyerName: lawyer['name'],
                          specialty: lawyer['specialty'],
                          rating: lawyer['rating'],
                          isVerified: lawyer['verified'] ?? false,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Enhanced Lawyer Card for the Picker Grid
class _LawyerGridCardPicker extends StatelessWidget {
  final Map<String, dynamic> lawyer;
  final bool isSelected;
  final VoidCallback onSelect;
  final VoidCallback onViewProfile;

  const _LawyerGridCardPicker({
    required this.lawyer,
    required this.isSelected,
    required this.onSelect,
    required this.onViewProfile,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelect,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppColors.gold : Colors.grey.shade200,
            width: isSelected ? 2.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected 
                  ? AppColors.gold.withValues(alpha: 0.15)
                  : Colors.black.withValues(alpha: 0.04),
              blurRadius: isSelected ? 12 : 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Selection indicator
            if (isSelected)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, size: 14, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      'تم الاختيار',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              
            // Avatar with verified badge
            Stack(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withValues(alpha: 0.7),
                      ],
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: lawyer['verified'] == true ? AppColors.gold : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      lawyer['name'].toString().length > 3 
                          ? lawyer['name'].toString().substring(3, 4)
                          : lawyer['name'].toString().substring(0, 1),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                if (lawyer['verified'] == true)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.check, size: 10, color: Colors.white),
                    ),
                  ),
              ],
            ),
            
            const SizedBox(height: 10),
            
            // Name
            Text(
              lawyer['name'],
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            
            const SizedBox(height: 4),
            
            // Specialty
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.gold.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                lawyer['specialty'],
                style: TextStyle(
                  color: AppColors.gold,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            
            const SizedBox(height: 10),
            
            // Rating
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 3),
                      Text(
                        '${lawyer['rating']}',
                        style: TextStyle(
                          color: Colors.amber.shade800,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 8),
            
            // Experience info
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.work_outline, size: 12, color: AppColors.textMuted),
                const SizedBox(width: 4),
                Text(
                  lawyer['experience'] ?? '10+ سنة',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
            
            const Spacer(),
            
            // View Profile Button
            GestureDetector(
              onTap: onViewProfile,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.person_outline, size: 14, color: AppColors.primary),
                    const SizedBox(width: 4),
                    Text(
                      'عرض الملف',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
