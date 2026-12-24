import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'welcome_screen.dart';

void main() {
  runApp(const SportsActivitiesApp());
}

/// ============================================================================
/// 1. نماذج البيانات ونظام الهوية اللونية الديناميكية (60-30-10 Color System)
/// ============================================================================

class ActivityThemePalette {
  final Color primary;      // 30% اللون الأساسي للنشاط
  final Color secondary;    // لون التدرج الثانوي
  final Color accent;       // 10% لون التمييز والأزرار الرئيسية (CTA)
  final Color accentText;   // لون النص فوق زر التمييز
  final Color bgTint;       // 60% لون الخلفية الهادئ والمريح للعين
  final Color surfaceSoft;  // لون الحاويات والشارات الثانوية
  final Color cardBg;       // لون البطاقات المرتفعة
  final Color textMain;     // لون العناوين والنصوص الأساسية
  final Color textMuted;    // لون النصوص الفرعية

  const ActivityThemePalette({
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.accentText,
    required this.bgTint,
    required this.surfaceSoft,
    this.cardBg = Colors.white,
    required this.textMain,
    required this.textMuted,
  });
}

class ActivityGroupModel {
  final String id;
  final String title;
  final String schedule;
  final int members;
  final int maxMembers;
  final String tag;
  final String location;
  final String coverUrl;

  const ActivityGroupModel({
    required this.id,
    required this.title,
    required this.schedule,
    required this.members,
    required this.maxMembers,
    required this.tag,
    required this.location,
    required this.coverUrl,
  });
}

class ActivityModel {
  final String id;
  final String name;
  final IconData icon;
  final ActivityThemePalette theme;
  final String category;
  final String title;
  final String locationSub;
  final String rating;
  final String reviewsCount;
  final String heroImgUrl;
  final String duration;
  final String level;
  final String locationShort;
  final String price;
  final String description;
  final List<String> equipment;
  final List<ActivityGroupModel> groups;

  const ActivityModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.theme,
    required this.category,
    required this.title,
    required this.locationSub,
    required this.rating,
    required this.reviewsCount,
    required this.heroImgUrl,
    required this.duration,
    required this.level,
    required this.locationShort,
    required this.price,
    required this.description,
    required this.equipment,
    required this.groups,
  });
}

String activityGlyph(String id) {
  switch (id) {
    case 'horseback':
      return '🐎';
    case 'cycling':
      return '🚴';
    case 'swimming':
      return '🏊';
    case 'climbing':
      return '🧗';
    case 'archery':
      return '🔫';
    case 'paragliding':
      return '🪂';
    default:
      return '★';
  }
}

/// ============================================================================
/// 2. بيانات الأنشطة الستة (ركوب الخيل، الدراجات، السباحة، التسلق، الرماية، الطيران)
/// ============================================================================

