import 'package:flutter/material.dart';

void main() {
  runApp(const AccountSettingsApp());
}

class AccountSettingsApp extends StatelessWidget {
  const AccountSettingsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'إعدادات الحساب',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF3CB89E),
        scaffoldBackgroundColor: const Color(0xFFF8FDFB),
        fontFamily: 'Roboto', // استبدل بخط عربي إن رغبت
      ),
      home: const AccountSettingsScreen(),
    );
  }
}

class AccountSettingsScreen extends StatefulWidget {
  const AccountSettingsScreen({Key? key}) : super(key: key);

  @override
  State<AccountSettingsScreen> createState() => _AccountSettingsScreenState();
}

class _AccountSettingsScreenState extends State<AccountSettingsScreen> {
  final _emailFormKey = GlobalKey<FormState>();
  final _usernameFormKey = GlobalKey<FormState>();

  final TextEditingController _emailCtrl = TextEditingController(text: 'example@gmail.com');
  final TextEditingController _usernameCtrl = TextEditingController(text: 'إتحاد المتطوعات الشبابية التطوعية');

  bool _isSubmittingEmail = false;
  bool _isSubmittingUsername = false;
  bool _isDeleting = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _usernameCtrl.dispose();
    super.dispose();
  }

  Future<void> _changeEmail() async {
    if (!(_emailFormKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmittingEmail = true);
    await Future.delayed(const Duration(seconds: 2)); // محاكاة معالجة
    setState(() => _isSubmittingEmail = false);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تحديث البريد الإلكتروني (محاكاة)')),
    );
  }

  Future<void> _changeUsername() async {
    if (!(_usernameFormKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmittingUsername = true);
    await Future.delayed(const Duration(seconds: 2)); // محاكاة معالجة
    setState(() => _isSubmittingUsername = false);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تحديث اسم المستخدم (محاكاة)')),
    );
  }

  Future<void> _deleteAccount() async {
    // إظهار تأكيد قبل الحذف
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تأكيد الحذف'),
          content: const Text('ملاحظة: عند حذف الحساب سيتم حذف جميع البيانات بشكل نهائي ولا يمكن استعادتها. هل تريد المتابعة؟'),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('إلغاء')),
            TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('حذف', style: TextStyle(color: Colors.red))),
          ],
        ),
      ),
    );

    if (confirmed != true) return;

    setState(() => _isDeleting = true);
    await Future.delayed(const Duration(seconds: 2)); // محاكاة طلب الحذف
    setState(() => _isDeleting = false);

    if (!mounted) return;
    // بعد الحذف يمكن التنقل أو عرض رسالة
    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تم الحذف'),
          content: const Text('تم حذف الحساب (محاكاة).'),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('حسناً')),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // نلف الواجهة بـ Directionality لضمان RTL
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
          title: const Text('الإعدادات', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
        ),
        body: SafeArea(
          child: Column(
            children: [
              // شريط تبويبات بسيط
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      _buildTab('إعدادات الحساب', active: true),
                      const SizedBox(width: 8),
                      _buildTab('الخصوصية'),
                      const SizedBox(width: 8),
                      _buildTab('الإشعارات'),
                      const SizedBox(width: 8),
                      _buildTab('كلمة المرور'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  children: [
                    const Center(
                      child: Text(
                        'إعدادات الحساب',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF0B5E4A)),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // تغيير البريد الإلكتروني
                    _sectionTitle('تغيير البريد الإلكتروني'),
                    const SizedBox(height: 8),
                    Form(
                      key: _emailFormKey,
                      child: Column(
                        children: [
                          _buildTextField(controller: _emailCtrl, hint: 'example@gmail.com', validator: _validateEmail),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _isSubmittingEmail ? null : _changeEmail,
                              style: ElevatedButton.styleFrom(
                               // primary: const Color(0xFF3CB89E),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: _isSubmittingEmail
                                  ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                  : const Text('تغيير', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),
                    const Divider(),

                    const SizedBox(height: 18),

                    // تغيير اسم المستخدم
                    _sectionTitle('تغيير اسم المستخدم'),
                    const SizedBox(height: 8),
                    Form(
                      key: _usernameFormKey,
                      child: Column(
                        children: [
                          _buildTextField(controller: _usernameCtrl, hint: 'أدخل اسم المستخدم الجديد', validator: _validateUsername),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _isSubmittingUsername ? null : _changeUsername,
                              style: ElevatedButton.styleFrom(
                               // primary: const Color(0xFF3CB89E),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: _isSubmittingUsername
                                  ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                  : const Text('تغيير', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                    const Divider(),
                    const SizedBox(height: 18),

                    // حذف الحساب
                    const Text('حذف الحساب', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black87)),
                    const SizedBox(height: 8),
                    const Text(
                      'ملاحظة: عند حذف الحساب سيتم حذف جميع البيانات بشكل نهائي ولا يمكن استعادتها',
                      style: TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _isDeleting ? null : _deleteAccount,
                        style: ElevatedButton.styleFrom(
                         // primary: Colors.redAccent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: _isDeleting
                            ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                            : const Text('حذف', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),

                    const SizedBox(height: 32),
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
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF3CB89E) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(color: active ? Colors.white : Colors.black54, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    String? hint,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF3CB89E))),
      ),
    );
  }

  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'الرجاء إدخال البريد الإلكتروني';
    final email = v.trim();
    final regex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!regex.hasMatch(email)) return 'بريد إلكتروني غير صالح';
    return null;
  }

  String? _validateUsername(String? v) {
    if (v == null || v.trim().isEmpty) return 'الرجاء إدخال اسم المستخدم';
    if (v.trim().length < 3) return 'الاسم قصير جدًا';
    return null;
  }
}

