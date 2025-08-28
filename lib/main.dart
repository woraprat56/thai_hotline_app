import 'package:flutter/material.dart';
import 'package:thai_hotline_app/views/about_ui.dart';
import 'package:thai_hotline_app/views/home_ui.dart';
import 'package:thai_hotline_app/views/introduction_call_ui.dart';
import 'package:thai_hotline_app/views/sub_a_introduction_call_ui.dart';
import 'package:thai_hotline_app/views/sub_b_home_ui.dart';

void main() {
  runApp(const ThaiHotlineApp());
}

class ThaiHotlineApp extends StatelessWidget {
  const ThaiHotlineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thai Hotline App',
      theme: ThemeData(primarySwatch: Colors.teal, fontFamily: 'Kanit'),
      home: const SubBHomeUI(),
      debugShowCheckedModeBanner: false,
    );
  } //loho
}
