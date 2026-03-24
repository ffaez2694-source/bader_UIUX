import 'package:flutter/material.dart';

class TeamCreationRequestsScreen extends StatelessWidget {
  TeamCreationRequestsScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> requests = [
    {
      'name': 'فريق الأمل',
      'goal': 'تقديم الدعم للمحتاجين في المناطق النائية وتوفير المساعدات الأساسية لهم.',
      'field': 'إغاثة إنسانية',
      'city': 'القطن',
    },
    {
      'name': 'شباب العطاء',
      'goal': 'تنظيم حملات توعية بيئية وتنظيف الحدائق والمساحات الخضراء في المدينة.',
      'field': 'بيئة',
      'city': 'سيئون',
    },
    {
      'name': 'رواد التعليم',
      'goal': 'مساعدة الطلاب ذوي الدخل المحدود في تقديم الدروس الخصوصية المجانية.',
      'field': 'تعليم',
      'city': 'سيئون',
    },
    {
      'name': 'أيادي الخير',
      'goal': 'مساعدة المحتاجين في توفير مواد غذائية ومستندات دعم أخرى.',
      'field': 'خيري',
      'city': 'عدن',
    },
  ];

  Widget buildRequestCard(Map<String, dynamic> request) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(request['name'],
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.flag),
                const SizedBox(width: 8),
                Expanded(child: Text('الهدف: ${request['goal']}')),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.grade),
                const SizedBox(width: 8),
                Text('المجال: ${request['field']}'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on),
                const SizedBox(width: 8),
                Text('المدينة: ${request['city']}'),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                     // primary: Colors.green,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('قبول'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      //primary: Colors.red,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('رفض'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('طلبات إنشاء الفرق'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: BackButton(onPressed: () => Navigator.of(context).pop()),
      ),
      body: ListView.builder(
        itemCount: requests.length,
        itemBuilder: (context, index) => buildRequestCard(requests[index]),
      ),
    );
  }
}