final List<ActivityModel> kActivitiesData = [
  // 1. ركوب الخيل
  ActivityModel(
    id: 'horseback',
    name: 'ركوب الخيل',
    icon: Icons.emoji_events_rounded,
    theme: const ActivityThemePalette(
      primary: Color(0xFF5C3A21),     // بني السرج (30%)
      secondary: Color(0xFF1F4532),   // أخضر غابي
      accent: Color(0xFFC59B6D),      // ذهبي دافئ (10%)
      accentText: Colors.white,
      bgTint: Color(0xFFF7F3EB),      // بيج رملي (60%)
      surfaceSoft: Color(0xFFE8DFD1),
      textMain: Color(0xFF1E1B18),
      textMuted: Color(0xFF6B635B),
    ),
    category: 'فروسية وطبيعة',
    title: 'مسار الفروسية بين الواحات والغابات',
    locationSub: 'محمية الوادي الأخضر - إسطبلات الأصايل',
    rating: '4.9',
    reviewsCount: '164',
    heroImgUrl: 'https://images.unsplash.com/photo-1553284965-83fd3e82fa5a?auto=format&fit=crop&w=1000&q=80',
    duration: 'ساعتان',
    level: 'جميع المستويات',
    locationShort: 'المسار الغابي',
    price: '350 ر.س',
    description:
        'انطلق في رحلة فروسية استثنائية على صهوة الخيول العربية الأصيلة عبر المسارات الطبيعية المظللة بالأشجار والكثبان الهادئة، مع تدريب تمهيدي وإشراف نخبة من الفرسان المعتمدين.',
    equipment: ['خوذة أمان احترافية', 'سرج جلدي مريح', 'مدرب مرافق', 'ضيافة عربية أصيلة', 'تأمين شامل'],
    groups: [
      ActivityGroupModel(
        id: 'hb-1',
        title: 'فرسان الفجر في الوادي',
        schedule: 'السبت • 6:30 صباحاً',
        members: 14,
        maxMembers: 18,
        tag: 'نهاية الأسبوع',
        location: 'إسطبلات الواحة',
        coverUrl: 'https://images.unsplash.com/photo-1598974357801-cbca100e65d3?auto=format&fit=crop&w=800&q=80',
      ),
      ActivityGroupModel(
        id: 'hb-2',
        title: 'أساسيات التوازن والتحكم للمبتدئين',
        schedule: 'الثلاثاء والخميس • 4:30 عصراً',
        members: 9,
        maxMembers: 12,
        tag: 'للمبتدئين',
        location: 'الميدان الداخلي المظلل',
        coverUrl: 'https://images.unsplash.com/photo-1534773728080-33d31da27ae5?auto=format&fit=crop&w=800&q=80',
      ),
      ActivityGroupModel(
        id: 'hb-3',
        title: 'نخبة قفز الحواجز والمسارات الطويلة',
        schedule: 'الجمعة • 4:00 عصراً',
        members: 11,
        maxMembers: 14,
        tag: 'محترفين',
        location: 'مضمار الفروسية الملكي',
        coverUrl: 'https://images.unsplash.com/photo-1551884831-bbf3cdc6469e?auto=format&fit=crop&w=800&q=80',
      ),
    ],
  ),

  // 2. ركوب الدراجات
  ActivityModel(
    id: 'cycling',
    name: 'ركوب الدراجات',
    icon: Icons.directions_bike_rounded,
    theme: const ActivityThemePalette(
      primary: Color(0xFF0F2537),     // كحلي عميق (30%)
      secondary: Color(0xFF1B5E7A),   // أزرق بحري
      accent: Color(0xFF2CA6A4),      // أخضر مائي (10%)
      accentText: Colors.white,
      bgTint: Color(0xFFF2F7F9),      // ضبابي ناعم (60%)
      surfaceSoft: Color(0xFFDFECEF),
      textMain: Color(0xFF0F2537),
      textMuted: Color(0xFF536B78),
    ),
    category: 'تحمل وانطلاق',
    title: 'جولة الدراجات الهوائية على الكورنيش الساحلي',
    locationSub: 'المسار البحري المفتوح - الواجهة الشمالية',
    rating: '4.8',
    reviewsCount: '215',
    heroImgUrl: 'https://images.unsplash.com/photo-1541625602330-2277a4c46182?auto=format&fit=crop&w=1000&q=80',
    duration: '3 ساعات',
    level: 'متوسط',
    locationShort: 'المسار الساحلي',
    price: '180 ر.س',
    description:
        'استمتع بالقيادة الانسيابية على مسارات الدراجات المخصصة بمحاذاة البحر، مع دراجات كربون خفيفة الوزن ودعم فني مستمر يضمن لك تجربة رياضية مفعمة بالحيوية.',
    equipment: ['دراجة طريق كربون', 'خوذة ديناميكية', 'قارورة ترطيب', 'سيارة دعم فني', 'سترة عاكسة'],
    groups: [
      ActivityGroupModel(
        id: 'cy-1',
        title: 'فريق نسيم البحر الصباحي (40 كم)',
        schedule: 'السبت • 6:00 صباحاً',
        members: 24,
        maxMembers: 30,
        tag: 'نهاية الأسبوع',
        location: 'نقطة انطلاق المارينا',
        coverUrl: 'https://images.unsplash.com/photo-1517649763962-0c623066013b?auto=format&fit=crop&w=800&q=80',
      ),
      ActivityGroupModel(
        id: 'cy-2',
        title: 'جولة المسار الآمن للمبتدئين',
        schedule: 'الأربعاء • 5:30 مساءً',
        members: 16,
        maxMembers: 20,
        tag: 'للمبتدئين',
        location: 'حديقة الواجهة البحرية',
        coverUrl: 'https://images.unsplash.com/photo-1507035895480-2b3156c31fc8?auto=format&fit=crop&w=800&q=80',
      ),
    ],
  ),

  // 3. السباحة
  ActivityModel(
    id: 'swimming',
    name: 'السباحة',
    icon: Icons.pool_rounded,
    theme: const ActivityThemePalette(
      primary: Color(0xFF0A4D68),     // أزرق محيطي (30%)
      secondary: Color(0xFF088395),   // أزرق سماوي
      accent: Color(0xFF05BFDB),      // تركواز مشرق (10%)
      accentText: Color(0xFF06283D),
      bgTint: Color(0xFFF0FAFC),      // مائي فاتح (60%)
      surfaceSoft: Color(0xFFD9F1F6),
      textMain: Color(0xFF083344),
      textMuted: Color(0xFF4B7482),
    ),
    category: 'رياضات مائية',
    title: 'السباحة الحرة وتقنيات التنفس في المسبح الأولمبي',
    locationSub: 'نادي المرجان المائي - المسبح البانورامي',
    rating: '4.9',
    reviewsCount: '192',
    heroImgUrl: 'https://images.unsplash.com/photo-1530549387789-4c1017266635?auto=format&fit=crop&w=1000&q=80',
    duration: '90 دقيقة',
    level: 'جميع المستويات',
    locationShort: 'المسبح الأولمبي',
    price: '220 ر.س',
    description:
        'حسّن كفاءتك المائية ومرونة جسمك في مياه نقية معتدلة الحرارة، بإشراف مدربي سباحة دوليين يركزون على انسيابية الحركة وتنظيم التنفس بأسلوب مريح واحترافي.',
    equipment: ['نظارات سباحة احترافية', 'قبعة سيليكون', 'لوح طفو تدريبي', 'مناشف فاخرة', 'خزانة خاصة'],
    groups: [
      ActivityGroupModel(
        id: 'sw-1',
        title: 'نادي السباحة الصباحية واللياقة',
        schedule: 'الأحد والثلاثاء • 7:00 صباحاً',
        members: 18,
        maxMembers: 22,
        tag: 'نهاية الأسبوع',
        location: 'المسبح الأولمبي الداخلي',
        coverUrl: 'https://images.unsplash.com/photo-1519315901367-f34ff9154487?auto=format&fit=crop&w=800&q=80',
      ),
      ActivityGroupModel(
        id: 'sw-2',
        title: 'تعلّم السباحة وكسر رهبة الماء',
        schedule: 'الإثنين والأربعاء • 5:00 مساءً',
        members: 8,
        maxMembers: 10,
        tag: 'للمبتدئين',
        location: 'حوض التدريب الدافئ',
        coverUrl: 'https://images.unsplash.com/photo-1560090995-01632a28895b?auto=format&fit=crop&w=800&q=80',
      ),
    ],
  ),

  // 4. التسلق
  ActivityModel(
    id: 'climbing',
    name: 'التسلق',
    icon: Icons.terrain_rounded,
    theme: const ActivityThemePalette(
      primary: Color(0xFF4A3525),     // بني صخري (30%)
      secondary: Color(0xFF7C583A),   // رملي دافئ
      accent: Color(0xFFC85A32),      // برتقالي ترابي (10%)
      accentText: Colors.white,
      bgTint: Color(0xFFF9F5F0),      // كريمي رملي (60%)
      surfaceSoft: Color(0xFFE6D5B8),
      textMain: Color(0xFF2B1F16),
      textMuted: Color(0xFF726052),
    ),
    category: 'مغامرة وتحدي',
    title: 'تسلق الجروف الصخرية والمسارات الجبلية',
    locationSub: 'جبال طويق - قطاع المنحدرات الرملية',
    rating: '4.9',
    reviewsCount: '143',
    heroImgUrl: 'https://images.unsplash.com/photo-1522163182402-834f871fd851?auto=format&fit=crop&w=1000&q=80',
    duration: '4 ساعات',
    level: 'متوسط إلى متقدم',
    locationShort: 'الجرف الصخري',
    price: '390 ر.س',
    description:
        'اختبر قوتك الذهنية والبدنية في تسلق التكوينات الصخرية الطبيعية المذهلة مع تأمين بالحبال الديناميكية وإشراف خبراء تسلق معتمدين دولياً.',
    equipment: ['حزام أمان (Harness)', 'حبال ديناميكية معتمدة', 'أحذية تسلق خاصة', 'طباشير قبضة', 'خوذة حماية'],
    groups: [
      ActivityGroupModel(
        id: 'cl-1',
        title: 'مغامرو قمم طويق - نهاية الأسبوع',
        schedule: 'الجمعة • 7:00 صباحاً',
        members: 10,
        maxMembers: 12,
        tag: 'نهاية الأسبوع',
        location: 'وادي الصخور الحمراء',
        coverUrl: 'https://images.unsplash.com/photo-1564769662533-4f00a87b4056?auto=format&fit=crop&w=800&q=80',
      ),
      ActivityGroupModel(
        id: 'cl-2',
        title: 'أساسيات التسلق الداخلي والعقد الآمنة',
        schedule: 'الإثنين • 6:30 مساءً',
        members: 12,
        maxMembers: 15,
        tag: 'للمبتدئين',
        location: 'صالة الجدار الصخري',
        coverUrl: 'https://images.unsplash.com/photo-1516592673884-4a382d1124c2?auto=format&fit=crop&w=800&q=80',
      ),
    ],
  ),

  // 5. الرماية
  ActivityModel(
    id: 'archery',
    name: 'الرماية',
    icon: Icons.gps_fixed_rounded,
    theme: const ActivityThemePalette(
      primary: Color(0xFF131E3A),     // كحلي ليلي (30%)
      secondary: Color(0xFF243665),   // أزرق داكن
      accent: Color(0xFFD96B27),      // برتقالي عنبري (10%)
      accentText: Colors.white,
      bgTint: Color(0xFFF6F6F9),      // عاجي هادئ (60%)
      surfaceSoft: Color(0xFFEAE6DA),
      textMain: Color(0xFF131E3A),
      textMuted: Color(0xFF5C6274),
    ),
    category: 'تركيز ودقة',
    title: 'رماية القوس والسهم الأولمبي والتقليدي',
    locationSub: 'ميدان النخبة للرماية - الصالة الملكية',
    rating: '4.9',
    reviewsCount: '178',
    heroImgUrl: 'https://images.unsplash.com/photo-1511379938547-c1f69419868d?auto=format&fit=crop&w=1000&q=80',
    duration: '90 دقيقة',
    level: 'جميع المستويات',
    locationShort: 'الميدان المغلق',
    price: '260 ر.س',
    description:
        'أتقن فنون التركيز الذهني والثبات مع تجربة رماية احترافية بالأقواس الأولمبية والتقليدية، في ميدان مجهز بأهداف إلكترونية دقيقة ومدربين متخصصين.',
    equipment: ['قوس أولمبي معاير', 'سهام كربون متوازنة', 'واقي ذراع وأصابع', 'هدف إلكتروني', 'جلسة تقييم دقة'],
    groups: [
      ActivityGroupModel(
        id: 'ar-1',
        title: 'بطولة الدقة الأسبوعية (مسافة 30م)',
        schedule: 'الخميس • 7:30 مساءً',
        members: 16,
        maxMembers: 20,
        tag: 'نهاية الأسبوع',
        location: 'ميدان النخبة الرئيسي',
        coverUrl: 'https://images.unsplash.com/photo-1547347298-4074fc3086f0?auto=format&fit=crop&w=800&q=80',
      ),
      ActivityGroupModel(
        id: 'ar-2',
        title: 'مدخل إلى الرماية بالقوس الأولمبي',
        schedule: 'الثلاثاء • 6:00 مساءً',
        members: 10,
        maxMembers: 12,
        tag: 'للمبتدئين',
        location: 'صالة التدريب (18 متر)',
        coverUrl: 'https://images.unsplash.com/photo-1511379938547-c1f69419868d?auto=format&fit=crop&w=800&q=80',
      ),
    ],
  ),

  // 6. الطيران الشراعي
  ActivityModel(
    id: 'paragliding',
    name: 'الطيران الشراعي',
    icon: Icons.paragliding_rounded,
    theme: const ActivityThemePalette(
      primary: Color(0xFF0D2C54),     // أزرق عميق (30%)
      secondary: Color(0xFF2B7DE9),   // أزرق سماوي
      accent: Color(0xFFF26419),      // برتقالي الغروب (10%)
      accentText: Colors.white,
      bgTint: Color(0xFFF3F8FE),      // سماوي ناعم (60%)
      surfaceSoft: Color(0xFFDCEBFC),
      textMain: Color(0xFF0D2C54),
      textMuted: Color(0xFF536D8E),
    ),
    category: 'تحليق وحرية',
    title: 'التحليق الشراعي المزدوج فوق المرتفعات الخضراء',
    locationSub: 'مرتفعات السودة - منصة الإقلاع الجبلية',
    rating: '5.0',
    reviewsCount: '241',
    heroImgUrl: 'https://images.unsplash.com/photo-1503220317375-aaad61436b1b?auto=format&fit=crop&w=1000&q=80',
    duration: '45 دقيقة تحليق',
    level: 'لا يتطلب خبرة',
    locationShort: 'قمة الجبل',
    price: '580 ر.س',
    description:
        'حلّق كالطيور فوق السحاب والمرتفعات الخضراء في تجربة طيران شراعي مزدوج (Tandem) برفقة طيارين محترفين مرخصين، مع توثيق كامل للحظاتك بكاميرا 360 درجة.',
    equipment: ['مظلة طيران حديثة', 'مقعد تحليق مريح', 'طيار مرخص مرافق', 'تصوير فيديو 4K', 'جهاز اتصال لاسلكي'],
    groups: [
      ActivityGroupModel(
        id: 'pg-1',
        title: 'تحليق الغروب فوق السحاب',
        schedule: 'الجمعة • 4:15 عصراً',
        members: 12,
        maxMembers: 15,
        tag: 'نهاية الأسبوع',
        location: 'منصة الإقلاع الغربية',
        coverUrl: 'https://images.unsplash.com/photo-1503220317375-aaad61436b1b?auto=format&fit=crop&w=800&q=80',
      ),
      ActivityGroupModel(
        id: 'pg-2',
        title: 'دورة التحكم الأرضي للمبتدئين',
        schedule: 'الأربعاء • 3:30 عصراً',
        members: 8,
        maxMembers: 10,
        tag: 'للمبتدئين',
        location: 'سهل التدريب المفتوح',
        coverUrl: 'https://images.unsplash.com/photo-1527004013197-933c4bb611b3?auto=format&fit=crop&w=800&q=80',
      ),
    ],
  ),
];

