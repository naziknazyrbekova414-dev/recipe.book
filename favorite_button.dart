import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/meal.dart';
import '../bloc/favorites_cubit.dart';
import '../theme.dart';

class FavoriteButton extends StatelessWidget {
  final Meal meal;

  const FavoriteButton({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesCubit>();
    final isFavorite = favorites.contains(meal.id);
    return IconButton(
      tooltip: isFavorite ? 'Убрать из избранного' : 'В избранное',
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: AppColors.pink,
      ),
      onPressed: () => favorites.toggle(meal),
    );
  }
}
