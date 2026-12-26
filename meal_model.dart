import '../../domain/entities/meal.dart';

class MealModel extends Meal {
  const MealModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.category,
    required super.area,
    super.ingredients,
    super.instructions,
    super.emoji,
  });

  factory MealModel.fromApi(Map<String, dynamic> json) {
    String text(String key) => (json[key] as String? ?? '').trim();

    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final name = text('strIngredient$i');
      if (name.isEmpty) continue;
      final measure = text('strMeasure$i');
      ingredients.add(measure.isEmpty ? name : '$name — $measure');
    }

    return MealModel(
      id: text('idMeal'),
      name: text('strMeal'),
      imageUrl: text('strMealThumb'),
      category: text('strCategory'),
      area: text('strArea'),
      ingredients: ingredients,
      instructions: text('strInstructions'),
    );
  }

  factory MealModel.fromJson(Map<String, dynamic> json) => MealModel(
    id: json['id'] as String,
    name: json['name'] as String,
    imageUrl: json['image'] as String? ?? '',
    category: json['category'] as String? ?? '',
    area: json['area'] as String? ?? '',
    ingredients: List<String>.from(json['ingredients'] as List? ?? []),
    instructions: json['instructions'] as String? ?? '',
    emoji: json['emoji'] as String? ?? '🍽️',
  );

  static Map<String, dynamic> toJson(Meal meal) => {
    'id': meal.id,
    'name': meal.name,
    'image': meal.imageUrl,
    'category': meal.category,
    'area': meal.area,
    'ingredients': meal.ingredients,
    'instructions': meal.instructions,
    'emoji': meal.emoji,
  };
}
