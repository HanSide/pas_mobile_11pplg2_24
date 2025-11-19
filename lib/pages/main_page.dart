import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/controller/main_controller.dart';

class MainPage extends StatelessWidget {
  MainPage({super.key});

  final MainController drawerNavController = Get.put(MainController());
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: AppBar(backgroundColor: Colors.blueAccent),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              ...drawerNavController.menuItems.asMap().entries.map((idx) {
                return ListTile(
                  leading: Icon(idx.value["icon"]),
                  title: Text(idx.value["title"]),
                  onTap: () {
                    drawerNavController.changeIndex(idx.key);
                    Get.back();
                  },
                );
              }),
            ],
          ),
        ),
        body:
            drawerNavController.pages[drawerNavController.selectedIndex.value],
      );
    });
  }
}
