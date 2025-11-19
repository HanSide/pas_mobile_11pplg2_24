import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/pages/favorite_page.dart';
import 'package:pas_mobile_11pplg2_24/pages/list_page.dart';
import 'package:pas_mobile_11pplg2_24/pages/profile_page.dart';

class MainController extends GetxController{
    var selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  final List<Widget> pages = [
    ListPage(),
    ProfilePage(),
    FavoritePage(),
  ];

  final List<Map<String, dynamic>> menuItems = const [
    {"title": "Movie Show", "icon": Icons.movie},
    {"title": "Profile", "icon": Icons.person},
    {"title": "Favorite", "icon": Icons.favorite},
  ];
}