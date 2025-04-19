import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'sub_d_introduction_call_ui.dart';

class SubCIntroductionCallUI extends StatelessWidget {
  const SubCIntroductionCallUI({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "บริการธนาคาร",
          body: "เบอร์ธนาคารชั้นนำในประเทศไทย ติดต่อด่วนเมื่อมีปัญหา",
          image: Image.asset('assets/images/bank_call.png'),
        ),
      ],
      onDone:
          () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const SubDIntroductionCallUI(),
            ),
          ),
      showSkipButton: false,
      next: const Icon(Icons.arrow_forward),
      done: const Text("ถัดไป", style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
