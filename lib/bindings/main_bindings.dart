import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/controller/auth_controller.dart';
import 'package:pas_mobile_11pplg2_24/controller/favorite_controller.dart';
import 'package:pas_mobile_11pplg2_24/controller/list_controller.dart';
import 'package:pas_mobile_11pplg2_24/controller/main_controller.dart';
import 'package:pas_mobile_11pplg2_24/pages/profile_page.dart';

class MainBindings extends Bindings{
  @override
  void dependencies() {
     Get.lazyPut <MainController>(() => MainController());
     Get.lazyPut <AuthController>(() => AuthController());
     Get.lazyPut <ListController>(() => ListController());
     Get.lazyPut <FavoriteController>(() => FavoriteController());
     Get.lazyPut <ProfilePage>(() => ProfilePage());
  }
}