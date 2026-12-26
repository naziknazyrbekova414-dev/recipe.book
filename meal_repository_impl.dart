import '../../domain/entities/meal.dart';
import '../../domain/repositories/meal_repository.dart';
import '../datasources/meal_remote_datasource.dart';
import '../datasources/my_recipes_datasource.dart';

class MealRepositoryImpl implements MealRepository {
  final MealRemoteDataSource remote;
  final MyRecipesDataSource mine;

  MealRepositoryImpl(this.remote, this.mine);

  @override
  Future<List<Meal>> getMeals() async {
    final myMeals = await mine.load();
    final apiMeals = await remote.fetchMeals();
    return [...myMeals, ...apiMeals];
  }

  @override
  Future<Meal> getMealById(String id) async {
    if (id.startsWith('my_')) {
      return (await mine.load()).firstWhere((m) => m.id == id);
    }
    return remote.fetchMeal(id);
  }
}
