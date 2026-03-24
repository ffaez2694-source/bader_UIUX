import 'package:flutter/material.dart';
import 'package:testuiux/postofbose.dart';
import 'package:testuiux/sidepage.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen();
  @override
  State createState() => _EventsScreenState();
}

class _EventsScreenState extends State {
  final List filters = ['كلها', 'يوم التطوع', 'رياضية', 'حملات بنية'];
  String selectedFilter = 'كلها';
  final List<Map<String, dynamic>> upcomingEvents = [
    {
      'title': 'تنظيف الشاطئ الكبير',
      'date': 'السبت 15 أكتوبر',
      'startTime': '1:00 صباحا',
      'endTime': '10:00 ظهراً',
      'location': 'شاطئ الكورنيش',
      'description': 'انضم إلينا في حملة تنظيف الشاطئ ونشر الوعي بأهمية البيئة',
      'imageUrl': 'https://example.com/beach_cleanup.jpg',
      'tag': 'يوم التطوع',
    },
    {
      'title': 'ماراثون العائلة الخيري',
      'date': 'الجمعة 21 أكتوبر',
      'startTime': '8:00 صباحاً',
      'location': 'حديقة المدينة',
      'description': 'ماراثون ممتع لجميع أفراد العائلة لدعم قضية نبيلة',
      'imageUrl': 'https://example.com/family_marathon.jpg',
      'tag': 'فعالية رياضية',
    },
  ];
  final List<Map<String, dynamic>> thisWeekEvents = [
    {
      'title': 'ورشة عمل',
      'imageUrl': 'https://example.com/workshop.jpg',
      'tag': 'ورشة عمل',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const Icon(Icons.menu, color: Colors.black),
        title: Row(
          children: [
            const Text('شعار',
                style: TextStyle(
                    color: Colors.black, fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'ابحث...',
                  fillColor: Colors.grey.shade200,
                  filled: true,
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
// Banner
            ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => AnnouncementsScreen()));
                },
                child: Text("data")),
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  /* child: Image.network(
                    'https://example.com/volunteer_day.jpg',
                    height: 160,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),*/
                ),
                Positioned.fill(
                    child: Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.green,
                      backgroundColor: Colors.white.withOpacity(0.8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
// انضم الآن
                    },
                    child:
                        const Text('انضم الآن', style: TextStyle(fontSize: 18)),
                  ),
                ))
              ],
            ),
            const SizedBox(height: 12),
// Filters
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filters.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = filters[index];
                  final isSelected = selectedFilter == filter;
                  return ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    selectedColor: Colors.green,
                    onSelected: (selected) {
                      setState(() {
                        selectedFilter = filter;
                      });
                    },
                    backgroundColor: Colors.grey.shade200,
                    labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
// Upcoming Events Header
            const Text(
              'فعاليات قادمة',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
// Upcoming Events List
            ...upcomingEvents
                .where((e) =>
                    selectedFilter == 'كلها' || e['tag'] == selectedFilter)
                .map((e) => Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    topRight: Radius.circular(12)),
                                child: Image.network(
                                  e['imageUrl'],
                                  width: double.infinity,
                                  height: 140,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                  top: 8,
                                  left: 8,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                        color: Colors.orangeAccent,
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    child: Text(
                                      e['tag'],
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ))
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e['title'],
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                                const SizedBox(height: 8),
                                Text(e['description']),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(Icons.calendar_today,
                                        size: 16, color: Colors.black54),
                                    const SizedBox(width: 6),
                                    Text(e['date'],
                                        style: const TextStyle(
                                            color: Colors.black54)),
                                    const SizedBox(width: 16),
                                    const Icon(Icons.access_time,
                                        size: 16, color: Colors.black54),
                                    const SizedBox(width: 6),
                                    Text('${e['startTime']} - ${e['endTime']}',
                                        style: const TextStyle(
                                            color: Colors.black54)),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    const Icon(Icons.location_on,
                                        size: 16, color: Colors.black54),
                                    const SizedBox(width: 6),
                                    Text(e['location'],
                                        style: const TextStyle(
                                            color: Colors.black54)),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                ElevatedButton(
                                  onPressed: () {},
                                  child: const Text('سجل الآن'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),
            const SizedBox(height: 12),
// This Week Events Header
            const Text(
              'فعاليات هذا الأسبوع',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
// This Week Events List
            ...thisWeekEvents
                .map((e) => Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12)),
                            child: Image.network(
                              e['imageUrl'],
                              width: double.infinity,
                              height: 140,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              e['title'],
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
// اضافة فعالية جديدة
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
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
