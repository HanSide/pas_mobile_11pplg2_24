import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/dbhelper/dbhelper.dart';

class FavoriteController extends GetxController {
  var favorites = <Map<String, dynamic>>[].obs;
  final _db = FavoriteDB();

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    try {
      final data = await _db.getFavorites();
      favorites.value = List<Map<String, dynamic>>.from(data);
    } catch (e) {
      Get.snackbar("Error", "Failed to load favorites: $e");
    }
  }

  bool isFavorite(Map<String, dynamic> item) {
    return favorites.any((fav) => fav["id"] == item["id"]);
  }

  Future<void> toggleFavorite(Map<String, dynamic> item) async {
    final id = item["id"];

    if (isFavorite(item)) {
      await _db.deleteFavorite(id);
      favorites.removeWhere((fav) => fav["id"] == id);
      Get.snackbar("Removed", "${item["name"]} removed from favorites");
    } else {
      String genresString = "";
      if (item["genres"] is List) {
        genresString = (item["genres"] as List).join(", ");
      } else {
        genresString = item["genres"]?.toString() ?? "";
      }

      final newItem = {
        "id": id,
        "name": item["name"] ?? "Unknown",
        "language": item["language"] ?? "",
        "genres": genresString,
        "image": item["image"]?["medium"] ?? "",
      };

      await _db.addFavorite(newItem);
      favorites.add(newItem);
      Get.snackbar("Added", "${item["name"]} added to favorites");
    }
  }
}
