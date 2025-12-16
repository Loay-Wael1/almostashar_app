import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'all_lawyers_screen.dart';
import 'my_requests_screen.dart';
import 'request_details_screen.dart';
import 'client_ai_assistant_screen.dart';
import 'create_request_screen.dart';
import 'notifications_screen.dart';
import 'lawyer_profile_screen.dart';
import 'client_account_screen.dart';

/// Client Home Screen - الرئيسية (عميل)
/// Complete redesign with 7 sections
class ClientHomeScreen extends StatelessWidget {
  final VoidCallback? onViewCases;
  final VoidCallback? onViewChats;
  final VoidCallback? onCaseTap;

  const ClientHomeScreen({
    super.key,
    this.onViewCases,
    this.onViewChats,
    this.onCaseTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Header with greeting
                  _buildHeader(context),
                  
                  // 2. Search bar with filters
                  _buildSearchSection(context),
                  
                  const SizedBox(height: 24),
                  
                  // 3. Featured Lawyers Section
                  _buildFeaturedLawyers(context),
                  
                  const SizedBox(height: 24),
                  
                  // 4. Legal Services Section
                  _buildServicesSection(context),
                  
                  const SizedBox(height: 24),
                  
                  // 5. AI Assistant Banner (small intro)
                  _buildAIBanner(context),
                  
                  const SizedBox(height: 24),
                  
                  // 7. Recent Updates Timeline
                  _buildTimelineSection(context),
                  
                  const SizedBox(height: 100), // Bottom padding for nav
                ],
              ),
            ),
            
            // Floating AI Assistant Button
            Positioned(
              left: 20,
              bottom: 20,
              child: _buildFloatingAIButton(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingAIButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const ClientAIAssistantScreen()),
        );
      },
      child: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.gold,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.smart_toy_outlined, color: AppColors.primary, size: 16),
          ),
        ),
      ),
    );
  }

  // ============ 1. HEADER ============
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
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
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A2B4A).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top row with logo and avatar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // App branding
              Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Image.asset(
                          'assets/logo.png',
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Icon(Icons.balance, color: AppColors.primary),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'المستشار',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              
              // Notifications and Avatar
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Stack(
                        children: [
                          Icon(Icons.notifications_outlined, color: Colors.white, size: 22),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => ClientAccountScreen()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.gold, width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, color: AppColors.primary, size: 22),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Greeting - Modern minimal design
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'مرحباً، أحمد',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'كيف يمكننا مساعدتك اليوم؟',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============ 2. SEARCH SECTION ============
  Widget _buildSearchSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Search bar
          Transform.translate(
            offset: const Offset(0, -20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: AppColors.textMuted),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'ابحث عن محامٍ أو خدمة قانونية',
                        hintStyle: TextStyle(color: Colors.grey.shade400),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.tune, color: AppColors.gold, size: 20),
                  ),
                ],
              ),
            ),
          ),
          
          // Filter chips
          Transform.translate(
            offset: const Offset(0, -10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(label: 'الكل', isSelected: true),
                  _FilterChip(label: 'أحوال شخصية'),
                  _FilterChip(label: 'قانون عمل'),
                  _FilterChip(label: 'مدني'),
                  _FilterChip(label: 'جنائي'),
                  _FilterChip(label: 'شركات'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============ 3. FEATURED LAWYERS ============
  Widget _buildFeaturedLawyers(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _SectionTitle(title: 'محامون متميّزون'),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AllLawyersScreen()),
                  );
                },
                child: Text('عرض الكل', style: TextStyle(color: AppColors.gold)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              _LawyerCard(
                name: 'أ. محمد أحمد',
                specialty: 'قانون الأسرة',
                rating: 4.9,
                isVerified: true,
              ),
              _LawyerCard(
                name: 'أ. سارة خالد',
                specialty: 'قانون العمل',
                rating: 4.8,
                isVerified: true,
              ),
              _LawyerCard(
                name: 'أ. أحمد محمود',
                specialty: 'القانون الجنائي',
                rating: 4.7,
                isVerified: false,
              ),
              _LawyerCard(
                name: 'أ. فاطمة علي',
                specialty: 'قانون الشركات',
                rating: 4.9,
                isVerified: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ============ 4. SERVICES SECTION ============
  Widget _buildServicesSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(title: 'الخدمات القانونية'),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.3,
            children: [
              _ServiceCard(
                icon: Icons.chat_bubble_outline,
                title: 'استشارة قانونية',
                subtitle: 'تحدث مع محامٍ الآن',
                onTap: () => _openCreateRequest(context, 'استشارة قانونية'),
              ),
              _ServiceCard(
                icon: Icons.description_outlined,
                title: 'صياغة عقد',
                subtitle: 'عقود قانونية موثقة',
                onTap: () => _openCreateRequest(context, 'صياغة عقد'),
              ),
              _ServiceCard(
                icon: Icons.gavel,
                title: 'إقامة دعوى',
                subtitle: 'رفع قضية جديدة',
                onTap: () => _openCreateRequest(context, 'إقامة دعوى'),
              ),
              _ServiceCard(
                icon: Icons.calendar_today_outlined,
                title: 'حضور جلسة',
                subtitle: 'تمثيل قانوني',
                onTap: () => _openCreateRequest(context, 'حضور جلسة'),
              ),
              _ServiceCard(
                icon: Icons.article_outlined,
                title: 'مراجعة مستندات',
                subtitle: 'فحص وتدقيق قانوني',
                onTap: () => _openCreateRequest(context, 'مراجعة مستندات'),
              ),
              _ServiceCard(
                icon: Icons.handshake_outlined,
                title: 'تفاوض وتسوية',
                subtitle: 'حل النزاعات ودياً',
                onTap: () => _openCreateRequest(context, 'تفاوض وتسوية'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _openCreateRequest(BuildContext context, String serviceType) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CreateRequestScreen(preSelectedService: serviceType),
      ),
    );
  }

  // ============ 5. AI BANNER ============
  Widget _buildAIBanner(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Main Card
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ClientAIAssistantScreen()),
              );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF1A2B4A),
                    const Color(0xFF0D1B2A),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1A2B4A).withValues(alpha: 0.3),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // AI Icon
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.gold,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.psychology_alt,
                      color: AppColors.primary,
                      size: 38,
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Title
                  Text(
                    'المستشار الذكي',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Subtitle
                  Text(
                    'مساعدك القانوني المدعوم بالذكاء الاصطناعي\nمُدرَّب على القوانين واللوائح المصرية',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Features Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildAIFeature(Icons.flash_on, 'رد فوري'),
                      Container(
                        width: 1,
                        height: 24,
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                      _buildAIFeature(Icons.lock_outline, 'محادثة آمنة'),
                      Container(
                        width: 1,
                        height: 24,
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                      _buildAIFeature(Icons.all_inclusive, 'مجاني'),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // CTA Button
                  Container(
                    width: double.infinity,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.gold, AppColors.goldDark],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.chat, color: AppColors.primary, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            'ابدأ محادثة الآن',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Disclaimer
          Text(
            'ملاحظة: المستشار الذكي يقدم إرشادات عامة ولا يغني عن استشارة محامٍ متخصص',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textLight,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIFeature(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: AppColors.gold, size: 20),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.8),
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  // ============ 6. REQUESTS SECTION ============
  Widget _buildRequestsSection(BuildContext context) {
    final requests = [
      {'title': 'طلب استشارة في قانون العمل', 'status': 'offers', 'offers': 3},
      {'title': 'صياغة عقد إيجار تجاري', 'status': 'waiting', 'offers': 0},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _SectionTitle(title: 'طلباتي وعروض المحامين'),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const MyRequestsScreen()),
                  );
                },
                child: Text('عرض الكل', style: TextStyle(color: AppColors.gold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Summary card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.gold.withValues(alpha: 0.15),
                  AppColors.gold.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.gold.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.assignment, color: AppColors.gold, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'لديك ٢ طلب خدمة مفتوح',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '٣ عروض جديدة من محامين',
                        style: TextStyle(
                          color: AppColors.gold,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_back_ios, size: 16, color: AppColors.textMuted),
              ],
            ),
          ),
          
          const SizedBox(height: 14),
          
          // Recent requests
          ...requests.map((request) => _RequestMiniCard(
            title: request['title'] as String,
            status: request['status'] as String,
            offers: request['offers'] as int,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const RequestDetailsScreen(requestId: '1'),
                ),
              );
            },
          )),
        ],
      ),
    );
  }

  // ============ 7. TIMELINE SECTION ============
  Widget _buildTimelineSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _SectionTitle(title: 'آخر التحديثات في قضاياك'),
              TextButton(
                onPressed: () {},
                child: Text('عرض الكل', style: TextStyle(color: AppColors.gold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _TimelineItem(
            date: 'اليوم، 10:30 ص',
            title: 'قضية نفقة - رقم 1234',
            description: 'تم إضافة مذكرة جديدة من المحامي',
            icon: Icons.note_add,
            color: Colors.blue,
          ),
          _TimelineItem(
            date: 'أمس، 3:45 م',
            title: 'قضية ميراث - رقم 5678',
            description: 'تم تحميل مستند جديد في القضية',
            icon: Icons.upload_file,
            color: Colors.green,
          ),
          _TimelineItem(
            date: '12 ديسمبر',
            title: 'قضية عمل - رقم 9012',
            description: 'تم تحديد جلسة بتاريخ 20 ديسمبر',
            icon: Icons.event,
            color: Colors.orange,
            isLast: true,
          ),
        ],
      ),
    );
  }
}

