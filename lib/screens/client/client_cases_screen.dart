import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'case_details_screen.dart';

/// Client cases list screen - قضاياي
/// Professional Legal Theme
class ClientCasesScreen extends StatefulWidget {
  final VoidCallback? onCaseTap;

  const ClientCasesScreen({
    super.key,
    this.onCaseTap,
  });

  @override
  State<ClientCasesScreen> createState() => _ClientCasesScreenState();
}

class _ClientCasesScreenState extends State<ClientCasesScreen> {
  int _selectedFilter = 0;

  final List<Map<String, dynamic>> _cases = [
    {
      'id': '1',
      'title': 'قضية نفقة',
      'caseNumber': '1234/2024',
      'lawyer': 'أ. محمد عبدالله',
      'nextSession': '20 ديسمبر 2024',
      'status': 'جارية',
      'statusColor': Colors.green,
    },
    {
      'id': '2',
      'title': 'نزاع عقاري',
      'caseNumber': '5678/2024',
      'lawyer': 'أ. سارة أحمد',
      'nextSession': '22 ديسمبر 2024',
      'status': 'جارية',
      'statusColor': Colors.green,
    },
    {
      'id': '3',
      'title': 'قضية أحوال شخصية',
      'caseNumber': '3456/2024',
      'lawyer': 'أ. فاطمة علي',
      'nextSession': '15 يناير 2025',
      'status': 'مؤجلة',
      'statusColor': Colors.orange,
    },
    {
      'id': '4',
      'title': 'قضية عمالية',
      'caseNumber': '9012/2024',
      'lawyer': 'أ. أحمد سمير',
      'nextSession': 'انتهت',
      'status': 'منتهية',
      'statusColor': Colors.grey,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            // Gradient Header with stats
            _buildHeader(context),
            
            // Filter chips
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _buildFilterChip('الكل', 0, _cases.length),
                  const SizedBox(width: 8),
                  _buildFilterChip('جارية', 1, _cases.where((c) => c['status'] == 'جارية').length),
                  const SizedBox(width: 8),
                  _buildFilterChip('مؤجلة', 2, _cases.where((c) => c['status'] == 'مؤجلة').length),
                  const SizedBox(width: 8),
                  _buildFilterChip('منتهية', 3, _cases.where((c) => c['status'] == 'منتهية').length),
                ],
              ),
            ),
            
            // Cases list
            Expanded(
              child: _filteredCases.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _filteredCases.length,
                      itemBuilder: (context, index) {
                        final caseData = _filteredCases[index];
                        return _CaseCard(
                          caseData: caseData,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => CaseDetailsScreen(
                                  caseId: caseData['id'],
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
      ),
    );
  }
  
  Widget _buildHeader(BuildContext context) {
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
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.gavel, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'خدماتي',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'تابع قضاياك النشطة',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.search, color: Colors.white, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Stats row
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildHeaderStat('${_cases.length}', 'إجمالي', Icons.folder_outlined),
                Container(width: 1, height: 30, color: Colors.white.withValues(alpha: 0.2)),
                _buildHeaderStat('${_cases.where((c) => c['status'] == 'جارية').length}', 'جارية', Icons.play_circle_outline),
                Container(width: 1, height: 30, color: Colors.white.withValues(alpha: 0.2)),
                _buildHeaderStat('1', 'جلسة قريبة', Icons.calendar_today),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildHeaderStat(String value, String label, IconData icon) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.gold, size: 16),
            const SizedBox(width: 6),
            Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
  
  Widget _buildFilterChip(String label, int index, int count) {
    final isSelected = _selectedFilter == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedFilter = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                '$count',
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white.withValues(alpha: 0.8) : AppColors.textMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.gavel, size: 48, color: AppColors.gold),
          ),
          const SizedBox(height: 20),
          Text(
            'لا توجد قضايا',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'ستظهر قضاياك هنا',
            style: TextStyle(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> get _filteredCases {
    if (_selectedFilter == 0) return _cases;
    final filterStatus = ['', 'جارية', 'مؤجلة', 'منتهية'][_selectedFilter];
    return _cases.where((c) => c['status'] == filterStatus).toList();
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 10),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.gold.withValues(alpha: 0.3),
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ] : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.primary,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _CaseCard extends StatelessWidget {
  final Map<String, dynamic> caseData;
  final VoidCallback onTap;

  const _CaseCard({required this.caseData, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(Icons.gavel, color: AppColors.gold, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        caseData['title'],
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'رقم: ${caseData['caseNumber']}',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: (caseData['statusColor'] as Color).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: caseData['statusColor'],
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        caseData['status'],
                        style: TextStyle(
                          color: caseData['statusColor'],
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Divider(height: 1),
            const SizedBox(height: 14),
            Row(
              children: [
                Icon(Icons.person, color: AppColors.textMuted, size: 16),
                const SizedBox(width: 6),
                Text(
                  caseData['lawyer'],
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 13,
                  ),
                ),
                const Spacer(),
                Icon(Icons.calendar_today, color: AppColors.gold, size: 14),
                const SizedBox(width: 6),
                Text(
                  caseData['nextSession'],
                  style: TextStyle(
                    color: AppColors.gold,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
