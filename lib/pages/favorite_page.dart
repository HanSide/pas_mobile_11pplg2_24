import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_24/color/appcolors.dart';
import 'package:pas_mobile_11pplg2_24/controller/favorite_controller.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customcard.dart';
import 'package:pas_mobile_11pplg2_24/reuseablewidgets/customtext.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favController = Get.find<FavoriteController>();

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
                text: "My Favorites",
                size: 20,
                weight: FontWeight.bold,
                color: AppColors.textWhite,
              ),
              centerTitle: true,
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.secondary, AppColors.secondaryDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),

          Obx(() {
            if (favController.favorites.isEmpty) {
              return SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.favorite_border_rounded,
                        size: 100,
                        color: AppColors.textLight,
                      ),
                      const SizedBox(height: 20),
                      const CustomText(
                        text: "No favorites yet",
                        size: 20,
                        weight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                      const SizedBox(height: 8),
                      const CustomText(
                        text: "Start adding movies to your favorites!",
                        size: 14,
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
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final movie = favController.favorites[index];

                    return CustomCard(
                      imageUrl: movie["image"] ?? "",
                      title: movie["name"] ?? "No Title",
                      subtitle:
                          "Language: ${movie["language"] ?? '-'} | Genres: ${movie["genres"] ?? '-'}",
                      isFavorite: true,
                      onFavorite: () => favController.toggleFavorite(movie),
                    );
                  },
                  childCount: favController.favorites.length,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}