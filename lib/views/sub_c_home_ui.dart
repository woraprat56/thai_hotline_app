import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubCHomeUI extends StatefulWidget {
  const SubCHomeUI({super.key});

  @override
  State<SubCHomeUI> createState() => _SubCHomeUIState();
}

class _SubCHomeUIState extends State<SubCHomeUI> {
  final List<Map<String, String>> banks = [
    {'name': 'กสิกรไทย (KBank)', 'number': '028888888'},
    {'name': 'ไทยพาณิชย์ (SCB)', 'number': '027777777'},
    {'name': 'กรุงไทย (KTB)', 'number': '021111111'},
    {'name': 'กรุงเทพ (BBL)', 'number': '013331111'},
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
      appBar: AppBar(title: const Text('ธนาคาร')),
      body: ListView.builder(
        itemCount: banks.length,
        itemBuilder: (context, index) {
          final bank = banks[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(bank['name']!),
              subtitle: Text('เบอร์: ${bank['number']}'),
              trailing: IconButton(
                icon: const Icon(Icons.call, color: Colors.green),
                onPressed: () => _call(bank['number']!),
              ),
            ),
          );
        },
      ),
    );
  }
}
