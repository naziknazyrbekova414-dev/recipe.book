import '../entities/meal.dart';

abstract class FavoritesRepository {
  Future<List<Meal>> load();
  Future<void> save(List<Meal> meals);
}
