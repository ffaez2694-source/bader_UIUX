import 'package:flutter/material.dart';
import 'package:testuiux/sharemembers.dart';

class TeamProfileScreen extends StatefulWidget {
  const TeamProfileScreen({Key? key}) : super(key: key);
  @override
  State createState() => _TeamProfileScreenState();
}

class _TeamProfileScreenState extends State
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _summaryController = TextEditingController(
      text: 'نحن فريق الأمل التطوعي...'); // نيبا مختصرة مبدئية
  final TextEditingController _aboutController =
      TextEditingController(text: 'فريق الأمل التطوعي هو منظمة...');
  final TextEditingController _addressController = TextEditingController(
      text: 'المدينة: سبئون\nالمنطقة: حي الثورة\nالشارع:');
  final TextEditingController _contactController = TextEditingController(
      text:
          'رقم الهاتف: +967 770 123 456\nالبريد الإلكتروني: info@amalteam.org');
  @override
  void initState() {
    _tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _summaryController.dispose();
    _aboutController.dispose();
    _addressController.dispose();
    _contactController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Widget buildEditableField(
      TextEditingController controller, String label, IconData icon) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.blueGrey),
                const SizedBox(width: 8),
                Text(label,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const Spacer(),
                Icon(Icons.edit, size: 20, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              maxLines: null,
              decoration: const InputDecoration(border: InputBorder.none),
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
        title: const Text('الملف الشخصي'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
// تفعيل الإعدادات
            },
          )
        ],
      ),
      body: Column(
        children: [
          ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => InviteMemberScreen()));
              },
              child: Text("data")),
          SizedBox(height: 12),
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                height: 120,
                color: Colors.blueGrey.shade50,
              ),
              Positioned(
                top: 50,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey.shade400,
                  child: const Icon(Icons.group, size: 60, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
          Text('فريق الأمل التطوعي',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade700)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
                color: Colors.blue.shade800,
                borderRadius: BorderRadius.circular(20)),
            child:
                const Text('فريق تطوعي', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 8),
          Text('1000 نقطة', style: TextStyle(color: Colors.blueGrey.shade700)),
          const SizedBox(height: 12),
          TabBar(
            controller: _tabController,
            labelColor: Colors.blue.shade800,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue.shade800,
            tabs: const [
              Tab(text: 'معلومات الفريق'),
              Tab(text: 'منشورات'),
              Tab(text: 'مهامي'),
              Tab(text: 'فعالياتي'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // معلومات الفريق
                SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(
                                'https://randomuser.me/api/portraits/men/45.jpg'),
                          ),
                          title: const Text('مدير الفريق'),
                          subtitle: const Text('أحمد السهلي'),
                        ),
                      ),
                      buildEditableField(_summaryController, 'نبذة مختصرة',
                          Icons.info_outline),
                      buildEditableField(_aboutController, 'حول', Icons.info),
                      buildEditableField(
                          _addressController, 'العنوان', Icons.location_on),
                      buildEditableField(_contactController, 'معلومات التواصل',
                          Icons.contact_phone),
                    ],
                  ),
                ),

                // منشورات - placeholder
                Center(child: Text('منشورات')),

                // مهامي - placeholder
                Center(child: Text('مهامي')),

                // فعالياتي - placeholder
                Center(child: Text('فعالياتي')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
