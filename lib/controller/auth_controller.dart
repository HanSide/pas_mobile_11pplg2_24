import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/api/clientnetwork.dart';
import 'package:pas_mobile_11pplg2_24/model/loginapi_model.dart';
import 'package:pas_mobile_11pplg2_24/model/registerapi_model.dart';
import 'package:pas_mobile_11pplg2_24/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  TextEditingController usernametxtController = TextEditingController();
  TextEditingController passwordtxController = TextEditingController();
  TextEditingController usernametxtregis = TextEditingController();
  TextEditingController passwordtxtregis = TextEditingController();
  TextEditingController emailtxtregis = TextEditingController();
  TextEditingController fullnametxtregis = TextEditingController();

  var isLoading = false.obs;
  var name = 'guest'.obs;
  var email = 'guest@gmail.com'.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    loadProfile();
  }

  void register() async {
    isLoading.value = true;
    try {
      final response =
          await ClientNetwork.postRequest('latihan/register-user', {
            'username': usernametxtregis.text.trim(),
            'password': passwordtxtregis.text.trim(),
            'email': emailtxtregis.text.trim(),
            'full_name': fullnametxtregis.text.trim(),
          });

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        if (data["status"] == true) {
          final registerData = RegisterApi.fromJson(data);

          final prefs = await SharedPreferences.getInstance();
          await prefs.setString("username", usernametxtregis.text.trim());
          await prefs.setString("full_name", fullnametxtregis.text.trim());
          await prefs.setString("email", emailtxtregis.text.trim());

          Get.offAllNamed(AppRoutes.loginPage);

          Get.snackbar(
            "Register Berhasil!",
            registerData.message,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } else {
          Get.snackbar(
            "Register Gagal",
            data["message"],
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }
    } finally {
      isLoading.value = false;
    }
  }

  void login() async {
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

          Get.offAllNamed(AppRoutes.mainPage);
        } else {
          Get.snackbar(
            "Login Gagal",
            data["message"],
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final savedUsername = prefs.getString("username");

    if (savedUsername != null) {
      name.value = savedUsername;
      email.value = "$savedUsername@gmail.com";
    }
  }
  
  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed(AppRoutes.loginPage);
  }
}
