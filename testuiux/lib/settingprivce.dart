// main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const PrivacySettingsApp());
}

class PrivacySettingsApp extends StatelessWidget {
  const PrivacySettingsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'إعدادات الخصوصية',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF3CB89E),
        scaffoldBackgroundColor: const Color(0xFFF8FDFB),
        fontFamily: 'Roboto', // استبدل بخط عربي إن رغبت
      ),
      home: const PrivacySettingsScreen(),
    );
  }
}

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({Key? key}) : super(key: key);

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  // حالات المفاتيح (افتراضية كلها false كما في التصميم)
  bool _hidePhone = false;
  bool _hideAddress = false;
  bool _hideEmail = false;
  bool _hideGender = false;
  bool _hideBirthDate = false;
  bool _hideSocialStatus = false;

  @override
  Widget build(BuildContext context) {
    // نغلف الشاشة بـ Directionality لضمان RTL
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
                      _buildTab('إعدادات الحساب'),
                      const SizedBox(width: 8),
                      _buildTab('الخصوصية', active: true),
                      const SizedBox(width: 8),
                      _buildTab('الإشعارات'),
                      const SizedBox(width: 8),
                      _buildTab('كلمة المرور'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // عنوان الصفحة
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Center(
                  child: Text(
                    'إعدادات الخصوصية',
                    style: TextStyle(
                      color: Color(0xFF0B5E4A),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // القائمة الرئيسية
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  children: [
                    _buildSectionTitle('الإعدادات العامة'),

                    const SizedBox(height: 6),

                    _buildSwitchTile(
                      title: 'إخفاء رقم الهاتف',
                      subtitle: 'إخفاء رقم الهاتف من ملفك العام',
                      value: _hidePhone,
                      onChanged: (v) => setState(() => _hidePhone = v),
                    ),
                    const Divider(height: 20),

                    _buildSwitchTile(
                      title: 'إخفاء العنوان',
                      subtitle: 'إخفاء عنوانك من العرض العام',
                      value: _hideAddress,
                      onChanged: (v) => setState(() => _hideAddress = v),
                    ),
                    const Divider(height: 20),

                    _buildSwitchTile(
                      title: 'إخفاء البريد الإلكتروني',
                      subtitle: 'إخفاء البريد الإلكتروني من ملفك',
                      value: _hideEmail,
                      onChanged: (v) => setState(() => _hideEmail = v),
                    ),
                    const Divider(height: 20),

                    _buildSwitchTile(
                      title: 'إخفاء الجنس',
                      subtitle: 'إخفاء معلومات الجنس',
                      value: _hideGender,
                      onChanged: (v) => setState(() => _hideGender = v),
                    ),
                    const Divider(height: 20),

                    _buildSwitchTile(
                      title: 'إخفاء تاريخ الميلاد',
                      subtitle: 'إخفاء تاريخ ميلادك من العرض العام',
                      value: _hideBirthDate,
                      onChanged: (v) => setState(() => _hideBirthDate = v),
                    ),
                    const Divider(height: 20),

                    _buildSwitchTile(
                      title: 'إخفاء الحالة الإجتماعية',
                      subtitle: 'إخفاء الحالة الاجتماعية من الملف',
                      value: _hideSocialStatus,
                      onChanged: (v) => setState(() => _hideSocialStatus = v),
                    ),
                    const Divider(height: 20),

                    const SizedBox(height: 20),

                    // مثال زر لحفظ الإعدادات (onPressed فارغ أو محاكاة)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            // هنا ضع منطق الحفظ أو استدعاء API
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('تم حفظ إعدادات الخصوصية (محاكاة)')),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            //primary: const Color(0xFF3CB89E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('حفظ الإعدادات', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // تبويب علوي بسيط
  Widget _buildTab(String title, {bool active = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF3CB89E) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        boxShadow: active
            ? [BoxShadow(color: Colors.green.withOpacity(0.06), blurRadius: 6, offset: const Offset(0, 3))]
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

  // عنوان قسم
  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black87)),
    );
  }

  // صف يحتوي عنوان، وصف ومفتاح تبديل
  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          // المساحة المتبقية للنصوص
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(title, textAlign: TextAlign.right, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Text(subtitle, textAlign: TextAlign.right, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
              ],
            ),
          ),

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

