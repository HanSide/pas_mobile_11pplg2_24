import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customtext.dart';

class SplashscreenPage extends StatelessWidget {
  const SplashscreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 132, 255),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            const CustomText(
              text: "Loading...",
              weight: FontWeight.bold,
              size: 24,
              color: Colors.white,
            ),
            const SizedBox(height: 25),
            const CircularProgressIndicator(
              strokeWidth: 3,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
