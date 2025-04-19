import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'sub_b_introduction_call_ui.dart';

class SubAIntroductionCallUI extends StatelessWidget {
  const SubAIntroductionCallUI({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "ช่วยเหลือเหตุฉุกเฉิน",
          body: "โทรหาหน่วยงานรัฐ เมื่อคุณต้องการความช่วยเหลือด่วน",
          image: Image.asset('assets/images/emergency.png'),
        ),
        PageViewModel(
          title: "แจ้งเหตุตำรวจ / กู้ภัย",
          body: "เบอร์สายตรงเพื่อรับมือเหตุการณ์ฉุกเฉิน",
          image: Image.asset('assets/images/police_call.png'),
        ),
      ],
      onDone:
          () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const SubBIntroductionCallUI(),
            ),
          ),
      onSkip:
          () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const SubBIntroductionCallUI(),
            ),
          ),
      showSkipButton: true,
      skip: const Text("ข้าม"),
      next: const Icon(Icons.arrow_forward),
      done: const Text("ถัดไป", style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
