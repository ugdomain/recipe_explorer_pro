part of 'package:recipe_explorer_pro_app/app/modules/home/views/home_view.dart';

class _ItemsListWidget extends StatefulWidget {
  final List<RecipeModel> recipeList;
  final Function(int?, bool) addFavourite;
  const _ItemsListWidget(
      {super.key, required this.addFavourite, required this.recipeList});

  @override
  State<_ItemsListWidget> createState() => _ItemsListWidgetState();
}

class _ItemsListWidgetState extends State<_ItemsListWidget>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ListView.separated(
        shrinkWrap: true,
        itemCount: widget.recipeList.length,
        itemBuilder: (_, i) {
          final recipe = widget.recipeList[i];
          return _RecipeItemWidget(
            recipe: recipe,
            onFavourite: (isFavourite) =>
                widget.addFavourite(recipe.id, isFavourite),
          );
        },
        separatorBuilder: (_, __) => const Divider());
  }

  @override
  bool get wantKeepAlive => true;
}
