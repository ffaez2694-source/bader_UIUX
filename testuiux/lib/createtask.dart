import 'package:flutter/material.dart';
import 'package:testuiux/showtask.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({Key? key}) : super(key: key);
  @override
  State createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State {
  List images = [];
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String? selectedCategory;
  String? selectedSupervisor;
  String? selectedPrivacy;
  DateTime? startDate;
  DateTime? endDate;
  final categories = ['الصحة', 'التعليم', 'الدعم النفسي'];
  final supervisors = ['مشرف 1', 'مشرف 2', 'مشرف 3'];
  final privacyOptions = ['عامة', 'خاصة'];
  Future _selectDate(BuildContext context, bool isStart) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate:
          isStart ? (startDate ?? DateTime.now()) : (endDate ?? DateTime.now()),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      locale: const Locale('ar', ''),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
          if (endDate != null && endDate!.isBefore(startDate!)) {
            endDate = startDate;
          }
        } else {
          endDate = picked;
        }
      });
    }
  }

  void _addImage() {
// فتح معرض الصور أو الكاميرا لإضافة الصورة (مؤقتاً نستخدم صورة ثابتة)
    setState(() {
      images.add(Image.network(
          'https://img.icons8.com/ios/50/000000/shield.png')); // استبدلها بطريقة إضافة صور حقيقية
    });
  }

  void _removeImage(int index) {
    setState(() {
      images.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة مهمة جديدة'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: BackButton(
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
// إضافة صورة مهمة
            Text('صور المهمة', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Container(
              height: 90,
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8)),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: _addImage,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey.shade200),
                      child: const Center(
                          child: Icon(Icons.add, size: 36, color: Colors.grey)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: images.length,
                      itemBuilder: (context, index) {
                        return Stack(
                          alignment: Alignment.topRight,
                          children: [
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: 80,
                              height: 80,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: images[index],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _removeImage(index),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            )
                          ],
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 16),
// عنوان المهمة
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'عنوان المهمة',
                hintText: 'مثال: حملة تنظيف الحي',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
// وصف المهمة
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'وصف المهمة',
                hintText: 'قدم تفاصيل شاملة عن المهمة والهدف منها',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 16),
// الفئة Dropdown
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: 'الفئة',
                border: OutlineInputBorder(),
              ),
              items: categories
                  .map((cat) => DropdownMenuItem(
                        value: cat,
                        child: Text(cat),
                      ))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  selectedCategory = val;
                });
              },
              value: selectedCategory,
            ),
            const SizedBox(height: 16),
// مشرف المهمة Dropdown
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: 'مشرف المهمة',
                border: OutlineInputBorder(),
              ),
              items: supervisors
                  .map((sup) => DropdownMenuItem(
                        value: sup,
                        child: Text(sup),
                      ))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  selectedSupervisor = val;
                });
              },
              value: selectedSupervisor,
            ),
            const SizedBox(height: 16),
// خصوصية المهمة Dropdown
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: 'خصوصية المهمة',
                border: OutlineInputBorder(),
              ),
              items: privacyOptions
                  .map((pri) => DropdownMenuItem(
                        value: pri,
                        child: Text(pri),
                      ))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  selectedPrivacy = val;
                });
              },
              value: selectedPrivacy,
            ),
            const SizedBox(height: 16),
// تاريخ البدء
            TextFormField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'تاريخ البدء',
                hintText: startDate != null
                    ? startDate!.toLocal().toString().split(' ')[0]
                    : '',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () {
                    _selectDate(context, true);
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
// تاريخ الانتهاء
            TextFormField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'تاريخ الانتهاء',
                hintText: endDate != null
                    ? endDate!.toLocal().toString().split(' ')[0]
                    : '',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () {
                    _selectDate(context, false);
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
// أزرار التالي والغاء
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TasksByCategoryScreen(),
                        ),
                      );
                    },
                    child: const Text('التالي'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('إلغاء'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
