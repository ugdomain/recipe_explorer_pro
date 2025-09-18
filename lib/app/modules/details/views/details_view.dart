import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:recipe_explorer_pro_app/app/utils/app_sizes.dart';
import 'package:recipe_explorer_pro_app/app/utils/constants.dart';

import '../controllers/details_controller.dart';

class DetailsView extends GetView<DetailsController> {
  const DetailsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppConstants.recipeDetails),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Hero(
            tag: controller.recipe.id ?? '',
            child: CachedNetworkImage(
              imageUrl: controller.recipe.image ?? '',
              height: 200,
              width: Get.width,
              fit: BoxFit.cover,
              // cacheManager: BaseCacheManager(),
            ),
          ),
          const SizedBox(
            height: 16,
          ),
          ListTile(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  controller.recipe.title ?? '',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  controller.recipe.time ?? '',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                      text: 'Servings: ' ?? '',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                      children: [
                        TextSpan(
                          text: controller.recipe.servings?.toString() ?? '',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ]),
                ),
                Text(
                  controller.recipe.description ?? '',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSizes.xSmall),
                Divider(),
                const SizedBox(height: AppSizes.xSmall),
                RichText(
                  text: TextSpan(
                      text: 'Ingredients: ' ?? '',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                      children: [
                        TextSpan(
                          text: controller.recipe.ingredients?.join(', ') ?? '',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ]),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 300,
            child: SingleChildScrollView(
              child: ExpansionTile(
                title: Text('Steps'),
                children: List.generate(100, (i) => Text('${i + 1} - ')),
              ),
            ),
          )
        ],
      ),
    );
  }
}
