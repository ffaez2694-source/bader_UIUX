import 'package:flutter/material.dart';

class VolunteerTaskPreparationScreen extends StatelessWidget {
  const VolunteerTaskPreparationScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> volunteers = const [
    {'name': 'أحمد عي', 'progress': 0.75},
    {'name': 'سارة محمد', 'progress': 1.0},
    {'name': 'خالد يوسف', 'progress': 0.5},
    {'name': 'ليلى حسن', 'progress': 0.25},
    {'name': 'مروان سعيد', 'progress': 0.75},
  ];

  Widget buildStarRating(double progress) {
    int filledStars = (progress * 4).round();
    int emptyStars = 4 - filledStars;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('${(progress * 100).toInt()}%', style: const TextStyle(fontSize: 14)),
        const SizedBox(width: 8),
        ...List.generate(filledStars, (index) => const Icon(Icons.star, color: Colors.amber, size: 18)),
        ...List.generate(emptyStars, (index) => const Icon(Icons.star_border, color: Colors.grey, size: 18)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تحضير المهمة التطوعية'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: BackButton(onPressed: () => Navigator.pop(context)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('تفاصيل المهمة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.event_note_outlined),
                      title: Text('تنظيف الحديقة العامة'),
                      subtitle: Text('السبت، الساعة 9 صباحاً'),
                    ),
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.location_on_outlined),
                      title: Text('حديقة المدينة'),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                itemCount: volunteers.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final volunteer = volunteers[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      title: Text(volunteer['name'], style: const TextStyle(fontWeight: FontWeight.w600)),
                      trailing: buildStarRating(volunteer['progress']),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // تأكيد التحضير
                },
                child: const Text('تأكيد التحضير'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                //  primary: Colors.green,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
