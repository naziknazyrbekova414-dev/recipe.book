import 'package:dio/dio.dart';

import '../models/meal_model.dart';

class MealRemoteDataSource {
  final Dio dio;

  MealRemoteDataSource(this.dio);

  Future<List<MealModel>> fetchMeals() async {
    final meals = await _get('search.php', {'s': ''});
    if (meals.isNotEmpty) return meals;

    final byLetter = await Future.wait(
      'abcdefgh'.split('').map((letter) => _get('search.php', {'f': letter})),
    );
    final all = byLetter.expand((list) => list).toList();
    if (all.isEmpty) throw Exception('Сервер не вернул рецепты');
    return all;
  }

  Future<MealModel> fetchMeal(String id) async {
    final meals = await _get('lookup.php', {'i': id});
    if (meals.isEmpty) throw Exception('Рецепт не найден');
    return meals.first;
  }

  Future<List<MealModel>> _get(String path, Map<String, String> query) async {
    final response = await dio.get<Map<String, dynamic>>(
      path,
      queryParameters: query,
    );
    final meals = response.data?['meals'];
    if (meals is! List) return [];
    return meals
        .map((e) => MealModel.fromApi(e as Map<String, dynamic>))
        .toList();
  }
}
