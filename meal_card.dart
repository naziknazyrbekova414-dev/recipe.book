import 'package:flutter/material.dart';

import '../../domain/entities/meal.dart';
import '../pages/detail_page.dart';
import 'favorite_button.dart';
import 'meal_image.dart';

class MealCard extends StatelessWidget {
  final Meal meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(builder: (_) => DetailPage(preview: meal)),
        ),
        child: Row(
          children: [
            MealImage(meal: meal, width: 100, height: 100),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(meal.subtitle),
                ],
              ),
            ),
            FavoriteButton(meal: meal),
          ],
        ),
      ),
    );
  }
}
