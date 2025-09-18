import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:recipe_explorer_pro_app/app/routes/app_pages.dart';
import 'package:recipe_explorer_pro_app/app/theme/app_theme.dart';
import 'package:recipe_explorer_pro_app/app/utils/constants.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      themeMode: AppTheme.themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      initialRoute: Routes.HOME,
      getPages: AppPages.routes,
    );
  }
}
