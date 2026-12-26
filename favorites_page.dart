import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/meal.dart';
import '../bloc/favorites_cubit.dart';
import '../widgets/meal_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Избранное 💗')),
      body: BlocBuilder<FavoritesCubit, List<Meal>>(
        builder: (context, meals) {
          if (meals.isEmpty) {
            return const Center(
              child: Text('Пока пусто. Нажмите ♡ у рецепта.'),
            );
          }
          return ListView.builder(
            itemCount: meals.length,
            itemBuilder: (_, i) => MealCard(meal: meals[i]),
          );
        },
      ),
    );
  }
}
