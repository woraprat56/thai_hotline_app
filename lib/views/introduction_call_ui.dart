import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'sub_a_introduction_call_ui.dart';

class IntroductionCallUI extends StatelessWidget {
  const IntroductionCallUI({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "สายด่วนช่วยเหลือคุณ",
          body: "แอปพลิเคชันรวมสายด่วนที่จำเป็นสำหรับทุกสถานการณ์",
          image: Image.asset('assets/images/intro_main.png'),
        ),
        PageViewModel(
          title: "เริ่มใช้งานเลย",
          body: "กดปุ่มถัดไปเพื่อดูสายด่วนต่าง ๆ",
          image: Image.asset('assets/images/intro_ready.png'),
        ),
      ],
      onDone:
          () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const SubAIntroductionCallUI(),
            ),
          ),
      onSkip:
          () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const SubAIntroductionCallUI(),
            ),
          ),
      showSkipButton: true,
      skip: const Text("ข้าม"),
      next: const Icon(Icons.arrow_forward),
      done: const Text("เริ่ม", style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
