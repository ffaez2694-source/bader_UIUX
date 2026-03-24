/*// lib/create_team_request.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // استخدام اختياري للـ API

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // تأكد من إضافة اتجاه RTL عند الحاجة
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'طلب إنشاء فريق',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF3CB89E),
        scaffoldBackgroundColor: const Color(0xFFF8FDFB),
        fontFamily: 'Roboto', // استبدل بخط عربي إذا أردت
      ),
      home: const CreateTeamRequestScreen(),
    );
  }
}

class CreateTeamRequestScreen extends StatefulWidget {
  const CreateTeamRequestScreen({Key? key}) : super(key: key);

  @override
  State<CreateTeamRequestScreen> createState() =>
      _CreateTeamRequestScreenState();
}

class _CreateTeamRequestScreenState extends State<CreateTeamRequestScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _teamNameCtrl = TextEditingController();
  final TextEditingController _teamGoalCtrl = TextEditingController();
  final TextEditingController _cityCtrl = TextEditingController();

  bool _isSubmitting = false;

  String? _selectedField;
  final List<String> _fields = [
    'التعليم',
    'الرعاية الصحية',
    'تنظيم الفعاليات',
    'المساعدات الإنسانية',
    'التدريب',
    'البيئة'
  ];

  @override
  void dispose() {
    _teamNameCtrl.dispose();
    _teamGoalCtrl.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitMock() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(seconds: 2)); // محاكاة
    setState(() => _isSubmitting = false);

    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('تم الإرسال'),
        content: const Text(
            'تم استلام طلبك لإنشاء الفريق. ستتم مراجعته من قِبل الإدارة.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('حسناً'),
          )
        ],
      ),
    );
  }

  // مثال: دالة إرسال إلى API (استبدل URL والهيكل بحسب الـ backend)
  Future<void> _submitToApi() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);

    final url = Uri.parse('https://example.com/api/create_team'); // استبدل
    final body = {
      'team_name': _teamNameCtrl.text.trim(),
      'team_goal': _teamGoalCtrl.text.trim(),
      'field': _selectedField ?? '',
      'city': _cityCtrl.text.trim(),
    };

    try {
      final res = await http.post(url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(body));

      setState(() => _isSubmitting = false);

      if (res.statusCode == 200 || res.statusCode == 201) {
        if (!mounted) return;
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('تم الإرسال'),
            content: const Text('تم استلام طلبك وسيتم مراجعته.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('حسناً'),
              )
            ],
          ),
        );
      } else {
        if (!mounted) return;
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('فشل الإرسال'),
            content:
                Text('حدث خطأ: ${res.statusCode}. الرجاء المحاولة لاحقًا.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('حسناً'),
              )
            ],
          ),
        );
      }
    } catch (e) {
      setState(() => _isSubmitting = false);
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('خطأ في الاتصال'),
          content: Text('تعذر الاتصال بالخادم: $e'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('حسناً'),
            )
          ],
        ),
      );
    }
  }

  void _onSubmit({bool useApi = false}) {
    if (useApi) {
      _submitToApi();
    } else {
      _submitMock();
    }
  }

  @override
  Widget build(BuildContext context) {
    // نلف الشاشة بـ Directionality لضمان RTL
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
          ),
          centerTitle: true,
          title: const Text(
            'طلب إنشاء فريق',
            style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
          ),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            children: [
              const Text(
                'ملاحظة: سيتم ترقية صلاحية إنشاء وإدارة فريق تطوعي خاص بك. يتيح لك إنشاء فرص تطوعية.',
                style: TextStyle(color: Colors.black87),
              ),
              const SizedBox(height: 12),
              const Text('خطوة 1 من 1', style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 12),

              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // اسم الفريق
                    _buildInputLabel('اسم الفريق'),
                    const SizedBox(height: 6),
                    _buildTextField(
                      controller: _teamNameCtrl,
                      hint: 'أدخل اسم الفريق المقترح',
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'الرجاء إدخال اسم الفريق';
                        }
                        if (v.trim().length < 3) {
                          return 'الاسم يجب أن يكون 3 أحرف على الأقل';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),

                    // هدف الفريق (متعدد الأسطر)
                    _buildInputLabel('هدف الفريق'),
                    const SizedBox(height: 6),
                    _buildTextField(
                      controller: _teamGoalCtrl,
                      hint:
                          'اشرح هدف فريقك باختصار (مثال: تقديم المساعدة للمحتاجين في منطقتنا)',
                      maxLines: 5,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'الرجاء كتابة هدف الفريق';
                        }
                        if (v.trim().length < 10) {
                          return 'الهدف قصير جدًا';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),

                    // مجال التطوع - Dropdown
                    _buildInputLabel('مجال التطوع'),
                    const SizedBox(height: 6),
                    _buildDropdown(
                      value: _selectedField,
                      items: _fields,
                      hint: 'اختر مجال التطوع',
                      onChanged: (v) => setState(() => _selectedField = v),
                    ),
                    const SizedBox(height: 12),

                    // المدينة
                    _buildInputLabel('المدينة'),
                    const SizedBox(height: 6),
                    _buildTextField(
                      controller: _cityCtrl,
                      hint: 'أدخل المدينة أو منطقة العمل',
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'الرجاء إدخال المدينة';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    // صندوق المعلومات المنسق
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFFAF8),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'شكراً لك\nتم استلام طلبك لإنشاء فريق تطوعي، وسيتم مراجعته من قِبل الإدارة وسيصلك إشعار عند اتخاذ القرار.',
                        style: TextStyle(color: Colors.black87),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // زر الإرسال الرئيسي
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed:
                            _isSubmitting ? null : () => _onSubmit(useApi: false),
                        style: ElevatedButton.styleFrom(
//primary: const Color(0xFF3CB89E),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _isSubmitting
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'إرسال الطلب',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // زر إرسال عبر API (اختياري للتجربة)
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: OutlinedButton(
                        onPressed:
                            _isSubmitting ? null : () => _onSubmit(useApi: true),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        child: const Text('إرسال (API)'),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputLabel(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        text,
        style: const TextStyle(fontSize: 14, color: Colors.black87),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    String? hint,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF3CB89E)),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required String hint,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: value,
          hint: Text(hint),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
*/
