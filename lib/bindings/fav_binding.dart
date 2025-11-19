import 'package:get/get.dart';

import 'package:pas_mobile_11pplg2_24/controller/favorite_controller.dart';

class FavBinding extends Bindings{
  @override
  void dependencies() {
  
    Get.lazyPut<FavoriteController>(() => FavoriteController());
  }
}