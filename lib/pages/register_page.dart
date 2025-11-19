import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/controller/auth_controller.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customInput.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/custombutton.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customtext.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

final loginController = Get.find<AuthController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: Container(
        color: const Color.fromARGB(255, 0, 132, 255),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(20),
              width: 380,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromARGB(255, 75, 75, 75),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  const CircleAvatar(
                    radius: 45,
                    backgroundColor: Color.fromARGB(255, 0, 132, 255),
                    child: Icon(Icons.person, size: 60, color: Colors.white),
                  ),
                  const SizedBox(height: 18),
                  const CustomText(
                    text: "Register",
                    size: 22,
                    weight: FontWeight.bold,
                    color: Color.fromARGB(255, 0, 132, 255),
                  ),
                  const SizedBox(height: 25),
                  CustomTxtField(
                    label: "Username",
                    controller: loginController.usernametxtregis,
                    icon: Icons.person,
                  ),
                  CustomTxtField(
                    label: "Password",
                    controller: loginController.passwordtxtregis,
                    isPassword: true,
                    icon: Icons.lock,
                  ),
                  CustomTxtField(
                    label: "Full Name",
                    controller: loginController.fullnametxtregis,
                    icon: Icons.person,
                  ),
                  CustomTxtField(
                    label: "Email",
                    controller: loginController.emailtxtregis,
                    icon: Icons.email,
                  ),
                  const SizedBox(height: 25),
                  Obx(() {
                    if (loginController.isLoading.value) {
                      return const CircularProgressIndicator(
                        color: Color.fromARGB(255, 0, 132, 255),
                      );
                    }
                    return CustomButton(
                      text: "Register",
                      color: const Color.fromARGB(255, 0, 132, 255),
                      icon: Icons.login,
                      onPressed: loginController.register,
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}