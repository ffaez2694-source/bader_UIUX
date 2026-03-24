// lib/notifications_settings.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const NotificationsApp());
}

class NotificationsApp extends StatelessWidget {
  const NotificationsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'الإعدادات - الإشعارات',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF3CB89E),
        scaffoldBackgroundColor: const Color(0xFFF6FCFB),
        fontFamily: 'Roboto', // استبدل بخط عربي لو رغبت
      ),
      home: const NotificationsSettingsScreen(),
    );
  }
}

class NotificationsSettingsScreen extends StatefulWidget {
  const NotificationsSettingsScreen({Key? key}) : super(key: key);

  @override
  State<NotificationsSettingsScreen> createState() =>
      _NotificationsSettingsScreenState();
}

class _NotificationsSettingsScreenState
    extends State<NotificationsSettingsScreen> {
  // حالات المفاتيح (افتراضية)
  bool _emailNotifications = true;
  bool _opportunitiesNotifications = true;
  bool _membershipNotifications = true;
  bool _postsNotifications = false;
  bool _otherNotifications = true;

  @override
  Widget build(BuildContext context) {
    // Directionality محلي لضمان RTL
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          centerTitle: true,
          title: const Text(
            'الإعدادات',
            style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w700),
          ),
        ),

        // المحتوى
        body: SafeArea(
          child: Column(
            children: [
              // شريط التبويبات العلوي المبسط
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      _buildTab('كلمة المرور', active: false),
                      const SizedBox(width: 8),
                      _buildTab('الإشعارات', active: true),
                      const SizedBox(width: 8),
                      _buildTab('الخصوصية', active: false),
                      const SizedBox(width: 8),
                      _buildTab('إعدادات الحساب', active: false),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // عنوان الصفحة
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    'الإشعارات',
                    style: TextStyle(
                      color: Color(0xFF0B5E4A),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // قائمة الإعدادات
              Expanded(
                child: ListView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  children: [
                    _buildSettingTile(
                      title: 'الإشعارات عبر البريد الإلكتروني',
                      subtitle: 'السماح بتلقي الإشعارات عبر البريد الإلكتروني',
                      value: _emailNotifications,
                      onChanged: (v) =>
                          setState(() => _emailNotifications = v),
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'إشعارات الفرص التطوعية',
                      subtitle: 'تفعيل الإشعارات للفرص التطوعية الجديدة',
                      value: _opportunitiesNotifications,
                      onChanged: (v) =>
                          setState(() => _opportunitiesNotifications = v),
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'إشعارات العضويات',
                      subtitle: 'تفعيل الإشعارات عند الموافقة على الإنضمام لفرِيق',
                      value: _membershipNotifications,
                      onChanged: (v) =>
                          setState(() => _membershipNotifications = v),
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'إشعارات المنشورات',
                      subtitle: 'تفعيل الإشعارات عند الإعجاب بمنشور',
                      value: _postsNotifications,
                      onChanged: (v) =>
                          setState(() => _postsNotifications = v),
                    ),
                    const Divider(),
                    _buildSettingTile(
                      title: 'أخرى',
                      subtitle: 'السماح بتلقي الإشعارات عند الحصول على نقاط تطوعية',
                      value: _otherNotifications,
                      onChanged: (v) => setState(() => _otherNotifications = v),
                    ),
                    const Divider(),
                    const SizedBox(height: 24),
                    // مثال زر حفظ التغييرات — onPressed فارغ كما طلبت
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            // ضع هنا منطق الحفظ أو استدعاء API
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('تم حفظ الإعدادات (محاكاة)')),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                           // primary: const Color(0xFF3CB89E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'حفظ التغييرات',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // قطعة لإنشاء تبويب صغير
  Widget _buildTab(String title, {bool active = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF3CB89E) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        boxShadow: active
            ? [
                BoxShadow(
                  color: Colors.green.withOpacity(0.08),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                )
              ]
            : null,
      ),
      child: Text(
        title,
        style: TextStyle(
          color: active ? Colors.white : Colors.black54,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Widget لإعداد واحد مع عنوان، وصف ومفتاح تبديل
  Widget _buildSettingTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      child: Row(
        children: [
          // النصوص على اليمين (RTL) مع توسيع
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  textAlign: TextAlign.right,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),

          // مسافة بين النص والمفتاح
          const SizedBox(width: 12),

          // مفتاح التبديل
          Transform.scale(
            scale: 1.05,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeColor: Colors.white,
              activeTrackColor: const Color(0xFF3CB89E),
              inactiveTrackColor: Colors.grey.shade300,
              inactiveThumbColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

