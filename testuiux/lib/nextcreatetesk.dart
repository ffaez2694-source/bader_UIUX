import 'package:flutter/material.dart';
import 'package:testuiux/login.dart';

class AddTaskAdvancedScreen extends StatefulWidget {
  const AddTaskAdvancedScreen({Key? key}) : super(key: key);

  @override
  State<AddTaskAdvancedScreen> createState() => _AddTaskAdvancedScreenState();
}

class _AddTaskAdvancedScreenState extends State<AddTaskAdvancedScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? selectedGender = 'غير محدد';
  bool isAgeEnabled = true;

  final TextEditingController ageFromController = TextEditingController();
  final TextEditingController ageToController = TextEditingController();

  String? selectedDifficulty;

  final TextEditingController contactController = TextEditingController();
  final TextEditingController termsController = TextEditingController();

  String? selectedExecutionMethod;
  String? selectedCommitment;

  TimeOfDay? startTime;
  TimeOfDay? endTime;

  DateTime? applicationDeadline;

  final genders = ['غير محدد', 'ذكر', 'أنثى'];
  final difficulties = ['سهلة', 'متوسطة', 'صعبة'];
  final executionMethods = ['حضوري', 'عن بعد'];
  final commitments = [
    'تتطلب التزام بدوام محدد في أيام معينة',
    'مرنة بدون دوام محدد',
  ];

  final workDays = [
    'الأحد',
    'الاثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت'
  ];

  Set<String> selectedWorkDays = {};

  Future<void> pickTime(BuildContext context, bool isStart) async {
    final TimeOfDay initialTime = TimeOfDay.now();

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime:
          isStart ? (startTime ?? initialTime) : (endTime ?? initialTime),
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          startTime = picked;
        } else {
          endTime = picked;
        }
      });
    }
  }

  Future<void> pickDate(BuildContext context) async {
    final DateTime initialDate = DateTime.now();

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: applicationDeadline ?? initialDate,
      firstDate: DateTime(DateTime.now().year),
      lastDate: DateTime(DateTime.now().year + 5),
      locale: const Locale('ar'),
    );

    if (picked != null) {
      setState(() {
        applicationDeadline = picked;
      });
    }
  }

  @override
  void dispose() {
    ageFromController.dispose();
    ageToController.dispose();
    contactController.dispose();
    termsController.dispose();
    super.dispose();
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
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// الجنس
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'جنس المشارك'),
                items: genders
                    .map(
                      (gender) => DropdownMenuItem<String>(
                        value: gender,
                        child: Text(gender),
                      ),
                    )
                    .toList(),
                value: selectedGender,
                onChanged: (val) {
                  setState(() {
                    selectedGender = val;
                  });
                },
              ),

              const SizedBox(height: 16),

              /// العمر
              Row(
                children: [
                  Checkbox(
                    value: isAgeEnabled,
                    onChanged: (val) {
                      setState(() {
                        isAgeEnabled = val ?? true;
                        if (!isAgeEnabled) {
                          ageFromController.clear();
                          ageToController.clear();
                        }
                      });
                    },
                  ),
                  const Text('تحديد العمر'),
                ],
              ),

              if (isAgeEnabled)
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: ageFromController,
                        keyboardType: TextInputType.number,
                        decoration:
                            const InputDecoration(labelText: 'العمر من'),
                        validator: (val) {
                          if (isAgeEnabled &&
                              (val == null ||
                                  val.isEmpty ||
                                  int.tryParse(val) == null)) {
                            return 'يرجى إدخال عمر صحيح';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: ageToController,
                        keyboardType: TextInputType.number,
                        decoration:
                            const InputDecoration(labelText: 'العمر إلى'),
                        validator: (val) {
                          if (isAgeEnabled &&
                              (val == null ||
                                  val.isEmpty ||
                                  int.tryParse(val) == null)) {
                            return 'يرجى إدخال عمر صحيح';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),

              const SizedBox(height: 16),

              /// الصعوبة
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'مستوى الصعوبة'),
                items: difficulties
                    .map(
                      (diff) => DropdownMenuItem<String>(
                        value: diff,
                        child: Text(diff),
                      ),
                    )
                    .toList(),
                value: selectedDifficulty,
                onChanged: (val) {
                  setState(() {
                    selectedDifficulty = val;
                  });
                },
              ),

              const SizedBox(height: 16),

              /// حفظ
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    debugPrint('تم التحقق بنجاح ✅');
                  }
                },
                child: const Text('نشر المهمة'),
              ),
              ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => LoginScreen()));
                  },
                  child: Text("data")),
            ],
          ),
        ),
      ),
    );
  }
}