// ============ HELPER WIDGETS ============

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  
  const _FilterChip({required this.label, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? AppColors.primary : Colors.grey.shade300,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.textMuted,
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}

class _LawyerCard extends StatelessWidget {
  final String name;
  final String specialty;
  final double rating;
  final bool isVerified;

  const _LawyerCard({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.isVerified,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => LawyerProfileScreen(
              lawyerName: name,
              specialty: specialty,
              rating: rating,
              isVerified: isVerified,
            ),
          ),
        );
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(left: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                  child: Icon(Icons.person, size: 40, color: AppColors.primary),
                ),
                if (isVerified)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check, size: 12, color: Colors.white),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              name,
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              specialty,
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  rating.toString(),
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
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

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: AppColors.gold.withValues(alpha: 0.2),
        highlightColor: AppColors.gold.withValues(alpha: 0.1),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.gold.withValues(alpha: 0.15),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha: 0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.gold, size: 24),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String date;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final bool isLast;

  const _TimelineItem({
    required this.date,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: Colors.grey.shade200,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RequestMiniCard extends StatelessWidget {
  final String title;
  final String status;
  final int offers;
  final VoidCallback onTap;

  const _RequestMiniCard({
    required this.title,
    required this.status,
    required this.offers,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _getStatusColor().withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(_getStatusIcon(), color: _getStatusColor(), size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: _getStatusColor().withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          _getStatusText(),
                          style: TextStyle(
                            color: _getStatusColor(),
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      if (offers > 0) ...[
                        const SizedBox(width: 8),
                        Text(
                          '$offers عروض',
                          style: TextStyle(
                            color: AppColors.gold,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_back_ios, size: 14, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor() {
    switch (status) {
      case 'waiting':
        return Colors.orange;
      case 'offers':
        return Colors.blue;
      default:
        return AppColors.textMuted;
    }
  }

  IconData _getStatusIcon() {
    switch (status) {
      case 'waiting':
        return Icons.hourglass_empty;
      case 'offers':
        return Icons.local_offer;
      default:
        return Icons.help_outline;
    }
  }

  String _getStatusText() {
    switch (status) {
      case 'waiting':
        return 'في انتظار العروض';
      case 'offers':
        return 'استلمت عروض';
      default:
        return 'غير محدد';
    }
  }
}