/// ============================================================================
/// 3. التطبيق الرئيسي مع دعم الاتجاه من اليمين لليسار (RTL)
/// ============================================================================

class SportsActivitiesApp extends StatelessWidget {
  const SportsActivitiesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تطبيق الأنشطة الرياضية والترفيهية',
      // ضبط اتجاه التطبيق بالكامل للغة العربية (RTL)
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Cairo', // يُنصح بإضافة خط Cairo في pubspec.yaml
      ),
      home: WelcomeScreen(),
    );
  }
}

import 'package:flutter/material.dart';

class ComprehensiveAppShell extends StatefulWidget {
  const ComprehensiveAppShell({super.key});
  @override State<ComprehensiveAppShell> createState() => _ComprehensiveAppShellState();
}

class _ComprehensiveAppShellState extends State<ComprehensiveAppShell> {
  int tab = 0;
  final Set<String> favorites = {'cycling'};
  final Set<String> bookings = {'horseback'};

  Color get brand => const Color(0xFF0A7F78);
  Color get ink => const Color(0xFF123047);
  Color get bg => const Color(0xFFF4F8F7);

  void openActivity(ActivityModel item) => Navigator.push(context, MaterialPageRoute(builder: (_) => ActivityFullScreen(item: item, onFavorite: () => setState(() => favorites.toggle(item.id)), isFavorite: favorites.contains(item.id), onBook: () { setState(() => bookings.add(item.id)); Navigator.pop(context); setState(() => tab = 3); }))); 

  @override Widget build(BuildContext context) {
    final pages = [
      HomeDashboard(onOpen: openActivity, favorites: favorites, bookings: bookings),
      ExploreScreen(onOpen: openActivity, favorites: favorites),
      GroupsHub(onOpen: openActivity),
      BookingsScreen(bookings: bookings, onOpen: openActivity),
      ProfileScreen(onSettings: () {}),
    ];
    return Theme(
      data: Theme.of(context).copyWith(scaffoldBackgroundColor: bg, colorScheme: ColorScheme.fromSeed(seedColor: brand), fontFamily: 'Cairo'),
      child: Scaffold(
        body: IndexedStack(index: tab, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab, onDestinationSelected: (i) => setState(() => tab = i),
          backgroundColor: Colors.white, indicatorColor: brand.withOpacity(.13),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore_rounded), label: 'استكشف'),
            NavigationDestination(icon: Icon(Icons.groups_outlined), selectedIcon: Icon(Icons.groups_rounded), label: 'المجموعات'),
            NavigationDestination(icon: Icon(Icons.event_available_outlined), selectedIcon: Icon(Icons.event_available_rounded), label: 'حجوزاتي'),
            NavigationDestination(icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'حسابي'),
          ],
        ),
      ),
    );
  }
}

