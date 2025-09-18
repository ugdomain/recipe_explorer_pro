import 'package:get/get.dart';
import 'package:recipe_explorer_pro_app/app/data/assets/app_assets_repo.dart';
import 'package:recipe_explorer_pro_app/app/data/assets/app_assets_repo_impl.dart';
import 'package:recipe_explorer_pro_app/app/data/models/recipe_model.dart';

class RecipeService extends GetxService {
  Future<List<RecipeModel>?> getRecipes() async {
    AppAssetsRepo assetsRepo = AppAssetsRepoImpl();
    final response = await assetsRepo.getAssets();
    return response;
  }
}
