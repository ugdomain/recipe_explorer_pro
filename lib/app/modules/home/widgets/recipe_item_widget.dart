part of 'package:recipe_explorer_pro_app/app/modules/home/views/home_view.dart';

class _RecipeItemWidget extends StatefulWidget {
  final RecipeModel? recipe;
  final Function(bool) onFavourite;
  const _RecipeItemWidget(
      {super.key, required this.recipe, required this.onFavourite});

  @override
  State<_RecipeItemWidget> createState() => _RecipeItemWidgetState();
}

class _RecipeItemWidgetState extends State<_RecipeItemWidget> {
  bool isFavourite = false;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Hero(
        tag: widget.recipe?.id ?? '',
        child: CachedNetworkImage(
          imageUrl: widget.recipe?.image ?? '',
          width: 50,
          height: 50,
          // cacheManager: BaseCacheManager(),
        ),
      ),
      title: Text(
        widget.recipe?.title ?? '',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Text(
        widget.recipe?.time ?? '',
        style: Theme.of(context).textTheme.titleSmall,
      ),
      onTap: () {
        if (Get.isSnackbarOpen) Get.back();
        FocusScope.of(context).unfocus(); // Hide keyboard
        Get.toNamed(Routes.DETAILS, arguments: widget.recipe)?.then((val) {
          if (!Get.isSnackbarOpen) {
            Get.showSnackbar(
              GetSnackBar(
                titleText: Text(
                  'Feedback',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: AppColors.black),
                ),
                backgroundColor: AppColors.snackBarBgColor,
                messageText: Text(
                  'Did you like the recipe - ${widget.recipe?.title ?? ''}',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: AppColors.black),
                ),
                mainButton: Row(
                  children: [
                    TextButton(
                      onPressed: () async {
                        DBRepo db = DBRepoImpl();
                        final response =
                            await db.addFeedback(widget.recipe?.id ?? 0);
                        log(response.toString());
                        Get.back();
                      },
                      child: const Text(AppConstants.yes),
                    ),
                    TextButton(
                        onPressed: () {
                          Get.back();
                        },
                        child: const Text(AppConstants.no)),
                  ],
                ),
              ),
            );
          }
        });
      },
      trailing: IconButton(
          onPressed: () => setState(() {
                isFavourite = !isFavourite;
                widget.onFavourite(isFavourite);
              }),
          icon: Icon(
            Icons.favorite,
            color: isFavourite ? Colors.red : Colors.grey,
          )),
    );
  }
}
