import 'package:get/get.dart';
import 'package:recipe_explorer_pro_app/app/routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    Future.delayed(
      const Duration(milliseconds: 700),
      () => Get.offNamed(Routes.HOME),
    );
    super.onInit();
  }
}
