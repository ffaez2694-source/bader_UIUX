import 'package:flutter/material.dart';

void main() {
  runApp(const PointsApp());
}

class PointsApp extends StatelessWidget {
  const PointsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'كشف النقاط',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF3CB89E),
        scaffoldBackgroundColor: const Color(0xFFF8FDFB),
        fontFamily: 'Roboto', // استبدل بخط عربي لو رغبت
      ),
      home: const PointsScreen(),
    );
  }
}

class PointsScreen extends StatefulWidget {
  const PointsScreen({Key? key}) : super(key: key);

  @override
  State<PointsScreen> createState() => _PointsScreenState();
}

class _PointsScreenState extends State<PointsScreen> {
  // مثال بيانات للسجل — استبدلها بالبيانات الحقيقية عند الحاجة
  final List<PointEntry> _entries = [
    PointEntry(title: 'إكمال دورة تدريبية عبر الإنترنت', points: 40, date: '10 يوليو 2024'),
    PointEntry(title: 'حضور اجتماع الفريق الشهري', points: 10, date: '18 يوليو 2024'),
    PointEntry(title: 'تسجيل حساب جديد في التطبيق', points: 15, date: '20 يوليو 2024'),
    PointEntry(title: 'إكمال مهمة صغيرة: إدخال بيانات', points: 50, date: '23 يوليو 2024'),
    PointEntry(title: 'حضور جلسة تدريبية: القادة الفعالة', points: 30, date: '25 يوليو 2024'),
  ];

  int get totalPoints => _entries.fold(0, (acc, e) => acc + e.points);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // تأكد من اتجاه النص للعربية
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          centerTitle: true,
          title: const Text(
            'كشف النقاط',
            style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w700),
          ),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            children: [
              // صندوق إجمالي النقاط
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 22),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFFAF8),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    const Text(
                      'إجمالي النقاط',
                      style: TextStyle(color: Colors.black54, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$totalPoints',
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // قائمة العناصر كسجل نقاط
              Column(
                children: _entries.map((e) => _buildEntryCard(e)).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEntryCard(PointEntry entry) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              // النص الرئيسي (عنوان ومعلومة التاريخ) على اليمين (RTL)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      entry.title,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                        const SizedBox(width: 6),
                        Text(
                          entry.date,
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // قيمة النقاط على اليسار بصندوق صغير
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '+${entry.points}',
                  style: const TextStyle(
                    color: Color(0xFF2EA37F),
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// نموذج بيانات بسيط لكل سجل نقاط
class PointEntry {
  final String title;
  final int points;
  final String date;

  PointEntry({
    required this.title,
    required this.points,
    required this.date,
  });
}
