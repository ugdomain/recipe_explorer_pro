import 'package:get/get.dart';
import 'package:recipe_explorer_pro_app/app/data/get_storage/get_storage_impl.dart';
import 'package:recipe_explorer_pro_app/app/data/get_storage/get_storage_repo.dart';
import 'package:recipe_explorer_pro_app/app/data/services/recipe_sevice.dart';
import 'package:recipe_explorer_pro_app/app/modules/home/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );
    Get.lazyPut<RecipeService>(
      () => RecipeService(),
    );
    Get.lazyPut<GetStorageRepo>(
      () => GetStorageRepoImpl(),
    );
  }
}
