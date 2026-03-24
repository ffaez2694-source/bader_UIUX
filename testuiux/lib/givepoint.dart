import 'package:flutter/material.dart';
import 'package:testuiux/detialstask.dart';

class TeamProfileWithPointsGrant extends StatefulWidget {
  const TeamProfileWithPointsGrant({Key? key}) : super(key: key);
  @override
  State createState() => _TeamProfileWithPointsGrantState();
}

class _TeamProfileWithPointsGrantState extends State {
  int pointsToGrant = 100;
  void _showGrantPointsDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Row(
            children: [
              const CircleAvatar(
                child: Icon(Icons.person),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('فريق الأمل التطوعي',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('نشط', style: TextStyle(color: Colors.green)),
                ],
              )
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                  'فريق متخصص في المساعدة الإنسانية وتقديم الدعم للمحتاجين'),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Text('النقاط المخصصة:'),
                  const Spacer(),
                  IconButton(
                      onPressed: () {
                        setState(() {
                          if (pointsToGrant > 0) pointsToGrant--;
                        });
                      },
                      icon: const Icon(Icons.remove)),
                  Container(
                      width: 60,
                      alignment: Alignment.center,
                      child: Text(pointsToGrant.toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold))),
                  IconButton(
                      onPressed: () {
                        setState(() {
                          pointsToGrant++;
                        });
                      },
                      icon: const Icon(Icons.add)),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text('تم منح $pointsToGrant نقطة للفريق')),
                    );
                  },
                  child: const Text('منح'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: _showGrantPointsDialog,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => TaskDetailScreen()));
                },
                child: Text("data")),
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.group, size: 60),
            ),
            const SizedBox(height: 12),
            const Text('فريق الأمل التطوعي',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('فريق تطوعي', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),
            const Text('1000 نقطة',
                style: TextStyle(fontWeight: FontWeight.bold)),
// باقي مكونات الواجهة حسب التصميم الذي تريده.
          ],
        ),
      ),
    );
  }
}
