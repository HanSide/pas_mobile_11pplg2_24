import 'package:pas_mobile_11pplg2_24/bindings/auth_bindings.dart';
import 'package:pas_mobile_11pplg2_24/bindings/list_binding.dart';
import 'package:pas_mobile_11pplg2_24/bindings/main_bindings.dart';
import 'package:pas_mobile_11pplg2_24/bindings/splashscreen_bindings.dart';
import 'package:pas_mobile_11pplg2_24/pages/favorite_page.dart';
import 'package:pas_mobile_11pplg2_24/pages/list_page.dart';
import 'package:pas_mobile_11pplg2_24/pages/login_page.dart';
import 'package:pas_mobile_11pplg2_24/pages/main_page.dart';
import 'package:pas_mobile_11pplg2_24/pages/profile_page.dart';
import 'package:pas_mobile_11pplg2_24/pages/register_page.dart';
import 'package:pas_mobile_11pplg2_24/pages/splashscreen.dart';
import 'package:pas_mobile_11pplg2_24/routes/routes.dart';
import 'package:get/get_navigation/get_navigation.dart';

class AppPage{
  static final pages =[
    GetPage(name: AppRoutes.loginPage, page: ()=> LoginPage(), binding: AuthBindings()),
    GetPage(name: AppRoutes.registerPage, page: ()=> RegisterPage(), binding: AuthBindings()),
    GetPage(name: AppRoutes.listPage, page: ()=> ListPage(), binding: ListBinding()),
    GetPage(name: AppRoutes.favoritePage, page: ()=> FavoritePage()),
    GetPage(name: AppRoutes.splashscreenPage, page: ()=> SplashscreenPage(), binding: SplashscreenBindings()),
    GetPage(name: AppRoutes.profilePage, page: ()=> ProfilePage()),
    GetPage(name: AppRoutes.mainPage, page: ()=> MainPage(),binding: MainBindings()),
  ];
}