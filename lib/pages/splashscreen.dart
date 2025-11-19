import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/controller/splashscreen_controller.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customtext.dart';

class SplashscreenPage extends StatelessWidget {
  SplashscreenPage({super.key});

  final SplashscreenController splashcontroller =
      Get.find<SplashscreenController>();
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
