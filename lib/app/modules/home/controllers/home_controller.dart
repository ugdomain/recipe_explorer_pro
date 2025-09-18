import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_explorer_pro_app/app/data/get_storage/get_storage_repo.dart';
import 'package:recipe_explorer_pro_app/app/data/models/recipe_model.dart';
import 'package:recipe_explorer_pro_app/app/data/services/recipe_sevice.dart';
import 'package:recipe_explorer_pro_app/app/theme/app_theme.dart';
import 'package:recipe_explorer_pro_app/app/utils/constants.dart';

class HomeController extends GetxController {
  RxList<RecipeModel>? recipes = <RecipeModel>[].obs;
  RxList<RecipeModel> filteredRecipes = <RecipeModel>[].obs;
  RxList<int> favouriteList = <int>[].obs;
  RxList<RecipeModel> get recipeList => filteredRecipes.isNotEmpty
      ? filteredRecipes
      : (recipes ?? <RecipeModel>[].obs);

  RxBool isLoading = true.obs;
  RxBool isLightTheme = true.obs;

  final filterByNameController = TextEditingController();
  final filterByTimeController = TextEditingController();

  @override
  void onInit() {
    getRecipes();
    getFavourites();
    super.onInit();
  }

  @override
  dispose() {
    filterByNameController.dispose();
    filterByTimeController.dispose();
    super.dispose();
  }

  void filterRecipes() {
    filteredRecipes.clear();
    final filterByName = filterByNameController.text.trim();
    final filterByNameLower = filterByName.toLowerCase();
    final filterByTime = filterByTimeController.text.trim();
    final filterByTimeLower = filterByTime.toLowerCase();
    final isTitleEmpty = filterByName.isEmpty;
    final isTimeEmpty = filterByTime.isEmpty;

    if (filterByName.isEmpty && filterByTime.isEmpty) {
      return;
    }

    for (var recipe in recipes ?? <RecipeModel>[]) {
      if (isTitleEmpty && isTimeEmpty) {
        final title = recipe.title?.toLowerCase();
        final time = int.tryParse(recipe.time?.split(" ").first ?? '0') ?? 0;
        if ((time > (int.tryParse(filterByTimeLower) ?? 0)) &&
            (title?.contains(filterByNameLower) ?? false)) {
          filteredRecipes?.add(recipe);
        }
      } else if (!isTitleEmpty && isTimeEmpty) {
        final title = recipe.title?.toLowerCase();
        if (title?.contains(filterByNameLower) ?? false) {
          filteredRecipes?.add(recipe);
        }
      } else if (isTitleEmpty && !isTimeEmpty) {
        final time = int.tryParse(recipe.time?.split(" ").first ?? '0') ?? 0;
        if ((time > (int.tryParse(filterByTimeLower) ?? 0))) {
          filteredRecipes?.add(recipe);
        }
      } else {}
    }
  }

  Future<void> getRecipes() async {
    final response = await Get.find<RecipeService>().getRecipes();
    recipes?.addAll(response ?? <RecipeModel>[]);
    isLoading.value = false;
  }

  addFavourite(int? id, bool isFavourite) async {
    final getStorageRepo = Get.find<GetStorageRepo>();
    var favourites = await getStorageRepo.getString(AppConstants.favourites);
    final favouritesList = favourites?.split(',') ?? [];
    if (isFavourite) {
      favouritesList.add(id.toString());
    } else {
      favouritesList.remove(id.toString());
    }
    getStorageRepo.putString(
        AppConstants.favourites, favouritesList.join(',') ?? '');
  }

  void getFavourites() async {
    final getStorageRepo = Get.find<GetStorageRepo>();
    var favourites = await getStorageRepo.getString(AppConstants.favourites);
    final _favouritesList = favourites?.split(',') ?? [];
    favouriteList.value =
        _favouritesList.map((e) => int.tryParse(e) ?? 0).toList();
  }

  changeTheme() {
    isLightTheme.value = !isLightTheme.value;
    final getStorageRepo = Get.find<GetStorageRepo>();
    getStorageRepo.putString(AppConstants.theme, isLightTheme.value.toString());
    AppTheme.changeTheme(
        !isLightTheme.value ? ThemeMode.dark : ThemeMode.light);
  }
}
