import 'package:flutter/material.dart';

import '../../domain/entities/meal.dart';
import '../theme.dart';

class MealImage extends StatelessWidget {
  final Meal meal;
  final double? width;
  final double? height;

  const MealImage({super.key, required this.meal, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    if (!meal.isMine) return _network();
    return Image.asset(
      'assets/images/${meal.id}.jpg',
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _network(),
    );
  }

  Widget _network() {
    if (meal.imageUrl.isEmpty) return _placeholder();
    return Image.network(
      meal.imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
      loadingBuilder: (_, child, progress) => progress == null
          ? child
          : SizedBox(
              width: width,
              height: height,
              child: const Center(child: CircularProgressIndicator()),
            ),
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }

  Widget _placeholder() => Container(
    width: width,
    height: height,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      gradient: LinearGradient(colors: [AppColors.softPink, AppColors.peach]),
    ),
    child: Text(meal.emoji, style: TextStyle(fontSize: (height ?? 100) * 0.4)),
  );
}
