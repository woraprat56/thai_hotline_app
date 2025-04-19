import 'package:flutter/material.dart';
import 'sub_a_home_ui.dart';
import 'sub_b_home_ui.dart';
import 'sub_c_home_ui.dart';
import 'sub_d_home_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  final List<Map<String, dynamic>> menu = [
    {
      'title': 'เบอร์ฉุกเฉิน',
      'widget': const SubAHomeUI(),
      'icon': Icons.warning_amber_rounded,
      'color': Colors.redAccent,
    },
    {
      'title': 'หน่วยงานรัฐ',
      'widget': const SubBHomeUI(),
      'icon': Icons.account_balance,
      'color': Colors.blueAccent,
    },
    {
      'title': 'ธนาคาร',
      'widget': const SubCHomeUI(),
      'icon': Icons.account_balance_wallet,
      'color': Colors.green,
    },
    {
      'title': 'ผู้ให้บริการมือถือ',
      'widget': const SubDHomeUI(),
      'icon': Icons.phone_android,
      'color': Colors.deepPurple,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('สายด่วนประเทศไทย'),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: menu.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final item = menu[index];
          return Card(
            color: item['color'].withOpacity(0.1),
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: Icon(item['icon'], size: 36, color: item['color']),
              title: Text(
                item['title'],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => item['widget']),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
