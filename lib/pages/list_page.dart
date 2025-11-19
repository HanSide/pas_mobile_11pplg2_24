import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/color/appcolors.dart';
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
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const CustomText(
                text: "Movie Shows",
                size: 20,
                weight: FontWeight.bold,
                color: AppColors.textWhite,
              ),
              centerTitle: true,
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                ),
              ),
            ),
          ),

          Obx(() {
            if (controller.isLoading.value) {
              return const SliverFillRemaining(child: CustomLoading());
            }

            if (controller.movieList.isEmpty) {
              return SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.movie_outlined,
                        size: 80,
                        color: AppColors.textLight,
                      ),
                      const SizedBox(height: 16),
                      const CustomText(
                        text: "No movies found",
                        size: 18,
                        weight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),
              );
            }

            return SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final movie = controller.movieList[index];

                  return Obx(() {
                    return CustomCard(
                      imageUrl: movie["image"]?["medium"] ?? "",
                      title: movie["name"] ?? "No Title",
                      subtitle:
                          "Language: ${movie["language"] ?? '-'} | Genres: ${movie["genres"] ?? ''}",
                      isFavorite: favController.isFavorite(movie),
                      onFavorite: () {
                        favController.toggleFavorite(movie);
                      },
                    );
                  });
                }, childCount: controller.movieList.length),
              ),
            );
          }),
        ],
      ),
    );
  }
}
