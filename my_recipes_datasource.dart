import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/meal_model.dart';

class MyRecipesDataSource {
  Future<List<MealModel>> load() async {
    final text = await rootBundle.loadString('assets/my_recipes.json');
    return (jsonDecode(text) as List)
        .map((e) => MealModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
