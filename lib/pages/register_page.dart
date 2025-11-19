import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/color/appcolors.dart';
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
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.secondary, AppColors.secondaryDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppColors.textWhite,
                        size: 28,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  

                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surface,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.person_add_rounded,
                      size: 50,
                      color: AppColors.secondary,
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  const CustomText(
                    text: "Create Account",
                    size: 32,
                    weight: FontWeight.bold,
                    color: AppColors.textWhite,
                  ),
                  
                  const SizedBox(height: 8),
                  
                  const CustomText(
                    text: "Sign up to get started",
                    size: 16,
                    color: AppColors.textWhite,
                  ),
                  
                  const SizedBox(height: 32),
                  
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        CustomTxtField(
                          label: "Username",
                          controller: loginController.usernametxtregis,
                          icon: Icons.person_rounded,
                        ),
                        
                        CustomTxtField(
                          label: "Full Name",
                          controller: loginController.fullnametxtregis,
                          icon: Icons.badge_rounded,
                        ),
                        
                        CustomTxtField(
                          label: "Email",
                          controller: loginController.emailtxtregis,
                          icon: Icons.email_rounded,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        
                        CustomTxtField(
                          label: "Password",
                          controller: loginController.passwordtxtregis,
                          isPassword: true,
                          icon: Icons.lock_rounded,
                        ),
                        
                        const SizedBox(height: 24),
                        
                        Obx(() {
                          return CustomButton(
                            text: "Register",
                            icon: Icons.how_to_reg_rounded,
                            onPressed: loginController.register,
                            isLoading: loginController.isLoading.value,
                            hasGradient: true,
                            widthFactor: 1,
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}