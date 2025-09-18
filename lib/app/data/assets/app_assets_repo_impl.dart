import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:recipe_explorer_pro_app/app/data/models/recipe_model.dart';
import 'package:recipe_explorer_pro_app/app/data/assets/app_assets_repo.dart';

class AppAssetsRepoImpl extends AppAssetsRepo {
  @override
  Future<List<RecipeModel>?> getAssets() async {
    try {
      final assets = await rootBundle.loadString(
        'assets/json/recipes_large.json',
      );
      final recipes = json.decode(assets) as List<dynamic>;
      return recipes.map((e) => RecipeModel.fromJson(e)).toList();
    } catch (e) {
      log(e.toString());
      return null;
    }
  }
}
