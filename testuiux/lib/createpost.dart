import 'package:flutter/material.dart';

typedef PublishCallback = void Function(String title, String body);

class VolunteerPostDialog extends StatefulWidget {
  final String userName;
  final String? avatarUrl; // ضع null لاستخدام صورة افتراضية
  final PublishCallback onPublish;
  final VoidCallback? onClose;

  const VolunteerPostDialog({
    Key? key,
    required this.userName,
    this.avatarUrl,
    required this.onPublish,
    this.onClose,
  }) : super(key: key);

  /// طريقة مساعدة لعرض الديالوج:
  /// await showDialog(..., builder: (_) => VolunteerPostDialog(...));
  @override
  State<VolunteerPostDialog> createState() => _VolunteerPostDialogState();
}

class _VolunteerPostDialogState extends State<VolunteerPostDialog> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _bodyCtrl = TextEditingController();
  bool _isPublishing = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bodyCtrl.dispose();
    super.dispose();
  }

  void _handlePublish() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isPublishing = true);

    // محاكاة عملية نشر (استبدل بمنطق الشبكة الفعلي)
    await Future.delayed(const Duration(seconds: 1));

    widget.onPublish(_titleCtrl.text.trim(), _bodyCtrl.text.trim());

    setState(() => _isPublishing = false);

    // اغلاق الديالوج بعد النجاح
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    // نستخدم Directionality محليًا لضمان RTL داخل المودال
    return Directionality(
      textDirection: TextDirection.rtl,
      child: GestureDetector(
        // السماح بالضغط خارج المودال لغلقه (يمكن تعطيله حسب الرغبة)
        behavior: HitTestBehavior.opaque,
        onTap: () {}, // يمنع إغلاق عند الضغط على الخلفية إن أردت
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Material(
                borderRadius: BorderRadius.circular(16),
                elevation: 6,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // المحتوى الرئيسي
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 8),
                          // صف العنوان والصورة
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // زر الإغلاق (يسار في RTL)
                              IconButton(
                                onPressed: () {
                                  widget.onClose?.call();
                                  Navigator.of(context).pop();
                                },
                                icon: const Icon(Icons.close, size: 22),
                              ),

                              const Spacer(),

                              // اسم المستخدم والبادج
                              Expanded(
                                flex: 7,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      widget.userName,
                                      style: const TextStyle(
                                          fontSize: 18, fontWeight: FontWeight.w600),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 6),
                                    // البادج الأخضر
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF39B89A),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Text(
                                        'متطوع',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Spacer(),

                              // صورة المستخدم (على اليمين)
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: Colors.grey.shade200,
                                backgroundImage: widget.avatarUrl != null
                                    ? NetworkImage(widget.avatarUrl!)
                                    : null,
                                child: widget.avatarUrl == null
                                    ? const Icon(Icons.person, color: Colors.grey)
                                    : null,
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // النموذج: عنوان + نص
                          Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                // حقل العنوان (سطر واحد)
                                TextFormField(
                                  controller: _titleCtrl,
                                  textInputAction: TextInputAction.next,
                                  decoration: InputDecoration(
                                    hintText: 'العنوان',
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 12),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Colors.grey.shade300),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Colors.grey.shade300),
                                    ),
                                  ),
                                  validator: (v) {
                                    if (v == null || v.trim().isEmpty) {
                                      return 'الرجاء إدخال عنوان';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 12),

                                // حقل النص متعدد الأسطر
                                TextFormField(
                                  controller: _bodyCtrl,
                                  keyboardType: TextInputType.multiline,
                                  minLines: 6,
                                  maxLines: 12,
                                  decoration: InputDecoration(
                                    hintText: 'اكتب بداية...',
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 12),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Colors.grey.shade300),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Colors.grey.shade300),
                                    ),
                                  ),
                                  validator: (v) {
                                    if (v == null || v.trim().isEmpty) {
                                      return 'الرجاء إدخال محتوى النشر';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          // زر النشر
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _isPublishing ? null : _handlePublish,
                              style: ElevatedButton.styleFrom(
                               // primary: Colors.grey.shade600, // اللون الرمادي كما في التصميم
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: _isPublishing
                                  ? const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      'نشر',
                                      style: TextStyle(fontSize: 16, color: Colors.white),
                                    ),
                            ),
                          ),

                          const SizedBox(height: 8),
                        ],
                      ),

                      // يمكن إضافة تأثير الظل أو أي عناصر أخرى عبر Stack
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
void _openVolunteerDialog(BuildContext context) async {
  await showDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black54, // خلفية معتمة
    builder: (context) {
      return VolunteerPostDialog(
        userName: 'سالم أحمد الحسيني',
        avatarUrl: null, // أو رابط الصورة
        onPublish: (title, body) {
          // هنا استلم البيانات ونفّذ نشرها إلى السيرفر
          print('عنوان: $title\nمحتوى: $body');
        },
        onClose: () {
          // اختياري: منطق عند الإغلاق
        },
      );
    },
  );}
