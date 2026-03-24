import 'package:flutter/material.dart';

class ManagerSettingsScreen extends StatefulWidget {
  const ManagerSettingsScreen({Key? key}) : super(key: key);

  @override
  State<ManagerSettingsScreen> createState() => _ManagerSettingsScreenState();
}

class _ManagerSettingsScreenState extends State<ManagerSettingsScreen> {
  final TextEditingController emailController = TextEditingController(text: 'example@gmail.com');
  final TextEditingController usernameController = TextEditingController(text: 'اتحاد الملتقيات الشبابية التطوعية');

  String selectedManager = 'أحمد السهيلي';
  final List<String> managers = ['أحمد السهيلي', 'مدير آخر'];

  @override
  void dispose() {
    emailController.dispose();
    usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    Widget sectionTitle(String title) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.green)),
      );
    }

    Widget listTileItem(String title, VoidCallback onTap) {
      return ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('إعدادات المدير'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          sectionTitle('الحسابات المحظورة'),
          listTileItem('حسابات المتطوعين', () {}),
          listTileItem('حسابات الفرق', () {}),
          const Divider(),
          sectionTitle('تغيير البريد الإلكتروني'),
          TextField(
            controller: emailController,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              suffixIcon: TextButton(
                onPressed: () {},
                child: const Text('تغيير'),
              ),
            ),
          ),
          sectionTitle('تغيير اسم المستخدم'),
          TextField(
            controller: usernameController,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              suffixIcon: TextButton(
                onPressed: () {},
                child: const Text('تغيير'),
              ),
            ),
          ),
          sectionTitle('تغيير مدير الحساب'),
          DropdownButtonFormField<String>(
            decoration: InputDecoration(
                border: OutlineInputBorder()
            ),
            value: selectedManager,
            items: managers.map((manager) => DropdownMenuItem<String>(
              value: manager,
              child: Text(manager),
            )).toList(),
            onChanged: (val){
              setState(() {
                selectedManager = val ?? selectedManager;
              });
            },
          ),
          const SizedBox(height: 16),
          ElevatedButton(
              onPressed: () {},
              child: const Text('تغيير مدير الحساب')
          ),
        ],
      ),
    );
  }
}
