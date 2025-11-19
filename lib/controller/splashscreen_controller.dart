import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashscreenController extends GetxController{
  @override
void onInit() {
  super.onInit();
  Future.delayed(const Duration(seconds: 2), () {
    checkLoginStatus();
  });
}
void checkLoginStatus() async {
  await Future.delayed(const Duration(milliseconds: 800));
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token'); 

  if (token != null && token.isNotEmpty) {
    Get.offAllNamed(AppRoutes.mainPage);
    return;
  }

  Get.offAllNamed(AppRoutes.loginPage);
}
}