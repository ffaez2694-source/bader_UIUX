import 'package:flutter/material.dart';
import 'package:testuiux/createaccountforvol.dart';

class CreateSurveyPage extends StatefulWidget {
  const CreateSurveyPage({Key? key}) : super(key: key);

  @override
  State<CreateSurveyPage> createState() => _CreateSurveyPageState();
}

class _CreateSurveyPageState extends State<CreateSurveyPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _linkController = TextEditingController();

  void _publishSurvey() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم نشر الاستبيان')),
      );

      // تفريغ الحقول بعد النشر (اختياري)
      _titleController.clear();
      _descriptionController.clear();
      _linkController.clear();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _linkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إنشاء استبيان'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              /// عنوان الاستبيان
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'عنوان الاستبيان',
                  hintText: 'مثال: استبيان احتياجات المجتمع المحلي',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'يرجى إدخال عنوان الاستبيان';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// وصف الاستبيان
              TextFormField(
                controller: _descriptionController,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'وصف الاستبيان',
                  hintText:
                      'يُقيم احتياجات المجتمع في مناطقك - الغذاء، الصحة، التعليم...',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              /// رابط الاستبيان
              TextFormField(
                controller: _linkController,
                decoration: const InputDecoration(
                  labelText: 'رابط الاستبيان',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'يرجى إدخال رابط الاستبيان';
                  }

                  if (!Uri.tryParse(value)!.isAbsolute) {
                    return 'يرجى إدخال رابط صحيح';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              /// زر النشر
              ElevatedButton(
                onPressed: _publishSurvey,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('نشر الاستبيان'),
              ),

              const SizedBox(height: 12),

              /// زر الإلغاء
              OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('إلغاء'),
              ),
              ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => RegisterScreen()));
                  },
                  child: Text("data")),
            ],
          ),
        ),
      ),
    );
  }
}
