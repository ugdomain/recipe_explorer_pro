import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_explorer_pro_app/app/data/models/recipe_model.dart';

class DetailsController extends GetxController {
  late final RecipeModel recipe;

  final expansionController = ExpansionTileController();

  @override
  void onInit() {
    if (Get.arguments != null && Get.arguments is RecipeModel) {
      recipe = Get.arguments as RecipeModel;
    }
    super.onInit();
  }
}
