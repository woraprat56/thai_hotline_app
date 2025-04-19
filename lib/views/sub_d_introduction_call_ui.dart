import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'home_ui.dart';

class SubDIntroductionCallUI extends StatelessWidget {
  const SubDIntroductionCallUI({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "บริการรายเดือนและอินเทอร์เน็ต",
          body: "รวมเบอร์ศูนย์บริการมือถือ และอินเทอร์เน็ต",
          image: Image.asset('assets/images/telecom.png'),
        ),
      ],
      onDone:
          () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeUI()),
          ),
      showSkipButton: false,
      next: const Icon(Icons.arrow_forward),
      done: const Text(
        "เข้าสู่หน้าหลัก",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
