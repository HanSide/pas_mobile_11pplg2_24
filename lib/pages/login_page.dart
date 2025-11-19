import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/color/appcolors.dart';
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
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.primaryDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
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
                      Icons.movie_filter_rounded,
                      size: 60,
                      color: AppColors.primary,
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  const CustomText(
                    text: "Welcome Back!",
                    size: 32,
                    weight: FontWeight.bold,
                    color: AppColors.textWhite,
                  ),
                  
                  const SizedBox(height: 8),
                  
                  const CustomText(
                    text: "Login to continue",
                    size: 16,
                    color: AppColors.textWhite,
                  ),
                  
                  const SizedBox(height: 40),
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
                          controller: loginController.usernametxtController,
                          icon: Icons.person_rounded,
                        ),
                        
                        CustomTxtField(
                          label: "Password",
                          controller: loginController.passwordtxController,
                          icon: Icons.lock_rounded,
                          isPassword: true,
                        ),
                        
                        const SizedBox(height: 24),
                        
                        Obx(() {
                          return CustomButton(
                            text: "Login",
                            icon: Icons.login_rounded,
                            onPressed: loginController.login,
                            isLoading: loginController.isLoading.value,
                            hasGradient: true,
                            widthFactor: 1,
                          );
                        }),
                        
                        const SizedBox(height: 16),
                        
                        CustomButton(
                          text: "Create Account",
                          icon: Icons.person_add_rounded,
                          onPressed: () {
                            Get.toNamed(AppRoutes.registerPage);
                          },
                          isOutlined: true,
                          color: AppColors.primary,
                          widthFactor: 1,
                        ),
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