class HomeDashboard extends StatelessWidget {
  final void Function(ActivityModel) onOpen; final Set<String> favorites; final Set<String> bookings;
  const HomeDashboard({super.key, required this.onOpen, required this.favorites, required this.bookings});
  @override Widget build(BuildContext context) {
    // توصيات الصفحة الرئيسية تمثل جوهر التطبيق: مغامرات خارجية جماعية
    // وليست أنشطة عامة فقط. نبدأ بتنوع واضح بين الجبال والبحر والسماء.
    final featured = <ActivityModel>[
      kActivitiesData.firstWhere((a) => a.id == 'horseback'),
      kActivitiesData.firstWhere((a) => a.id == 'climbing'),
      kActivitiesData.firstWhere((a) => a.id == 'paragliding'),
      kActivitiesData.firstWhere((a) => a.id == 'cycling'),
    ];
    return SafeArea(child: CustomScrollView(slivers: [
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 10), child: Row(children: [
        const CircleAvatar(radius: 24, backgroundImage: NetworkImage('https://i.pravatar.cc/120?img=12')),
        const SizedBox(width: 12), const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('مرحباً بك يا مغامر 👋', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)), Text('اختر مغامرتك القادمة وشاركها مع أصدقائك', style: TextStyle(color: Colors.black54, fontSize: 12))])),
        IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
      ]))),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10), child: Container(height: 190, padding: const EdgeInsets.all(22), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF073B5C), Color(0xFF0A8C82)]), borderRadius: BorderRadius.circular(28)), child: Stack(children: [
        const Positioned(right: -15, bottom: -25, child: Icon(Icons.explore_rounded, size: 170, color: Colors.white12)),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('مغامرتك القادمة\nتبدأ من هنا', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w900, height: 1.25)), const Spacer(), ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.arrow_back_rounded, size: 17), label: const Text('اكتشف الأنشطة'), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFC15C), foregroundColor: const Color(0xFF123047), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))))])
      ])))),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 10), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('استكشف حسب الاهتمام', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)), TextButton(onPressed: () {}, child: const Text('عرض الكل'))]))),
      SliverToBoxAdapter(child: SizedBox(height: 86, child: ListView.separated(padding: const EdgeInsets.symmetric(horizontal: 20), scrollDirection: Axis.horizontal, itemCount: kActivitiesData.length, separatorBuilder: (_, __) => const SizedBox(width: 12), itemBuilder: (_, i) { final a=kActivitiesData[i]; return Container(width: 82, padding: const EdgeInsets.all(9), decoration: BoxDecoration(color: a.theme.surfaceSoft, borderRadius: BorderRadius.circular(18)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(activityGlyph(a.id), style: const TextStyle(fontSize: 25)), const SizedBox(height: 3), Text(a.name, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: a.theme.primary))])); }))),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 22, 20, 2), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('مغامرات تناسب شغفك', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)), TextButton(onPressed: () {}, child: const Text('عرض الكل'))]))),
      const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.fromLTRB(20, 0, 20, 10), child: Text('تجارب مختارة بين الطبيعة والجبال والسماء والماء', style: TextStyle(color: Colors.black54, fontSize: 12)))),
      SliverList(delegate: SliverChildBuilderDelegate((_, i) => ActivityCompactCard(item: featured[i], onTap: () => onOpen(featured[i]), isFavorite: favorites.contains(featured[i].id)), childCount: featured.length)),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
    ]));
  }
}

class ExploreScreen extends StatefulWidget { final void Function(ActivityModel) onOpen; final Set<String> favorites; const ExploreScreen({super.key, required this.onOpen, required this.favorites}); @override State<ExploreScreen> createState()=>_ExploreScreenState(); }
class _ExploreScreenState extends State<ExploreScreen> { String query=''; int filter=0; @override Widget build(BuildContext context) { final list=kActivitiesData.where((a)=>query.isEmpty||a.name.contains(query)||a.category.contains(query)).toList(); return SafeArea(child: CustomScrollView(slivers: [SliverAppBar(title: const Text('استكشف المغامرات', style: TextStyle(fontWeight: FontWeight.w900)), pinned: true, backgroundColor: const Color(0xFFF4F8F7), surfaceTintColor: Colors.transparent, bottom: PreferredSize(preferredSize: const Size.fromHeight(112), child: Column(children: [Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8), child: TextField(onChanged:(v)=>setState(()=>query=v), decoration: InputDecoration hintText:'ابحث عن نشاط أو موقع', prefixIcon: const Icon(Icons.search_rounded), suffixIcon: const Icon(Icons.tune_rounded), filled:true, fillColor:Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)))), SizedBox(height:45, child: ListView.separated(padding: const EdgeInsets.symmetric(horizontal:20), scrollDirection:Axis.horizontal, itemCount:4, separatorBuilder:(_,__)=>const SizedBox(width:8), itemBuilder:(_,i){final labels=['الكل','الأعلى تقييماً','قريب مني','للمبتدئين']; return ChoiceChip(label:Text(labels[i]), selected:filter==i, onSelected:(_)=>setState(()=>filter=i));}))]))), SliverPadding(padding: const EdgeInsets.fromLTRB(20, 16, 20, 30), sliver: SliverList(delegate: SliverChildBuilderDelegate((_,i)=>ActivityCompactCard(item:list[i], onTap:()=>widget.onOpen(list[i]), isFavorite:widget.favorites.contains(list[i].id)), childCount:list.length))) ])); } }

class ActivityCompactCard extends StatelessWidget { final ActivityModel item; final VoidCallback onTap; final bool isFavorite; const ActivityCompactCard({super.key, required this.item, required this.onTap, required this.isFavorite}); @override Widget build(BuildContext context)=>GestureDetector(onTap:onTap, child: Container(margin: const EdgeInsets.only(bottom:14), decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(22), boxShadow:[BoxShadow(color:Colors.black.withOpacity(.05), blurRadius:16, offset:const Offset(0,6))]), child:Row(children:[ClipRRect(borderRadius:const BorderRadius.horizontal(right:Radius.circular(22)), child:SizedBox(width:118,height:155, child:Image.network(item.heroImgUrl, fit:BoxFit.cover, errorBuilder:(_,__,___)=>Container(color:item.theme.surfaceSoft, child:Center(child:Text(activityGlyph(item.id),style:const TextStyle(fontSize:38))))))), Expanded(child:Padding(padding:const EdgeInsets.all(14), child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[Row(children:[Expanded(child:Text(item.name, style:TextStyle(color:item.theme.primary,fontSize:12,fontWeight:FontWeight.bold))), Icon(isFavorite?Icons.favorite:Icons.favorite_border, color:isFavorite?Colors.red:item.theme.textMuted, size:20)]), const SizedBox(height:7), Text(item.title, maxLines:2, overflow:TextOverflow.ellipsis, style:const TextStyle(fontSize:15,fontWeight:FontWeight.w900,height:1.3)), const SizedBox(height:5), Row(children:[Icon(Icons.location_on_outlined,color:item.theme.primary,size:14), const SizedBox(width:3), Expanded(child:Text(item.locationShort, maxLines:1, overflow:TextOverflow.ellipsis, style:const TextStyle(fontSize:10,color:Colors.black54)))]), const SizedBox(height:7), Row(children:[Icon(Icons.star_rounded,color:const Color(0xFFFFB423),size:17), const SizedBox(width:3), Text('${item.rating} (${item.reviewsCount})', style:const TextStyle(fontSize:11,color:Colors.black54)), const Spacer(), Text(item.price, style:TextStyle(color:item.theme.primary,fontWeight:FontWeight.w900))])])))])); }

