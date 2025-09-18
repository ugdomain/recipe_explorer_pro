import 'dart:developer';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_explorer_pro_app/app/data/db/db_repo.dart';
import 'package:recipe_explorer_pro_app/app/data/db/db_repo_impl.dart';
import 'package:recipe_explorer_pro_app/app/data/models/recipe_model.dart';
import 'package:recipe_explorer_pro_app/app/modules/home/controllers/home_controller.dart';
import 'package:recipe_explorer_pro_app/app/routes/app_pages.dart';
import 'package:recipe_explorer_pro_app/app/theme/app_colors.dart';
import 'package:recipe_explorer_pro_app/app/utils/app_sizes.dart';
import 'package:recipe_explorer_pro_app/app/utils/constants.dart';
part 'package:recipe_explorer_pro_app/app/modules/home/widgets/items_list_widget.dart';
part 'package:recipe_explorer_pro_app/app/modules/home/widgets/recipe_item_widget.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.home),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => controller.changeTheme(),
            icon: Obx(
              () => controller.isLightTheme.value
                  ? Icon(Icons.nightlight)
                  : Icon(
                      Icons.wb_sunny,
                      color: AppColors.accentColor,
                    ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(AppSizes.bodyPadding),
        child: Column(
          children: [
            TextField(
              controller: controller.filterByNameController,
              decoration: InputDecoration(
                hintText: 'Search By Name',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) => controller.filterRecipes(),
            ),
            SizedBox(height: AppSizes.medium),
            TextField(
              controller: controller.filterByTimeController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Search By Time',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) => controller.filterRecipes(),
            ),
            SizedBox(height: AppSizes.medium),
            Expanded(
              child: Obx(
                () => controller.isLoading.value
                    ? Center(
                        child: CircularProgressIndicator(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      )
                    : Obx(
                        () => _ItemsListWidget(
                          addFavourite: controller.addFavourite,
                          recipeList: controller.recipeList,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
