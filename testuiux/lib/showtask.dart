import 'package:flutter/material.dart';
import 'package:testuiux/showallteam.dart';

class TasksByCategoryScreen extends StatefulWidget {
  const TasksByCategoryScreen({Key? key}) : super(key: key);

  @override
  State<TasksByCategoryScreen> createState() => _TasksByCategoryScreenState();
}

class _TasksByCategoryScreenState extends State<TasksByCategoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> categories = [
    'الكل',
    'التعليم',
    'الصحة',
    'الدعم النفسي',
  ];

  final List<Map<String, dynamic>> tasks = [
    {
      'category': 'خدمات عائلية',
      'title': 'حملة توزيع مياه للأسر',
      'description': 'خدمات عائلية: توزيع مياه شرب على الأسر المتأثرة',
      'points': 5,
      'provider': 'فريق الأمل التطوعي',
      'duration': 'يوم ١',
      'participants': 1,
      'image': 'https://example.com/image1.jpg',
    },
    {
      'category': 'الدعم النفسي',
      'title': 'زيارة دور المسنين',
      'description':
          'الدعم النفسي: ساعة من الحديث والإبتسامات وتقديم المساعدة البسيطة.',
      'points': 10,
      'provider': 'فريق أجمل',
      'duration': 'يوم ٢',
      'participants': 2,
      'image': 'https://example.com/image2.jpg',
    },
    {
      'category': 'خدمات عائلية',
      'title': 'غذاؤكم علينا',
      'description': 'خدمات عائلية: تحضير باكجات غذائية',
      'points': 11,
      'provider': 'جمعية باب الخير للعمل التطوعي',
      'duration': 'انتهت',
      'participants': 5,
      'image': 'https://example.com/image3.jpg',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  List<Map<String, dynamic>> getTasksForCategory(String category) {
    if (category == 'الكل') {
      return tasks;
    }
    return tasks.where((task) => task['category'] == category).toList();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget buildTaskCard(Map<String, dynamic> task) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
               /* child: Image.network(
                  task['image'],
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),*/
              ),
              Positioned(
                left: 16,
                top: 16,
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.green,
                  child: Text(
                    '${task['points']}',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Positioned(
                right: 16,
                top: 16,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white70,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    task['provider'],
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task['title'],
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(task['description']),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'تقديم',
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.person, size: 16),
                            const SizedBox(width: 4),
                            Text('${task['participants']}'),
                          ],
                        ),
                        const SizedBox(width: 12),
                        Row(
                          children: [
                            const Icon(Icons.access_time, size: 16),
                            const SizedBox(width: 4),
                            Text(task['duration']),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    print("BUILD TasksByCategoryScreen");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'المهام حسب الفئات',
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.sort, color: Colors.black),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.green,
          labelColor: Colors.green,
          unselectedLabelColor: Colors.grey,
          isScrollable: true,
          tabs: categories.map((e) => Tab(text: e)).toList(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    debugPrint("TEST BUTTON PRESSED");

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TeamsDirectoryScreen(),
                      ),
                    );
                  },
                  child: const Text("زر تجريبي"),
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: categories.map((category) {
                  final filteredTasks = getTasksForCategory(category);

                  if (filteredTasks.isEmpty) {
                    return const Center(child: Text('لا يوجد مهام'));
                  }

                  return ListView.builder(
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      return buildTaskCard(filteredTasks[index]);
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("FLOATING WORKS");
        },
        child: const Icon(Icons.bug_report),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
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
