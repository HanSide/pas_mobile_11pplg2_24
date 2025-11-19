import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/controller/list_controller.dart';

class ListBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => ListController());
  }
}