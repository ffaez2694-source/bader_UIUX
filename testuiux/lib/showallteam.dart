import 'package:flutter/material.dart';
import 'package:testuiux/profile.dart';

class TeamsDirectoryScreen extends StatelessWidget {
  final List<Map<String, dynamic>> featuredInstitutions = [
    {'name': 'أمل الشباب', 'imageUrl': 'https://example.com/logo1.png'},
    {'name': 'رواد العطاء', 'imageUrl': 'https://example.com/logo2.png'},
    {'name': 'همة المجتمع', 'imageUrl': 'https://example.com/logo3.png'},
    {'name': 'شباب', 'imageUrl': 'https://example.com/logo4.png'},
  ];
  final List<Map<String, dynamic>> registeredInstitutions = [
    {
      'name': 'مدرسة كارديف الدولية',
      'type': 'مؤسسة تعليمية',
      'members': 0,
      'tasks': 0,
      'rating': 0,
      'imageUrl': 'https://example.com/cardiff.png'
    },
    {
      'name': 'معهد التكنولوجيا الحديثة',
      'type': 'مركز تدريب',
      'members': 120,
      'tasks': 50,
      'rating': 0,
      'imageUrl': 'https://example.com/tech_institute.png'
    },
  ];
  Widget buildStarRating(int rating) {
// For simplicity, ignore rating here as 0 stars in design
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 16,
        );
      }),
    );
  }

  Widget buildInstitutionCard(BuildContext context, Map<String, dynamic> inst) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            CircleAvatar(
              radius: 36,
              backgroundImage: NetworkImage(inst['imageUrl']),
              backgroundColor: Colors.grey[200],
            ),
            const SizedBox(height: 6),
            Text(
              inst['name'],
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            Text(
              inst['type'],
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),
            const SizedBox(height: 6),
            buildStarRating(inst['rating']),
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(inst['members'].toString(),
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const Text('الأعضاء', style: TextStyle(fontSize: 14)),
                  ],
                ),
                Column(
                  children: [
                    Text(inst['tasks'].toString(),
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const Text('المهام', style: TextStyle(fontSize: 14)),
                  ],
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
        title: const Text('دليل الفرق'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => TeamProfileScreen()));
              },
              child: Text("data")),
// Featured section
          Container(
            height: 100,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: featuredInstitutions.length,
              itemBuilder: (context, index) {
                final inst = featuredInstitutions[index];
                return Container(
                  width: 80,
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(inst['imageUrl']),
                        backgroundColor: Colors.grey[200],
                      ),
                      const SizedBox(height: 4),
                      Text(inst['name'],
                          style: const TextStyle(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center),
                    ],
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
                itemCount: registeredInstitutions.length,
                itemBuilder: (context, index) {
                  final inst = registeredInstitutions[index];
                  return buildInstitutionCard(context, inst);
                }),
          )
        ],
      ),
    );
  }
}
