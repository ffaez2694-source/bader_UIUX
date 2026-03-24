import 'package:flutter/material.dart';

class OpportunitiesRequestsScreen extends StatelessWidget {
  OpportunitiesRequestsScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> requests = [
    {
      'status': 'قيد المراجعة',
      'team': 'فريق الأمل الخيري',
      'date': '1445/03/10',
      'title': 'حملة تنظيف شاطئ المكلا',
      'requiredVolunteers': 15,
      'description':
          'ندعوكم للمشاركة في حملة تنظيف واسعة النطاق لشاطئ المكلا...',
      'isApproved': null,
    },
    {
      'status': 'تمت الموافقة',
      'team': 'مبادرة العطاء المستمر',
      'date': '1445/03/08',
      'title': 'دروس تقوية للأطفال الأيتام',
      'requiredVolunteers': 10,
      'description':
          'نبحث عن متطوعين لتقديم دروس تقوية في مواد الرياضيات والعلوم...',
      'isApproved': true,
    },
    {
      'status': 'مرفوض',
      'team': 'شباب لأجل الوطن',
      'date': '1445/03/05',
      'title': 'توزيع وجبات إفطار صائم',
      'requiredVolunteers': 20,
      'description':
          'تنظيم حملة لتوزيع وجبات إفطار صائم على العمال في المناطق...',
      'isApproved': false,
    },
    {
      'status': 'قيد المراجعة',
      'team': 'صناع البهجة',
      'date': '1445/03/02',
      'title': 'فعالية ترفيهية لكبار السن',
      'requiredVolunteers': 8,
      'description':
          'ندعم الانضمام إلينا في تنظيم فعالية ترفيهية ممتعة في دار رعاية كبار السن...',
      'isApproved': null,
    },
    {
      'status': 'تمت الموافقة',
      'team': 'جمعية إسراء',
      'date': '1445/02/28',
      'title': 'مساعدة الأسر المتعففة',
      'requiredVolunteers': 12,
      'description':
          'مساعدة في توزيع السلال الغذائية والملابس على الأسر المتعففة...',
      'isApproved': true,
    },
  ];

  Color getStatusColor(String status) {
    switch (status) {
      case 'قيد المراجعة':
        return Colors.grey;
      case 'تمت الموافقة':
        return Colors.green;
      case 'مرفوض':
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  Widget buildRequestCard(Map<String, dynamic> request) {
    bool isApproved = request['isApproved'] == true;
    bool isRejected = request['isApproved'] == false;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                      color: getStatusColor(request['status']).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12)),
                  child: Text(
                    request['status'],
                    style: TextStyle(
                      color: getStatusColor(request['status']),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Spacer(),
                Text(request['team'], style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 6),
            Text('تم الإرسال: ${request['date']}',
                style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            const Divider(height: 20),
            Text(request['title'],
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 6),
            Text(request['description'],
                maxLines: 3, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 12),
            Text(
              'المتطوعون المطلوبون: ${request['requiredVolunteers']}',
              style:
                  const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: isApproved ? null : () {},
                    style: ElevatedButton.styleFrom(
                    //  primary: isApproved ? Colors.grey : Colors.green,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('موافقة'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: isRejected ? null : () {},
                    style: ElevatedButton.styleFrom(
                     // primary: Colors.red,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('رفض'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextButton(
                onPressed: () {
                  // عرض التفاصيل
                },
                child: const Text('عرض التفاصيل')),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('طلبات الفرص'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: requests.length,
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemBuilder: (context, index) {
          return buildRequestCard(requests[index]);
        },
      ),
    );
  }
}
