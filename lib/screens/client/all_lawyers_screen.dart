import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_logo.dart';
import 'lawyer_profile_screen.dart';

/// All Lawyers Screen - جميع المحامين
/// Shows all lawyers on the platform with search and filters
class AllLawyersScreen extends StatefulWidget {
  const AllLawyersScreen({super.key});

  @override
  State<AllLawyersScreen> createState() => _AllLawyersScreenState();
}

class _AllLawyersScreenState extends State<AllLawyersScreen> {
  String _selectedFilter = 'الكل';
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _lawyers = [
    {'name': 'أ. محمد أحمد', 'specialty': 'قانون الأسرة', 'rating': 4.9, 'verified': true, 'experience': '15 سنة', 'cases': 120},
    {'name': 'أ. سارة خالد', 'specialty': 'قانون العمل', 'rating': 4.8, 'verified': true, 'experience': '10 سنوات', 'cases': 85},
    {'name': 'أ. أحمد محمود', 'specialty': 'القانون الجنائي', 'rating': 4.7, 'verified': false, 'experience': '8 سنوات', 'cases': 65},
    {'name': 'أ. فاطمة علي', 'specialty': 'قانون الشركات', 'rating': 4.9, 'verified': true, 'experience': '12 سنة', 'cases': 95},
    {'name': 'أ. عمر حسن', 'specialty': 'القانون المدني', 'rating': 4.6, 'verified': true, 'experience': '20 سنة', 'cases': 200},
    {'name': 'أ. نورا إبراهيم', 'specialty': 'أحوال شخصية', 'rating': 4.8, 'verified': true, 'experience': '7 سنوات', 'cases': 55},
    {'name': 'أ. كريم سعيد', 'specialty': 'قانون التجارة', 'rating': 4.5, 'verified': false, 'experience': '5 سنوات', 'cases': 40},
    {'name': 'أ. منى عبدالله', 'specialty': 'قانون العمل', 'rating': 4.7, 'verified': true, 'experience': '11 سنة', 'cases': 78},
    {'name': 'أ. يوسف رضا', 'specialty': 'القانون الجنائي', 'rating': 4.8, 'verified': true, 'experience': '14 سنة', 'cases': 110},
    {'name': 'أ. ليلى محمود', 'specialty': 'قانون الأسرة', 'rating': 4.6, 'verified': false, 'experience': '6 سنوات', 'cases': 45},
  ];

  final List<String> _filters = ['الكل', 'أحوال شخصية', 'قانون عمل', 'مدني', 'جنائي', 'شركات'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_forward_ios, color: AppColors.primary, size: 20),
        ),
        title: Text(
          'جميع المحامين',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'ابحث باسم المحامي أو التخصص',
                hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                prefixIcon: Icon(Icons.search, color: Colors.grey.shade400),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          
          // Filters
          SizedBox(
            height: 36,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final isSelected = filter == _selectedFilter;
                return GestureDetector(
                  onTap: () => setState(() => _selectedFilter = filter),
                  child: Container(
                    margin: const EdgeInsets.only(left: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isSelected ? AppColors.primary : Colors.grey.shade300,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        filter,
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.textMuted,
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Results count
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  '${_lawyers.length} محامٍ متاح',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 13,
                  ),
                ),
                const Spacer(),
                Icon(Icons.sort, size: 16, color: AppColors.textMuted),
                const SizedBox(width: 4),
                Text(
                  'الأعلى تقييماً',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          // Lawyers Grid (2 columns)
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: _lawyers.length,
              itemBuilder: (context, index) {
                return _LawyerGridCard(lawyer: _lawyers[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LawyerGridCard extends StatelessWidget {
  final Map<String, dynamic> lawyer;

  const _LawyerGridCard({required this.lawyer});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => LawyerProfileScreen(
              lawyerName: lawyer['name'],
              specialty: lawyer['specialty'],
              rating: lawyer['rating'],
              isVerified: lawyer['verified'],
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          children: [
            // Avatar with verified badge
            Stack(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: lawyer['verified'] ? AppColors.gold : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      lawyer['name'].toString().substring(3, 4),
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                if (lawyer['verified'])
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
            
            const SizedBox(height: 12),
            
            // Name
            Text(
              lawyer['name'],
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            
            const SizedBox(height: 4),
            
            // Specialty
            Text(
              lawyer['specialty'],
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 11,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 10),
            
            // Rating
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.amber.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    '${lawyer['rating']}',
                    style: const TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            
            const Spacer(),
            
            // Experience & Cases
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.work_outline, size: 12, color: AppColors.textMuted),
                const SizedBox(width: 4),
                Text(
                  lawyer['experience'],
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 10,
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
