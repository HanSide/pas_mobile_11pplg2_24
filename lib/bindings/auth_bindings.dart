import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/controller/auth_controller.dart';

class AuthBindings extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut <AuthController>(() => AuthController());
  }
}