// lib/change_password_screen.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // تطبيق تجريبي لعرض شاشة تغيير كلمة المرور
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تغيير كلمة المرور',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF3CB89E),
        scaffoldBackgroundColor: const Color(0xFFF8FDFB),
        fontFamily: 'Roboto', // يمكن تغييره لخط عربي
      ),
      home: const ChangePasswordScreen(),
    );
  }
}

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({Key? key}) : super(key: key);

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _currentCtrl = TextEditingController();
  final TextEditingController _newCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  String? _validateCurrent(String? v) {
    if (v == null || v.trim().isEmpty) return 'الرجاء إدخال كلمة المرور الحالية';
    if (v.length < 6) return 'كلمة المرور قصيرة';
    return null;
  }

  String? _validateNew(String? v) {
    if (v == null || v.trim().isEmpty) return 'الرجاء إدخال كلمة المرور الجديدة';
    if (v.length < 8) return 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
    return null;
  }

  String? _validateConfirm(String? v) {
    if (v == null || v.trim().isEmpty) return 'الرجاء تأكيد كلمة المرور';
    if (v != _newCtrl.text) return 'تأكيد كلمة المرور لا يطابق';
    return null;
  }

  Future<void> _handleChange() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);
    // محاكاة طلب الشبكة
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isSubmitting = false);

    if (!mounted) return;
    // هنا يمكنك استبدال المنطق بدعوة إلى API حقيقي
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('تم التغيير'),
        content: const Text('تم تحديث كلمة المرور بنجاح.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('حسناً'),
          ),
        ],
      ),
    );

    // مسح الحقول بعد النجاح (اختياري)
    _currentCtrl.clear();
    _newCtrl.clear();
    _confirmCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    // نضمن RTL فقط لهذه الشاشة عبر Directionality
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
            style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
          ),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            children: [
              // التبويبات فوق (تمثيل بسيط)
              SizedBox(
                height: 48,
                child: Row(
                  children: [
                    // زر ارجاع فاني؟ هنا عرض تبويبات وهمية
                    Expanded(
                      child: Container(
                        alignment: Alignment.centerRight,
                        child: const Text(
                          'كلمة المرور',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    // تصميم خارجي للتبويبات
                    Expanded(
                      flex: 3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildTab('كلمة المرور', active: true),
                          _buildTab('الاشعارات'),
                          _buildTab('الخصوصية'),
                          _buildTab('إعدادات الحساب'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // عنوان التغيير
              const Center(
                child: Text(
                  'تغيير كلمة المرور',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0B5E4A),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // النموذج
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildLabeledField(
                      label: 'كلمة المرور الحالية',
                      child: TextFormField(
                        controller: _currentCtrl,
                        obscureText: _obscureCurrent,
                        validator: _validateCurrent,
                        decoration: InputDecoration(
                          hintText: 'أدخل كلمة المرور الحالية',
                          suffixIcon: IconButton(
                            icon: Icon(_obscureCurrent
                                ? Icons.visibility_off
                                : Icons.visibility),
                            onPressed: () {
                              setState(() => _obscureCurrent = !_obscureCurrent);
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'كلمة المرور الجديدة',
                      child: TextFormField(
                        controller: _newCtrl,
                        obscureText: _obscureNew,
                        validator: _validateNew,
                        decoration: InputDecoration(
                          hintText: 'أدخل كلمة مرور جديدة',
                          suffixIcon: IconButton(
                            icon: Icon(
                                _obscureNew ? Icons.visibility_off : Icons.visibility),
                            onPressed: () {
                              setState(() => _obscureNew = !_obscureNew);
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLabeledField(
                      label: 'تأكيد كلمة المرور الجديدة',
                      child: TextFormField(
                        controller: _confirmCtrl,
                        obscureText: _obscureConfirm,
                        validator: _validateConfirm,
                        decoration: InputDecoration(
                          hintText: 'أكد كلمة المرور الجديدة',
                          suffixIcon: IconButton(
                            icon: Icon(_obscureConfirm
                                ? Icons.visibility_off
                                : Icons.visibility),
                            onPressed: () {
                              setState(() => _obscureConfirm = !_obscureConfirm);
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // زر التغيير
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _handleChange,
                        style: ElevatedButton.styleFrom(
                         // primary: const Color(0xFF3CB89E),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _isSubmitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.0,
                                ),
                              )
                            : const Text(
                                'تغيير',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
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

  Widget _buildTab(String title, {bool active = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF3CB89E) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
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

  Widget _buildLabeledField({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(alignment: Alignment.centerRight, child: Text(label, style: const TextStyle(color: Colors.black87))),
        const SizedBox(height: 6),
        Material(
          elevation: 0,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}

