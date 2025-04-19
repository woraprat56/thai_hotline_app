import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubBHomeUI extends StatefulWidget {
  const SubBHomeUI({super.key});

  @override
  State<SubBHomeUI> createState() => _SubBHomeUIState();
}

class _SubBHomeUIState extends State<SubBHomeUI> {
  final List<Map<String, String>> hotlines = [
    {'name': 'กรมทางหลวง', 'number': '1586'},
    {'name': 'ไฟฟ้าส่วนภูมิภาค', 'number': '1129'},
    {'name': 'การประปา', 'number': '1125'},
    {'name': 'สายด่วนแรงงาน', 'number': '1506'},
  ];

  void _call(String number) async {
    final Uri launchUri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('ไม่สามารถโทรออกได้: $number')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('หน่วยงานรัฐ')),
      body: ListView.builder(
        itemCount: hotlines.length,
        itemBuilder: (context, index) {
          final hotline = hotlines[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(hotline['name']!),
              subtitle: Text('เบอร์: ${hotline['number']}'),
              trailing: IconButton(
                icon: const Icon(Icons.call, color: Colors.green),
                onPressed: () => _call(hotline['number']!),
              ),
            ),
          );
        },
      ),
    );
  }
}
