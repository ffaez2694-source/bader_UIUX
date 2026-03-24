import 'package:flutter/material.dart';

class NotificationsSettingsScreen extends StatefulWidget {
  const NotificationsSettingsScreen({Key? key}) : super(key: key);

  @override
  _NotificationsSettingsScreenState createState() =>
      _NotificationsSettingsScreenState();
}

class _NotificationsSettingsScreenState
    extends State<NotificationsSettingsScreen> {
  bool emailNotifications = true;
  bool volunteerOpportunitiesJoin = true;
  bool volunteerOpportunitiesCreate = true;
  bool membersNotificationsNewTeam = true;
  bool membersNotificationsJoinApp = true;
  bool postsLikeNotifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإشعارات'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('الإشعارات عبر البريد الإلكتروني'),
            subtitle:
                const Text('السماح بتلقي الإشعارات عبر البريد الإلكتروني'),
            value: emailNotifications,
            onChanged: (val) {
              setState(() {
                emailNotifications = val;
              });
            },
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('إشعارات الفرص التطوعية'),
            subtitle: const Text(
                'تفعيل الإشعارات انضمام المتطوعين للفرصة التطوعية'),
            value: volunteerOpportunitiesJoin,
            onChanged: (val) {
              setState(() {
                volunteerOpportunitiesJoin = val;
              });
            },
          ),
          SwitchListTile(
            title: const Text('تفعيل الإشعارات طلب إنشاء فرصة تطوعية'),
            subtitle: const Text(
                'تفعيل الإشعارات طلب إنشاء فرصة تطوعية'),
            value: volunteerOpportunitiesCreate,
            onChanged: (val) {
              setState(() {
                volunteerOpportunitiesCreate = val;
              });
            },
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('إشعارات الأعضاء'),
            subtitle: const Text('تفعيل الإشعارات عند إنشاء فرق جديدة'),
            value: membersNotificationsNewTeam,
            onChanged: (val) {
              setState(() {
                membersNotificationsNewTeam = val;
              });
            },
          ),
          SwitchListTile(
            title: const Text('تفعيل الإشعارات المتعلّقة بانضمام أعضاء جديد للتطبيق'),
            subtitle: const Text('تفعيل الإشعارات المتعلّقة بانضمام أعضاء جديد للتطبيق'),
            value: membersNotificationsJoinApp,
            onChanged: (val) {
              setState(() {
                membersNotificationsJoinApp = val;
              });
            },
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('إشعارات المنشورات'),
            subtitle: const Text('تفعيل الإشعارات عند الإعجاب بمنشور'),
            value: postsLikeNotifications,
            onChanged: (val) {
              setState(() {
                postsLikeNotifications = val;
              });
            },
          ),
        ],
      ),
    );
  }
}
