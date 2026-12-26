import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_book/data/models/meal_model.dart';

void main() {
  test('ответ API превращается в рецепт с ингредиентами', () {
    final meal = MealModel.fromApi({
      'idMeal': '1',
      'strMeal': 'Test',
      'strIngredient1': 'Milk',
      'strMeasure1': '100ml',
      'strIngredient2': '',
    });

    expect(meal.name, 'Test');
    expect(meal.ingredients, ['Milk — 100ml']);
  });
}