class ActivityFullScreen extends StatelessWidget { final ActivityModel item; final VoidCallback onFavorite,onBook; final bool isFavorite; const ActivityFullScreen({super.key,required this.item,required this.onFavorite,required this.onBook,required this.isFavorite}); @override Widget build(BuildContext context)=>Scaffold(body:CustomScrollView(slivers:[SliverAppBar(expandedHeight:285,pinned:true,backgroundColor:item.theme.primary, actions:[IconButton(onPressed:onFavorite,icon:Icon(isFavorite?Icons.favorite:Icons.favorite_border,color:Colors.white)),IconButton(onPressed:()=>ShareButton.share(context),icon:const Icon(Icons.ios_share_rounded,color:Colors.white))], flexibleSpace:FlexibleSpaceBar(background:Stack(fit:StackFit.expand,children:[Image.network(item.heroImgUrl,fit:BoxFit.cover,errorBuilder:(_,__,___)=>Container(color:item.theme.primary)), Container(decoration:const BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Colors.transparent,Colors.black87]))), Positioned(right:20,bottom:22,left:20,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(activityGlyph(item.id),style:const TextStyle(fontSize:34)),Text(item.title,style:const TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.w900,height:1.25))]))]))), SliverToBoxAdapter(child:Padding(padding:const EdgeInsets.fromLTRB(20,20,20,110), child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[const Icon(Icons.location_on_rounded,size:18,color:Color(0xFF0A7F78)),const SizedBox(width:5),Expanded(child:Text(item.locationSub,style:const TextStyle(color:Colors.black54))),const Icon(Icons.star_rounded,color:Color(0xFFFFB423)),Text(item.rating,style:const TextStyle(fontWeight:FontWeight.bold))]), const SizedBox(height:20), Row(children:[InfoPill(icon:Icons.schedule_rounded,label:item.duration),const SizedBox(width:8),InfoPill(icon:Icons.signal_cellular_alt_rounded,label:item.level)]), const SizedBox(height:24), const Text('عن التجربة',style:TextStyle(fontSize:19,fontWeight:FontWeight.w900)),const SizedBox(height:8),Text(item.description,style:const TextStyle(height:1.7,color:Colors.black54)),const SizedBox(height:24),const Text('ماذا يتضمن الحجز؟',style:TextStyle(fontSize:19,fontWeight:FontWeight.w900)),const SizedBox(height:10),Wrap(spacing:8,runSpacing:8,children:item.equipment.map((e)=>Chip(avatar:const Icon(Icons.check_circle_rounded,size:17,color:Color(0xFF0A7F78)),label:Text(e))).toList())]))), SliverToBoxAdapter(child:PositionedBookingBar(item:item,onBook:onBook))])); }
}
class InfoPill extends StatelessWidget { final IconData icon; final String label; const InfoPill({super.key,required this.icon,required this.label}); @override Widget build(BuildContext context)=>Expanded(child:Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:const Color(0xFFEAF4F1),borderRadius:BorderRadius.circular(15)),child:Row(children:[Icon(icon,size:18,color:const Color(0xFF0A7F78)),const SizedBox(width:7),Expanded(child:Text(label,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:11,fontWeight:FontWeight.bold)))]))); }
class PositionedBookingBar extends StatelessWidget { final ActivityModel item; final VoidCallback onBook; const PositionedBookingBar({super.key,required this.item,required this.onBook}); @override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.fromLTRB(20,12,20,20),decoration:const BoxDecoration(color:Colors.white,boxShadow:[BoxShadow(color:Colors.black12,blurRadius:15)]),child:Row(children:[Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('يبدأ من',style:TextStyle(color:Colors.black54,fontSize:11)),Text(item.price,style:TextStyle(fontWeight:FontWeight.w900,fontSize:19,color:item.theme.primary))]),const Spacer(),ElevatedButton(onPressed:onBook,style:ElevatedButton.styleFrom(backgroundColor:item.theme.accent,foregroundColor:item.theme.accentText,padding:const EdgeInsets.symmetric(horizontal:28,vertical:14),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(15))),child:const Text('احجز الآن',style:TextStyle(fontWeight:FontWeight.w900))) ])); }

class GroupsHub extends StatelessWidget { final void Function(ActivityModel) onOpen; const GroupsHub({super.key,required this.onOpen}); @override Widget build(BuildContext context)=>SafeArea(child:CustomScrollView(slivers:[const SliverAppBar(title:Text('مجتمع المغامرين',style:TextStyle(fontWeight:FontWeight.w900)),pinned:true,backgroundColor:Colors.transparent),SliverToBoxAdapter(child:Padding(padding:EdgeInsets.fromLTRB(20,10,20,20),child:Text('انضم إلى أشخاص يشاركونك الشغف، وخططوا للمغامرة القادمة معاً.',style:TextStyle(color:Colors.black54,height:1.5)))),SliverList(delegate:SliverChildBuilderDelegate((_,i){final a=kActivitiesData[i]; final g=a.groups.first; return Container(margin:const EdgeInsets.fromLTRB(20,0,20,14),padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(20)),child:Row(children:[CircleAvatar(radius:28,backgroundColor:a.theme.surfaceSoft,child:Text(activityGlyph(a.id),style:const TextStyle(fontSize:25))),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(g.title,style:const TextStyle(fontWeight:FontWeight.w900)),Text('${g.schedule} • ${g.members}/${g.maxMembers} عضو',style:const TextStyle(fontSize:11,color:Colors.black54)),const SizedBox(height:7),LinearProgressIndicator(value:g.members/g.maxMembers,color:a.theme.primary,backgroundColor:a.theme.surfaceSoft)])),const SizedBox(width:8),IconButton(onPressed:()=>onOpen(a),icon:Icon(Icons.arrow_back_ios_new_rounded,color:a.theme.primary,size:18))]));},childCount:kActivitiesData.length))])); }

class BookingsScreen extends StatelessWidget { final Set<String> bookings; final void Function(ActivityModel) onOpen; const BookingsScreen({super.key,required this.bookings,required this.onOpen}); @override Widget build(BuildContext context){final list=kActivitiesData.where((a)=>bookings.contains(a.id)).toList(); return SafeArea(child:CustomScrollView(slivers:[const SliverAppBar(title:Text('حجوزاتي',style:TextStyle(fontWeight:FontWeight.w900)),pinned:true,backgroundColor:Colors.transparent), SliverToBoxAdapter(child:Container(margin:const EdgeInsets.fromLTRB(20,10,20,20),padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:const Color(0xFF0A7F78),borderRadius:BorderRadius.circular(22)),child:const Row(children:[Icon(Icons.calendar_month_rounded,color:Colors.white,size:34),SizedBox(width:14),Expanded(child:Text('رحلاتك القادمة تظهر هنا\nلا تفوّت موعد مغامرتك!',style:TextStyle(color:Colors.white,fontWeight:FontWeight.w800,height:1.5)))]))), SliverList(delegate:SliverChildBuilderDelegate((_,i)=>ActivityCompactCard(item:list[i],onTap:()=>onOpen(list[i]),isFavorite:false),childCount:list.length))]));}}

class ProfileScreen extends StatelessWidget { final VoidCallback onSettings; const ProfileScreen({super.key,required this.onSettings}); @override Widget build(BuildContext context)=>SafeArea(child:ListView(padding:const EdgeInsets.fromLTRB(20,24,20,40),children:[const Center(child:CircleAvatar(radius:46,backgroundImage:NetworkImage('https://i.pravatar.cc/160?img=12'))),const SizedBox(height:12),const Center(child:Text('أحمد المغامر',style:TextStyle(fontSize:21,fontWeight:FontWeight.w900))),const Center(child:Text('استكشف • شارك • استمتع',style:TextStyle(color:Colors.black54))),const SizedBox(height:24),Container(padding:const EdgeInsets.symmetric(vertical:18),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(20)),child:const Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:[ProfileStat(value:'12',label:'مغامرة'),ProfileStat(value:'8',label:'مجموعة'),ProfileStat(value:'4.9',label:'التقييم')])),const SizedBox(height:20),ProfileTile(icon:Icons.favorite_rounded,title:'المفضلة',onTap:(){}),ProfileTile(icon:Icons.workspace_premium_rounded,title:'إنجازاتي وشاراتي',onTap:(){}),ProfileTile(icon:Icons.notifications_none_rounded,title:'الإشعارات',onTap:(){}),ProfileTile(icon:Icons.settings_outlined,title:'الإعدادات',onTap:onSettings),ProfileTile(icon:Icons.help_outline_rounded,title:'المساعدة والدعم',onTap:(){}),])); }
class ProfileStat extends StatelessWidget { final String value,label; const ProfileStat({super.key,required this.value,required this.label}); @override Widget build(BuildContext context)=>Column(children:[Text(value,style:const TextStyle(fontWeight:FontWeight.w900,fontSize:20,color:Color(0xFF0A7F78))),Text(label,style:const TextStyle(fontSize:11,color:Colors.black54))]); }
class ProfileTile extends StatelessWidget { final IconData icon; final String title; final VoidCallback onTap; const ProfileTile({super.key,required this.icon,required this.title,required this.onTap}); @override Widget build(BuildContext context)=>ListTile(onTap:onTap,contentPadding:const EdgeInsets.symmetric(vertical:3),leading:CircleAvatar(backgroundColor:const Color(0xFFE6F3F0),child:Icon(icon,color:const Color(0xFF0A7F78),size:20)),title:Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),trailing:const Icon(Icons.arrow_back_ios_new_rounded,size:16,color:Colors.black38)); }
class ShareButton { static void share(BuildContext context)=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('تم تجهيز رابط مشاركة التجربة'))); }
extension ToggleSet on Set<String> { void toggle(String value) { contains(value) ? remove(value) : add(value); } }


