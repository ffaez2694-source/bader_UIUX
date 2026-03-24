import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:testuiux/givepoint.dart';

class InviteMemberScreen extends StatefulWidget {
  const InviteMemberScreen({Key? key}) : super(key: key);
  @override
  _InviteMemberScreenState createState() => _InviteMemberScreenState();
}

class _InviteMemberScreenState extends State {
  final TextEditingController _emailController = TextEditingController();
  final String inviteLink = 'https://bevol.org/invite/members/join';
  void _copyInviteLink() {
    Clipboard.setData(ClipboardData(text: inviteLink));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نسخ رابط الدعوة')),
    );
  }

  void _sendInvitation() {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى إدخال البريد الإلكتروني')),
      );
      return;
    }
// ابدأ هنا عملية إرسال الدعوة لبريد المستخدم
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم إرسال الدعوة إلى $email')),
    );
    _emailController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('دعوة للعضوية'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: BackButton(onPressed: () => Navigator.pop(context)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => TeamProfileWithPointsGrant()));
                },
                child: Text("data")),
            const Text(
              'قم بدعوة أشخاص ليكونوا أعضاء في تطبيق بادر',
              style: TextStyle(
                fontSize: 16,
                color: Colors.green,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'ادخل البريد الإلكتروني',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _sendInvitation,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('أرسل', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 20),
            const Text('أو قم بنسخ الرابط مباشرة'),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _copyInviteLink,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        inviteLink,
                        style: const TextStyle(color: Colors.black87),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(Icons.copy, color: Colors.grey),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('أو', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
// أزرار المشاركة الاجتماعية
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
// شارك على فيسبوك من هنا
                  },
                  icon: const Icon(Icons.facebook, color: Colors.blue),
                  label: const Text('شارك على فيسبوك',
                      style: TextStyle(color: Colors.blue)),
                ),
                OutlinedButton.icon(
                  onPressed: () {
// شارك على تويتر من هنا
                  },
                  icon: const Icon(Icons.alternate_email,
                      color: Colors.lightBlue),
                  label: const Text('شارك على تويتر',
                      style: TextStyle(color: Colors.lightBlue)),
                ),
                OutlinedButton.icon(
                  onPressed: () {
// شارك على واتساب من هنا
                  },
                  icon: const Icon(Icons.app_blocking, color: Colors.green),
                  label: const Text('شارك على واتساب',
                      style: TextStyle(color: Colors.green)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
