import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/controller/auth_controller.dart';
import 'package:pas_mobile_11pplg2_24/controller/splashscreen_controller.dart';

class SplashscreenBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashscreenController>(() => SplashscreenController());
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