/// ============================================================================
/// 4. الهيكل الرئيسي للتطبيق (شريط اختيار النشاط + الشاشات + الشريط السفلي)
/// ============================================================================

class MainAppShell extends StatefulWidget {
  const MainAppShell({super.key});

  @override
  State<MainAppShell> createState() => _MainAppShellState();
}

class _MainAppShellState extends State<MainAppShell> {
  int _selectedActivityIndex = 0;
  int _currentTabIndex = 0; // 0: شاشة التفاصيل، 1: شاشة المجموعات
  bool _isFavorite = false;
  final Set<String> _joinedGroupIds = {'hb-1'};

  ActivityModel get _currentActivity => kActivitiesData[_selectedActivityIndex];
  ActivityThemePalette get _theme => _currentActivity.theme;

  void _showSnackBarMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: _theme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _toggleJoinGroup(ActivityGroupModel group) {
    setState(() {
      if (_joinedGroupIds.contains(group.id)) {
        _joinedGroupIds.remove(group.id);
        _showSnackBarMessage('تم إلغاء الانضمام إلى "${group.title}"');
      } else {
        _joinedGroupIds.add(group.id);
        _showSnackBarMessage('تم انضمامك بنجاح إلى "${group.title}"');
      }
    });
  }

  void _openBookingBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _theme.cardBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'تأكيد حجز التجربة',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: _theme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'أنت على وشك حجز مقعد في "${_currentActivity.title}" (${_currentActivity.duration}).',
                style: TextStyle(fontSize: 13, color: _theme.textMuted, height: 1.5),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _theme.bgTint,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _theme.primary.withOpacity(0.12)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('إجمالي الرسوم', style: TextStyle(fontSize: 11, color: _theme.textMuted)),
                        Text(
                          _currentActivity.price,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: _theme.primary,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _theme.surfaceSoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'شامل التجهيزات',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: _theme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _showSnackBarMessage('تم تأكيد حجزك في تجربة ${_currentActivity.name} بنجاح!');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _theme.accent,
                    foregroundColor: _theme.accentText,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 2,
                  ),
                  child: const Text(
                    'تأكيد الحجز والدفع',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      color: _theme.bgTint,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        // الشريط العلوي لتبديل الأنشطة الستة ومشاهدة تغير الهوية اللونية فوراً
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: SafeArea(
            bottom: false,
            child: Container(
              height: 60,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.92),
                border: Border(bottom: BorderSide(color: _theme.primary.withOpacity(0.1))),
              ),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                itemCount: kActivitiesData.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final act = kActivitiesData[index];
                  final isSelected = index == _selectedActivityIndex;
                  return AnimatedScale(
                    scale: isSelected ? 1.03 : 1.0,
                    duration: const Duration(milliseconds: 320),
                    curve: Curves.easeOutCubic,
                    child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedActivityIndex = index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? act.theme.primary : act.theme.bgTint,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected ? act.theme.primary : act.theme.primary.withOpacity(0.18),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: act.theme.accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 260),
                            transitionBuilder: (child, animation) => ScaleTransition(
                              scale: animation,
                              child: child,
                            ),
                            child: Text(
                              activityGlyph(act.id),
                              key: ValueKey('${act.id}-$isSelected'),
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            act.name,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : act.theme.textMain,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),

        // محتوى الشاشة النشطة (شاشة التفاصيل أو شاشة المجموعات)
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 420),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: _currentTabIndex == 0
            ? ActivityDetailsScreen(
                key: ValueKey('details-${_currentActivity.id}'),
                activity: _currentActivity,
                isFavorite: _isFavorite,
                onToggleFavorite: () {
                  setState(() => _isFavorite = !_isFavorite);
                  _showSnackBarMessage(_isFavorite ? 'تمت الإضافة إلى المفضلة' : 'تمت الإزالة من المفضلة');
                },
                onSwitchToGroups: () => setState(() => _currentTabIndex = 1),
                onBookNow: _openBookingBottomSheet,
              )
            : ActivityGroupsScreen(
                key: ValueKey('groups-${_currentActivity.id}'),
                activity: _currentActivity,
                joinedGroupIds: _joinedGroupIds,
                onToggleJoin: _toggleJoinGroup,
                onCreateGroupTap: () => _showSnackBarMessage('تم فتح نموذج إنشاء مجموعة جديدة'),
              ),
        ),

        // شريط التنقل السفلي الموحد
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: _theme.cardBg,
            border: Border(top: BorderSide(color: _theme.primary.withOpacity(0.1))),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentTabIndex,
            onTap: (index) {
              if (index == 2) {
                _showSnackBarMessage('صفحة حجوزاتي وجدول الأنشطة');
                return;
              }
              setState(() => _currentTabIndex = index);
            },
            backgroundColor: _theme.cardBg,
            elevation: 0,
            selectedItemColor: _theme.primary,
            unselectedItemColor: _theme.textMuted,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
            items: [
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: _currentTabIndex == 0 ? _theme.surfaceSoft : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.explore_rounded, size: 22),
                ),
                label: 'التفاصيل',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: _currentTabIndex == 1 ? _theme.surfaceSoft : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.groups_rounded, size: 22),
                ),
                label: 'المجموعات',
              ),
              const BottomNavigationBarItem(
                icon: Icon(Icons.event_available_rounded, size: 22),
                label: 'حجوزاتي',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ============================================================================
/// 5. بانر بصري حي: الحركة هنا تدار من Flutter مباشرة، لأن flutter_svg لا يشغّل SMIL.
class AnimatedActivityBanner extends StatefulWidget {
  final ActivityThemePalette theme;
  final String activityName;
  final String glyph;
  final VoidCallback onTap;

  const AnimatedActivityBanner({
    super.key,
    required this.theme,
    required this.activityName,
    required this.glyph,
    required this.onTap,
  });

  @override
  State<AnimatedActivityBanner> createState() => _AnimatedActivityBannerState();
}

class _AnimatedActivityBannerState extends State<AnimatedActivityBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    return Semantics(
      button: true,
      label: 'ابدأ مغامرتك في ${widget.activityName}',
      child: GestureDetector(
        onTap: widget.onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final pulse = 0.94 + (0.06 * (0.5 + 0.5 *
                  math.sin(_controller.value * math.pi * 2)));
              return Stack(
                fit: StackFit.expand,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                        colors: [theme.primary, theme.secondary, theme.accent],
                      ),
                    ),
                  ),
                  Positioned(
                    right: -30 + (18 * math.sin(_controller.value * math.pi * 2)),
                    top: -48,
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.11),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Transform.rotate(
                      angle: (_controller.value * math.pi * 2) * 0.08,
                      child: Transform.scale(
                        scale: pulse,
                        child: SvgPicture.asset(
                          'assets/activity_motion.svg',
                          fit: BoxFit.cover,
                          colorFilter: ColorFilter.mode(
                            Colors.white.withOpacity(0.82),
                            BlendMode.modulate,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 22,
                    top: 18,
                    child: Text(widget.glyph, style: const TextStyle(fontSize: 28)),
                  ),
                  Positioned(
                    right: 22,
                    bottom: 18,
                    left: 22,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'مغامرتك تبدأ بخطوة',
                          style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'اكتشف ${widget.activityName}',
                          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'اضغط لاستكشاف التجربة',
                          style: TextStyle(color: Colors.white70, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// 6. الشاشة الأولى: شاشة التفاصيل (ActivityDetailsScreen)
/// ============================================================================

class ActivityDetailsScreen extends StatelessWidget {
  final ActivityModel activity;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onSwitchToGroups;
  final VoidCallback onBookNow;

  const ActivityDetailsScreen({
    super.key,
    required this.activity,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onSwitchToGroups,
    required this.onBookNow,
  });

  @override
  Widget build(BuildContext context) {
    final theme = activity.theme;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // بانر بصري حي يختصر روح الاستكشاف والحركة في التطبيق.
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
            child: SizedBox(
              height: 182,
              child: AnimatedActivityBanner(
                theme: theme,
                activityName: activity.name,
                glyph: activityGlyph(activity.id),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('ابدأ مغامرتك في ${activity.name} الآن'),
                      backgroundColor: theme.primary,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
            ),
          ),
          // 1. صورة الغلاف الرئيسية (Hero Image) مع التدرج اللوني الخاص بالنشاط
      Stack(
        children: [
          SizedBox(
            height: 290,
            width: double.infinity,
            child: _SmartActivityImage(
              imagePath: activity.heroImgUrl,
              fallbackPrimary: theme.primary,
              fallbackSecondary: theme.secondary,
              fallbackIcon: activity.icon,
              iconSize: 72,
            ),
          ),
          // التدرج اللوني فوق الصورة
              Container(
                height: 290,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      theme.secondary.withOpacity(0.18),
                      theme.primary.withOpacity(0.90),
                    ],
                  ),
                ),
              ),
              // أزرار المفضلة والمشاركة العلوية
              Positioned(
                top: 14,
                left: 16,
                child: Row(
                  children: [
                    _GlassIconButton(
                      icon: isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      iconColor: isFavorite ? Colors.redAccent : Colors.white,
                      onTap: onToggleFavorite,
                    ),
                    const SizedBox(width: 8),
                    _GlassIconButton(
                      icon: Icons.share_rounded,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              // شارة التصنيف + التقييم + العنوان الرئيسي
              Positioned(
                bottom: 18,
                right: 18,
                left: 18,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: theme.accent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            activity.category,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: theme.accentText,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.38),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                activity.rating,
                                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                ' (${activity.reviewsCount})',
                                style: const TextStyle(color: Colors.white70, fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      activity.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on_rounded, color: Colors.white70, size: 15),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            activity.locationSub,
                            style: const TextStyle(color: Colors.white70, fontSize: 12),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // 2. جسم الصفحة (شبكة المعلومات + النبذة + التجهيزات + زر الحجز)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // شبكة المؤشرات الأربعة (المدة، المستوى، الموقع، السعر)
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 2.55,
                  children: [
                    _MetricCard(theme: theme, icon: Icons.access_time_rounded, label: 'المدة', value: activity.duration),
                    _MetricCard(theme: theme, icon: Icons.bar_chart_rounded, label: 'المستوى', value: activity.level),
                    _MetricCard(theme: theme, icon: Icons.explore_outlined, label: 'الموقع', value: activity.locationShort),
                    _MetricCard(
                      theme: theme,
                      icon: Icons.confirmation_number_outlined,
                      label: 'السعر',
                      value: activity.price,
                      highlightValue: true,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // بطاقة نبذة عن التجربة
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.cardBg,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: theme.primary.withOpacity(0.1)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 5,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: theme.accent,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'نبذة عن التجربة',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: theme.primary,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: theme.surfaceSoft,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'إشراف معتمد',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: theme.primary),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        activity.description,
                        style: TextStyle(fontSize: 13, color: theme.textMuted, height: 1.65),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // بطاقة التجهيزات والخدمات المشمولة
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.cardBg,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: theme.primary.withOpacity(0.1)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 5,
                            height: 18,
                            decoration: BoxDecoration(
                              color: theme.accent,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'التجهيزات والخدمات المشمولة',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: theme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: activity.equipment.map((item) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: theme.bgTint,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: theme.primary.withOpacity(0.12)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.check_circle_rounded, size: 15, color: theme.accent),
                                const SizedBox(width: 6),
                                Text(
                                  item,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: theme.primary,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // بانر الانتقال السريع إلى شاشة المجموعات
                InkWell(
                  onTap: onSwitchToGroups,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.surfaceSoft.withOpacity(0.75),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: theme.primary.withOpacity(0.12)),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: theme.primary,
                          child: const Icon(Icons.groups_rounded, color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'انضم إلى مجتمع النشاط',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: theme.primary,
                                ),
                              ),
                              Text(
                                '${activity.groups.length} مجموعات نشطة هذا الأسبوع',
                                style: TextStyle(fontSize: 11, color: theme.textMuted),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: theme.cardBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: theme.primary),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // زر الحجز الرئيسي (10% Accent CTA)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: onBookNow,
                    icon: const Text(
                      'احجز تجربتك الآن',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                    ),
                    label: const Icon(Icons.arrow_back_rounded, size: 20),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.accent,
                      foregroundColor: theme.accentText,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      elevation: 4,
                      shadowColor: theme.accent.withOpacity(0.45),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================================
/// 6. الشاشة الثانية: شاشة المجموعات (ActivityGroupsScreen)
/// ============================================================================

class ActivityGroupsScreen extends StatefulWidget {
  final ActivityModel activity;
  final Set<String> joinedGroupIds;
  final Function(ActivityGroupModel) onToggleJoin;
  final VoidCallback onCreateGroupTap;

  const ActivityGroupsScreen({
    super.key,
    required this.activity,
    required this.joinedGroupIds,
    required this.onToggleJoin,
    required this.onCreateGroupTap,
  });

  @override
  State<ActivityGroupsScreen> createState() => _ActivityGroupsScreenState();
}

class _ActivityGroupsScreenState extends State<ActivityGroupsScreen> {
  String _selectedFilter = 'الكل';
  String _searchQuery = '';
  final List<String> _filters = ['الكل', 'للمبتدئين', 'نهاية الأسبوع', 'محترفين'];

  @override
  Widget build(BuildContext context) {
    final theme = widget.activity.theme;

    // تصفية المجموعات حسب الفئة والبحث
    final filteredGroups = widget.activity.groups.where((g) {
      final matchesFilter = _selectedFilter == 'الكل' || g.tag == _selectedFilter;
      final matchesSearch = _searchQuery.isEmpty ||
          g.title.contains(_searchQuery) ||
          g.location.contains(_searchQuery);
      return matchesFilter && matchesSearch;
    }).toList();

    return Column(
      children: [
        // 1. الرأس المتدرج بلون النشاط (30% Primary Gradient) + حقل البحث
        Container(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [theme.primary, theme.secondary],
            ),
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'مجتمعات الهواة والمحترفين',
                        style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'مجموعات ${widget.activity.name}',
                        style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: widget.onCreateGroupTap,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.16),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: const Icon(Icons.add_rounded, color: Colors.white, size: 22),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // شريط البحث الموحد
              TextField(
                onChanged: (val) => setState(() => _searchQuery = val.trim()),
                style: const TextStyle(color: Colors.white, fontSize: 13),
                decoration: InputDecoration(
                  hintText: 'ابحث عن مجموعة، مدرب، أو موعد...',
                  hintStyle: const TextStyle(color: Colors.white60, fontSize: 12),
                  prefixIcon: const Icon(Icons.search_rounded, color: Colors.white70, size: 20),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.15),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ],
          ),
        ),

        // 2. شريط أزرار التصفية (Filter Pills)
        SizedBox(
          height: 54,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            itemCount: _filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, idx) {
              final filter = _filters[idx];
              final isSelected = filter == _selectedFilter;
              return GestureDetector(
                onTap: () => setState(() => _selectedFilter = filter),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected ? theme.primary : theme.cardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected ? theme.primary : theme.primary.withOpacity(0.12),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      filter,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : theme.textMuted,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // 3. قائمة بطاقات المجموعات الموحدة (Unified Group Cards)
        Expanded(
          child: filteredGroups.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.search_off_rounded, size: 48, color: theme.textMuted),
                      const SizedBox(height: 8),
                      Text(
                        'لا توجد مجموعات مطابقة',
                        style: TextStyle(fontWeight: FontWeight.bold, color: theme.textMain),
                      ),
                    ],
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: filteredGroups.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final group = filteredGroups[index];
                    final isJoined = widget.joinedGroupIds.contains(group.id);
                    final memberCount = isJoined ? group.members + 1 : group.members;

                    return Container(
                      decoration: BoxDecoration(
                        color: theme.cardBg,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: theme.primary.withOpacity(0.1)),
                        boxShadow: [
                          BoxShadow(
                            color: theme.primary.withOpacity(0.06),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // صورة غلاف المجموعة + شارة التصنيف
                          Stack(
                            children: [
                              SizedBox(
                                height: 135,
                                width: double.infinity,
                                child: _SmartActivityImage(
                                  imagePath: group.coverUrl,
                                  fallbackPrimary: theme.secondary,
                                  fallbackSecondary: theme.primary,
                                  fallbackIcon: widget.activity.icon,
                                  iconSize: 44,
                                ),
                              ),
                              Container(
                                height: 135,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [Colors.transparent, Colors.black.withOpacity(0.72)],
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 10,
                                right: 12,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: theme.accent,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    group.tag,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      color: theme.accentText,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                right: 12,
                                left: 12,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(Icons.location_on_rounded, color: Colors.white, size: 14),
                                        const SizedBox(width: 4),
                                        Text(
                                          group.location,
                                          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: Colors.black45,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        '$memberCount/${group.maxMembers} عضو',
                                        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          // تفاصيل المجموعة وزر الانضمام
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  group.title,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: theme.textMain,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today_rounded, size: 14, color: theme.primary),
                                    const SizedBox(width: 6),
                                    Text(
                                      group.schedule,
                                      style: TextStyle(fontSize: 12, color: theme.textMuted),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Divider(height: 1, color: theme.primary.withOpacity(0.1)),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    // شارة عدد الأعضاء
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                      decoration: BoxDecoration(
                                        color: theme.surfaceSoft,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        '+${memberCount - 2} مشارك نشط',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: theme.primary,
                                        ),
                                      ),
                                    ),
                                    // زر الانضمام الموحد
                                    ElevatedButton.icon(
                                      onPressed: () => widget.onToggleJoin(group),
                                      icon: Icon(
                                        isJoined ? Icons.check_rounded : Icons.person_add_alt_1_rounded,
                                        size: 16,
                                      ),
                                      label: Text(
                                        isJoined ? 'منضم للمجموعة' : 'انضم للمجموعة',
                                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: isJoined ? theme.surfaceSoft : theme.primary,
                                        foregroundColor: isJoined ? theme.primary : Colors.white,
                                        elevation: 0,
                                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

/// ============================================================================
/// 7. مكونات مساعدة صغيرة (Reusable UI Widgets)
/// ============================================================================

/// ويدجت ذكية لتحميل الصور سواء من الإنترنت (http) أو من مجلد assets المحلي
/// وفي حال عدم توفر الصورة أو انقطاع الإنترنت تعرض خلفية متدرجة أنيقة بأيقونة النشاط
class _SmartActivityImage extends StatelessWidget {
  final String imagePath;
  final Color fallbackPrimary;
  final Color fallbackSecondary;
  final IconData fallbackIcon;
  final double iconSize;

  const _SmartActivityImage({
    required this.imagePath,
    required this.fallbackPrimary,
    required this.fallbackSecondary,
    required this.fallbackIcon,
    this.iconSize = 56,
  });

  /// لوحة فنية مرسومة بالكود (CustomPainter) تظهر فوراً كصورة جاهزة
  /// أثناء التحميل أو في حال عدم توفر الإنترنت، فلا تحتاج لأي صور خارجية!
  Widget _buildBuiltInArt() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [fallbackSecondary, fallbackPrimary],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(
            painter: _ActivityLandscapePainter(
              primary: fallbackPrimary,
              secondary: fallbackSecondary,
            ),
          ),
          Center(
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.14),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withOpacity(0.25), width: 1.5),
              ),
              child: Icon(
                fallbackIcon,
                size: iconSize * 0.72,
                color: Colors.white.withOpacity(0.85),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (imagePath.startsWith('http')) {
      return Image.network(
        imagePath,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _buildBuiltInArt();
        },
        errorBuilder: (_, __, ___) => _buildBuiltInArt(),
      );
    }

    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _buildBuiltInArt(),
    );
  }
}

/// رسام خلفيات طبيعية هندسية (جبال وأفق) مدمج بالكود بدون الحاجة لأي ملفات صور
class _ActivityLandscapePainter extends CustomPainter {
  final Color primary;
  final Color secondary;

  _ActivityLandscapePainter({required this.primary, required this.secondary});

  @override
  void paint(Canvas canvas, Size size) {
    final paintBack = Paint()..color = Colors.white.withOpacity(0.07);
    final paintFront = Paint()..color = Colors.black.withOpacity(0.14);

    // موجة / جبل خلفي
    final path1 = Path()
      ..moveTo(0, size.height * 0.65)
      ..quadraticBezierTo(size.width * 0.3, size.height * 0.35, size.width * 0.65, size.height * 0.58)
      ..quadraticBezierTo(size.width * 0.85, size.height * 0.70, size.width, size.height * 0.45)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path1, paintBack);

    // موجة / جبل أمامي
    final path2 = Path()
      ..moveTo(0, size.height * 0.78)
      ..quadraticBezierTo(size.width * 0.45, size.height * 0.52, size.width, size.height * 0.72)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path2, paintFront);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _GlassIconButton({
    required this.icon,
    this.iconColor = Colors.white,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.22),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white30),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final ActivityThemePalette theme;
  final IconData icon;
  final String label;
  final String value;
  final bool highlightValue;

  const _MetricCard({
    required this.theme,
    required this.icon,
    required this.label,
    required this.value,
    this.highlightValue = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: theme.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.primary.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: theme.surfaceSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: theme.primary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 11, color: theme.textMuted),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: highlightValue ? theme.primary : theme.textMain,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
