import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ListController extends GetxController {
  var isLoading = false.obs;
  var movieList = [].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchMovieList();
  }

  Future<void> fetchMovieList() async {
    try {
      isLoading.value = true;
      final response = await 
        http.get(Uri.parse("https://api.tvmaze.com/shows"));
        
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body) as List<dynamic>;
        movieList.value = jsonData.cast<Map<String , dynamic>>();
      }
    } finally {
      isLoading.value = false;
    }
  }
}
