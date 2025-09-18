class RecipeModel {
  final int? id;
  final String? title;
  final String? time;
  final int? servings;
  final String? image;
  final List<String>? ingredients;
  final String? description;

  RecipeModel({
    this.id,
    this.title,
    this.time,
    this.servings,
    this.image,
    this.ingredients,
    this.description,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) => RecipeModel(
    id: json['id'] as int?,
    title: json['title'] as String?,
    time: json['time'] as String?,
    servings: json['servings'] as int?,
    image: json['image'] as String?,
    ingredients: (json['ingredients'] as List<dynamic>?)
        ?.map((e) => e as String)
        .toList(),
    description: json['description'] as String?,
  );
}
