import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/api/clientnetwork.dart';
import 'package:pas_mobile_11pplg2_24/model/loginapi_model.dart';
import 'package:pas_mobile_11pplg2_24/model/registerapi_model.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customdialog.dart';
import 'package:pas_mobile_11pplg2_24/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  final usernametxtController = TextEditingController();
  final passwordtxController = TextEditingController();
  final usernametxtregis = TextEditingController();
  final passwordtxtregis = TextEditingController();
  final fullnametxtregis = TextEditingController();
  final emailtxtregis = TextEditingController();

  var isLoading = false.obs;

  var name = "User Default".obs;
  var email = "user@example.com".obs;
  var localImage = "assets/image/profile.png".obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  void register() async {
    if (usernametxtregis.text.isEmpty ||
        passwordtxtregis.text.isEmpty ||
        fullnametxtregis.text.isEmpty ||
        emailtxtregis.text.isEmpty) {
      CustomDialogs.showError(
        title: "Registration Failed",
        message: "Please fill all fields",
      );
      return;
    }

    isLoading.value = true;

    try {
      final response =
          await ClientNetwork.postRequest('latihan/register-user', {
            "username": usernametxtregis.text.trim(),
            "password": passwordtxtregis.text.trim(),
            "full_name": fullnametxtregis.text.trim(),
            "email": emailtxtregis.text.trim(),
          });

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        if (data["status"] == true) {
          final registerData = RegisterApi.fromJson(data);

          final prefs = await SharedPreferences.getInstance();
          await prefs.setString("username", usernametxtregis.text.trim());
          await prefs.setString("full_name", fullnametxtregis.text.trim());
          await prefs.setString("email", emailtxtregis.text.trim());

          CustomDialogs.showSuccess(
            title: "Success!",
            message: registerData.message,
            onConfirm: () {
              Get.offAllNamed(AppRoutes.loginPage);
            },
          );
        } else {
          CustomDialogs.showError(
            title: "Registration Failed",
            message: data["message"] ?? "Something went wrong",
          );
        }
      } else {
        CustomDialogs.showError(
          title: "Registration Failed",
          message: "Server error. Please try again later.",
        );
      }
    } catch (e) {
      CustomDialogs.showError(title: "Error", message: e.toString());
    }

    isLoading.value = false;
  }

  void login() async {
    if (usernametxtController.text.isEmpty ||
        passwordtxController.text.isEmpty) {
      CustomDialogs.showError(
        title: "Login Failed",
        message: "Please enter username and password",
      );
      return;
    }

    isLoading.value = true;

    try {
      final response = await ClientNetwork.postRequest('latihan/login', {
        'username': usernametxtController.text.trim(),
        'password': passwordtxController.text.trim(),
      });

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        if (data['status'] == true) {
          final loginData = LoginModel.fromJson(data);
          final prefs = await SharedPreferences.getInstance();

          await prefs.setString('token', loginData.token);
          await prefs.setString('username', usernametxtController.text.trim());

          name.value = usernametxtController.text.trim();
          email.value = "${usernametxtController.text.trim()}@gmail.com";

          CustomDialogs.showSuccess(
            title: "Welcome Back!",
            message: "Login successful",
            onConfirm: () {
              Get.offAllNamed(AppRoutes.mainPage);
            },
          );
        } else {
          CustomDialogs.showError(
            title: "Login Failed",
            message: data["message"] ?? "Invalid credentials",
          );
        }
      } else {
        CustomDialogs.showError(
          title: "Login Failed",
          message: "Server error. Please try again later.",
        );
      }
    } catch (e) {
      CustomDialogs.showError(title: "Error", message: e.toString());
    }

    isLoading.value = false;
  }

  void loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final savedUsername = prefs.getString("username");
    final savedEmail = prefs.getString("email");

    if (savedUsername != null) {
      name.value = savedUsername;
      email.value = savedEmail ?? "$savedUsername@gmail.com";
    }
  }

  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed(AppRoutes.loginPage);
  }

  void showLogoutDialog() {
    CustomDialogs.showWarning(
      title: "Logout",
      message: "Are you sure you want to logout?",
      onConfirm: logout,
    );
  }
}
