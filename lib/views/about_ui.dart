import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutUI extends StatefulWidget {
  const AboutUI({super.key});

  @override
  State<AboutUI> createState() => _AboutUIState();
}

class _AboutUIState extends State<AboutUI> {
  final String phoneNumber = '1669'; // ตัวอย่างเบอร์ฉุกเฉิน

  void _makePhoneCall(String number) async {
    final Uri phoneUri = Uri.parse('tel:$number');
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('ไม่สามารถโทรออกได้')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เกี่ยวกับแอปพลิเคชัน'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Thai Hotline App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'แอปนี้พัฒนาเพื่อรวบรวมเบอร์สายด่วนฉุกเฉิน '
              'เช่น เหตุด่วน เหตุร้าย หน่วยงานรัฐ ธนาคาร และอื่นๆ '
              'เพื่อความสะดวกในการติดต่อในสถานการณ์ฉุกเฉิน',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            const Text(
              'ผู้พัฒนา:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text('Chanintorn Chalermsuk'),
            const SizedBox(height: 24),
            const Text(
              'ต้องการความช่วยเหลือด่วน? กดปุ่มด้านล่างเพื่อโทรสายด่วน:',
            ),
            const SizedBox(height: 16),
            Center(
              child: ElevatedButton.icon(
                onPressed: () => _makePhoneCall(phoneNumber),
                icon: const Icon(Icons.phone),
                label: const Text('โทร 1669 (กู้ชีพฉุกเฉิน)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
