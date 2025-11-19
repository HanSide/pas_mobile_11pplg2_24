import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:get/state_manager.dart';
import 'package:pas_mobile_11pplg2_24/controller/auth_controller.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customInput.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/custombutton.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customtext.dart';
import 'package:pas_mobile_11pplg2_24/routes/routes.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final AuthController loginController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color.fromARGB(255, 238, 247, 255),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomText(
              text: "Login",
              size: 22,
              weight: FontWeight.bold,
              color: Color.fromARGB(255, 0, 132, 255),
            ),
            CustomTxtField(
              label: "username",
              controller: loginController.usernametxtController,
              icon: Icons.person,
            ),
            CustomTxtField(
              label: "password",
              controller: loginController.passwordtxController,
              icon: Icons.lock,
              isPassword: true,
            ),
            const SizedBox(height: 25),
            Obx(() {
              if (loginController.isLoading.value) {
                return const CircularProgressIndicator(
                  color: Color.fromARGB(255, 0, 132, 255),
                );
              }
              return CustomButton(
                text: "Login",
                color: const Color.fromARGB(255, 0, 132, 255),
                icon: Icons.login,
                onPressed: loginController.login,
              );
            }),
            const SizedBox(height: 15),

            CustomButton(
              text: "Register",
              color: const Color.fromARGB(255, 0, 132, 255),
              icon: Icons.app_registration_rounded,
              onPressed: () {
                Get.toNamed(AppRoutes.registerPage);
              },
            ),
          ],
        ),
      ),
    );
  }
}
