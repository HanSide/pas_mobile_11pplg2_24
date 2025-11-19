import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:pas_mobile_11pplg2_24/controller/favorite_controller.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customcard.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customtext.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favController = Get.find<FavoriteController>();

    return Scaffold(
      appBar: AppBar(
        title: const CustomText(
          text: "Favorite List",
          size: 20,
          weight: FontWeight.bold,
          color: Colors.white,
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 76, 0, 255),
      ),
      backgroundColor: const Color.fromARGB(255, 240, 240, 240),
      body: Obx(() {
        if (favController.favorites.isEmpty) {
          return const Center(
            child: CustomText(
              text: "Tidak ada Favorite",
              size: 18,
              color: Color.fromARGB(221, 255, 255, 255),
              weight: FontWeight.bold,
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: favController.favorites.length,
          itemBuilder: (context, index) {
            final movie = favController.favorites[index];

            return CustomCard(
              title: movie["name"],
              subtitle:
                  "Language: ${movie["language"] ?? '-'} | Genres: ${movie["genres"] ?? ''}",
              isFavorite: true,
              onFavorite: () => favController.toggleFavorite(movie),
            );
          },
        );
      }),
    );
  }
}
