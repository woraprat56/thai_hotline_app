import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'sub_c_introduction_call_ui.dart';

class SubBIntroductionCallUI extends StatelessWidget {
  const SubBIntroductionCallUI({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "เบอร์หน่วยงานรัฐ",
          body: "ติดต่อราชการ, ร้องเรียน, ขอความช่วยเหลือ",
          image: Image.asset('assets/images/government.png'),
        ),
      ],
      onDone:
          () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const SubCIntroductionCallUI(),
            ),
          ),
      showSkipButton: false,
      next: const Icon(Icons.arrow_forward),
      done: const Text("ถัดไป", style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
