import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:pas_mobile_11pplg2_24/controller/favorite_controller.dart';
import 'package:pas_mobile_11pplg2_24/controller/list_controller.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customcard.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customtext.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customloading.dart';

class ListPage extends StatelessWidget {
  ListPage({super.key});

  final controller = Get.find<ListController>();
  final favController = Get.find<FavoriteController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: "Movie Show List",
          size: 20,
          weight: FontWeight.bold,
          color: Colors.white,
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 76, 0, 255),
      ),
      backgroundColor: const Color.fromARGB(255, 76, 0, 255),
      body: Obx(() {
        if (controller.isLoading.value) return const CustomLoading();

        if (controller.movieList.isEmpty) {
          return const Center(
            child: CustomText(
              text: "Tidak ada data ditemukan.",
              size: 16,
              color: Colors.black54,
            ),
          );
        }

        return RefreshIndicator(
          color: const Color.fromARGB(255, 76, 0, 255),
          onRefresh: () async => controller.fetchMovieList(),
          child: ListView.builder(
            itemCount: controller.movieList.length,
            padding: const EdgeInsets.all(10),
            itemBuilder: (context, index) {
              final movie = controller.movieList[index];

              return Obx(() {
                return CustomCard(
                  title: movie["name"] ?? "No Title",
                  subtitle:
                      "Language: ${movie["language"] ?? '-'} | Genres: ${movie["genres"] ?? ''}",
                  isFavorite: favController.isFavorite(movie),
                  onFavorite: () {
                    favController.toggleFavorite(movie);
                  },
                );
              });
            },
          ),
        );
      }),
    );
  }
}
