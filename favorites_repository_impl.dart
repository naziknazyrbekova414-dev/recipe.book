import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/meal.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../models/meal_model.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  static const _key = 'favorites';

  @override
  Future<List<Meal>> load() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_key) ?? [])
        .map((s) => MealModel.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> save(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      meals.map((m) => jsonEncode(MealModel.toJson(m))).toList(),
    );
  }
}
