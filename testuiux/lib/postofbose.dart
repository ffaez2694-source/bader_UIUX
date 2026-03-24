import 'package:flutter/material.dart';
import 'package:testuiux/nextcreatetesk.dart';

class AnnouncementsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> announcements = [
    {
      'title': 'دعوة لحضور اجتماع مجلس الإدارة الدوري',
      'date': '24/07/2024',
      'content':
          'تحية طيبة وبعد\nيسرنا دعوتكم لحضور اجتماع مجلس الإدارة الدوري، والذي سيعقد في تمام الساعة 10:00 صباحاً يوم الأحد الموافق 28 يوليو 2024، في قاعة الاجتماعات الرئيسية بمبنى الاتحاد.\nسيتم خلال الاجتماع مناقشة عدد من البنود الهامة المتعلقة بأنشطة الاتحاد وخططه المستقبلية. نرجو من حضرتكم الاطلاع على جدول الأعمال المرفق والاستعداد للمشاركة الفعالة.\nحضوركم يثري الاجتماع ويسهم في تحقيق أهدافنا المشتركة.\nوتفضلوا بقبول فائق الاحترام',
      'imageUrl': 'https://example.com/logo.png',
    },
    {
      'title': 'ورشة عمل لتدريب المتطوعين الجدد',
      'date': '01/03/2026',
      'content':
          'نظم فريق أم التطوعي ورشة عمل مكثفة لتدريب الدفعة الجديدة من المتطوعين، ركزت الورشة على مهارات القيادة، الإسعافات الأولية وتحديات العمل التطوعي. شارك في الورشة عدد كبير من الشباب والشابات المتحمسين للعمل الخيري والمتطوعي. تضمنات الورشة تدريبات عملية ونظرية قدمها خبراء ومتخصصون في مجالات مختلفة.',
      'imageUrl': 'https://example.com/workshop_image.jpg',
    },
    {
      'title': 'إعلان عن ورشة عمل "تنمية المهارات الإبداعية"',
      'date': '24/07/2024',
      'content':
          'تعلن لجنة الأنشطة الثقافية عن تنظيم ورشة عمل بعنوان "تنمية المهارات الإبداعية"، وذلك يوم الثلاثاء الموافق 30 يوليو 2024 من الساعة 1:00 ظهراً وحتى الساعة 4:00 عصراً، في القاعة المتعددة الأغراض.\nالورشة إلى صقل مهاراتكم في التفكير الإبداعي وحل المشكلات بطريقة مبتكرة، ستقدمها المدربة الأستاذة/ سارة.',
      'imageUrl': 'https://example.com/creative_skills.jpg',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إعلانات'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          final ann = announcements[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
// Header with logo and title and date
                  Row(
                    children: [
                      ann['imageUrl'] != null
                          ? CircleAvatar(
                              backgroundImage: NetworkImage(ann['imageUrl']),
                              radius: 24,
                            )
                          : const CircleAvatar(
                              radius: 24,
                              child: Icon(Icons.announcement),
                            ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ann['title'],
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              ann['date'],
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 20),
// Content with paragraphs
                  Text(
                    ann['content'],
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),
                  const SizedBox(height: 12),
// Buttons Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
// عرض المشاركة
                        },
                        child: const Text('مشاركة'),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () {
// عرض كامل
                        },
                        child: const Text('عرض كامل'),
                      ),
                      ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => AddTaskAdvancedScreen()));
                          },
                          child: Text("data")),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.campaign), label: 'إعلانات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.event_note), label: 'فعاليات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.assignment), label: 'المهام'),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'الرسائل'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
        ],
      ),
    );
  }
}
