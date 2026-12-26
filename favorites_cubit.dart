import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/meal.dart';
import '../../domain/repositories/favorites_repository.dart';

class FavoritesCubit extends Cubit<List<Meal>> {
  final FavoritesRepository repository;

  FavoritesCubit(this.repository) : super(const []);

  Future<void> load() async => emit(await repository.load());

  bool contains(String id) => state.any((m) => m.id == id);

  Future<void> toggle(Meal meal) async {
    final updated = contains(meal.id)
        ? state.where((m) => m.id != meal.id).toList()
        : [...state, meal];
    emit(updated);
    await repository.save(updated);
  }
}
