import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubAHomeUI extends StatefulWidget {
  const SubAHomeUI({super.key});

  @override
  State<SubAHomeUI> createState() => _SubAHomeUIState();
}

class _SubAHomeUIState extends State<SubAHomeUI> {
  final List<Map<String, String>> hotlines = [
    {'name': 'แจ้งเหตุด่วนเหตุร้าย', 'number': '191'},
    {'name': 'กู้ชีพกู้ภัย', 'number': '1669'},
    {'name': 'สายด่วนสุขภาพจิต', 'number': '1323'},
    {'name': 'แจ้งรถหาย', 'number': '1192'},
    {'name': 'ศูนย์ดำรงธรรม', 'number': '1567'},
  ];

  void _callNumber(String number) async {
    final Uri uri = Uri.parse('tel:$number');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('ไม่สามารถโทรออกได้: $number')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เบอร์ฉุกเฉิน"),
        backgroundColor: Colors.redAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: hotlines.length,
          itemBuilder: (context, index) {
            final hotline = hotlines[index];
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                title: Text(
                  hotline['name']!,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text('เบอร์: ${hotline['number']}'),
                trailing: IconButton(
                  icon: const Icon(Icons.call, color: Colors.green),
                  onPressed: () => _callNumber(hotline['number']!),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
