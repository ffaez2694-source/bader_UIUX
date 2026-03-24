import 'package:flutter/material.dart';

class TeamDrawer extends StatelessWidget {
  const TeamDrawer({Key? key}) : super(key: key);
  Widget buildDrawerItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.green),
      title: Text(
        label,
        style: TextStyle(
          color: color ?? Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
// Header
            Container(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              color: Colors.green.withOpacity(0.1),
              child: Row(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.grey.shade300,
                        child: const Icon(
                          Icons.group,
                          size: 32,
                          color: Colors.white,
                        ),
                      ),
                      Positioned(
                        bottom: 4,
                        right: 4,
                        child: CircleAvatar(
                          radius: 8,
                          backgroundColor: Colors.green,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'فريق الأمل التطوعي',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      Text(
                        'فريق تطوعي',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      )
                    ],
                  ),
                ],
              ),
            ),
            const Divider(),
// قائمة العناصر
            Expanded(
              child: ListView(
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text(
                      'الإجراءات الأساسية',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: Colors.black87),
                    ),
                  ),
                  buildDrawerItem(
                    icon: Icons.account_circle_outlined,
                    label: 'حساب المؤسسة',
                    onTap: () {
// نافذة حساب المؤسسة
                    },
                  ),
                  buildDrawerItem(
                    icon: Icons.shield_outlined,
                    label: 'كشف النقاط',
                    onTap: () {},
                  ),
                  buildDrawerItem(
                    icon: Icons.book_outlined,
                    label: 'الدليل',
                    onTap: () {},
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text(
                      'الإدارة',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: Colors.black87),
                    ),
                  ),
                  buildDrawerItem(
                    icon: Icons.assignment_ind_outlined,
                    label: 'إضافة مهمة',
                    onTap: () {},
                  ),
                  buildDrawerItem(
                    icon: Icons.event_available_outlined,
                    label: 'إضافة فعالية',
                    onTap: () {},
                  ),
                  buildDrawerItem(
                    icon: Icons.description_outlined,
                    label: 'نماذج واستبيانات',
                    onTap: () {},
                  ),
                  buildDrawerItem(
                    icon: Icons.person_add_alt_outlined,
                    label: 'دعوة للعضوية',
                    onTap: () {},
                  ),
                  const Divider(),
                  buildDrawerItem(
                    icon: Icons.logout,
                    label: 'تسجيل الخروج',
                    color: Colors.red,
                    onTap: () {},
                  ),
                  buildDrawerItem(
                    icon: Icons.delete_outline,
                    label: 'حذف الحساب',
                    color: Colors.red,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
