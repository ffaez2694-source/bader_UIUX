import 'package:flutter/material.dart';
import 'package:testuiux/showevent.dart';

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({Key? key}) : super(key: key);
  final String imageUrl =
      'https://example.com/cleaning_beach.jpg'; // استبدلها بالرابط الحقيقي
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('حملة تنظيف شاطئ الخليج'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: BackButton(onPressed: () => Navigator.pop(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => EventsScreen()));
              },
              child: Text("data")),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            /*child: Image.network(
              imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),*/
          ),
          const SizedBox(height: 16),
          const Text(
            'وصف المهمة',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          const Text(
            'انضم إلينا في يوم ممتع و مثمر لتنظيف شاطئ الخليج هدف إلى جمع القمامة والمخلفات للحفاظ على بيئتنا البحرية جميلة وصحية. '
            'هذه فرصة رائعة للمساهمة في مجتمعنا والاستمتاع بجمال البحر.\n'
            'سنوفر جميع الأدوات اللازمة مثل القفازات وأكياس القمامة. '
            'الرجاء ارتداء ملابس مريحة وقبعة واقية من الشمس\n'
            'نحن نتطلع إلى رؤيتكم معنا',
            style: TextStyle(fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 24),
          const Text(
            'التفاصيل',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Row(
            children: const [
              Icon(Icons.location_on_outlined, color: Colors.grey),
              SizedBox(width: 8),
              Text('شاطئ الخليج، مدينة الكويت'),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: const [
              Icon(Icons.calendar_today_outlined, color: Colors.grey),
              SizedBox(width: 8),
              Text('2024/11/15'),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: const [
              Icon(Icons.access_time_outlined, color: Colors.grey),
              SizedBox(width: 8),
              Text('من 9:00 صباحا إلى 1:00 ظهرا'),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: const [
              Icon(Icons.flag_outlined, color: Colors.grey),
              SizedBox(width: 8),
              Text('مستوى الحاجة: مستوى متوسط'),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
// وظائف التطوع
              },
              icon: const Icon(Icons.handshake_outlined),
              label: const Text('تطوع الآن'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
