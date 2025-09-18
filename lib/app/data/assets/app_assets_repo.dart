import 'package:recipe_explorer_pro_app/app/data/models/recipe_model.dart';

abstract class AppAssetsRepo {
  Future<List<RecipeModel>?> getAssets();
}
