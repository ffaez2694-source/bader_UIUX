import 'package:flutter/material.dart';
import 'package:testuiux/googleform.dart';

class VolunteerPostsScreen extends StatefulWidget {
  const VolunteerPostsScreen({Key? key}) : super(key: key);

  @override
  State<VolunteerPostsScreen> createState() => _VolunteerPostsScreenState();
}

class _VolunteerPostsScreenState extends State<VolunteerPostsScreen> {
  bool _isNewSelected = true;
  bool _isUrgentSelected = false;

  final List<Map<String, dynamic>> posts = [
    {
      'profileImage': 'https://example.com/image1.jpg',
      'name': 'جمعية الأمل الخيرية',
      'type': 'مؤسسة',
      'timeAgo': '2 ساعة',
      'title': 'حملة تنظيف الشاطئ الكبرى في الخور',
      'description': 'شاركت جمعية الأمل الخيرية في حملة تنظيف واسعة ...',
      'likes': 125,
      'shares': 30,
      'postImage': 'https://example.com/beach_cleanup.jpg',
      'report': true,
    },
    {
      'profileImage': 'https://example.com/image2.jpg',
      'name': 'ليل أحمد',
      'type': 'متطوع',
      'timeAgo': '45 دقيقة',
      'title': 'تجربتي الأولى في إطعام كبار السن',
      'description': 'كان يوماً مؤثراً قضيتة في دار رعاية المسنين...',
      'likes': 88,
      'shares': 12,
      'postImage': 'https://example.com/feeding_elderly.jpg',
      'post': true,
    },
    {
      'profileImage': null,
      'name': 'فريق أثر التطوعي',
      'type': 'مؤسسة',
      'timeAgo': 'أمس',
      'title': 'ورشة عمل لتدريب المتطوعين الجدد',
      'description': 'ضم مركز قطر للعمل التطوعي ورشة عمل مكثفة لتدريب...',
      'likes': 0,
      'shares': 0,
      'postImage': 'https://example.com/workshop.jpg',
      'report': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('شعار', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'بحث...',
                  fillColor: Colors.white,
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: const Icon(Icons.search),
                ),
              ),
            ),
          ],
        ),
        leadingWidth: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: const Text('الجديد'),
                  selected: _isNewSelected,
                  onSelected: (bool selected) {
                    setState(() {
                      _isNewSelected = true;
                      _isUrgentSelected = false;
                    });
                  },
                ),
                const SizedBox(width: 10),
                ChoiceChip(
                  label: const Text('العاجل'),
                  selected: _isUrgentSelected,
                  onSelected: (bool selected) {
                    setState(() {
                      _isUrgentSelected = true;
                      _isNewSelected = false;
                    });
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: post['profileImage'] != null
                                  ? NetworkImage(post['profileImage'])
                                  : null,
                              child: post['profileImage'] == null
                                  ? const Icon(Icons.person)
                                  : null,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    post['name'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text('${post['type']} • ${post['timeAgo']}'),
                                ],
                              ),
                            ),
                            if (post['report'] == true)
                              TextButton(
                                onPressed: () {},
                                child: const Text(
                                  'تقرير',
                                  style: TextStyle(color: Colors.blue),
                                ),
                              ),
                            if (post['post'] == true)
                              TextButton(
                                onPressed: () {},
                                child: const Text(
                                  'منشور',
                                  style: TextStyle(color: Colors.blue),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          post['title'],
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 6),
                        Text(post['description']),
                        TextButton(
                          onPressed: () {},
                          child: const Text('عرض المزيد'),
                        ),
                        if (post['postImage'] != null)
                          Image.network(post['postImage']),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(Icons.favorite_border),
                            const SizedBox(width: 5),
                            Text('${post['likes']}'),
                            const SizedBox(width: 20),
                            const Icon(Icons.share),
                            const SizedBox(width: 5),
                            Text('${post['shares']}'),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => CreateSurveyPage()));
              },
              child: Text("data")),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.campaign), label: 'إعلانات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.event_note), label: 'الفعاليات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.assignment), label: 'المهام'),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'الرسائل'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
        ],
      ),
    );
  }
}
