import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/meal.dart';
import '../../domain/repositories/meal_repository.dart';
import '../theme.dart';
import '../widgets/error_view.dart';
import '../widgets/favorite_button.dart';
import '../widgets/meal_image.dart';

class DetailPage extends StatefulWidget {
  final Meal preview;

  const DetailPage({super.key, required this.preview});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Future<Meal> _meal;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _meal = context.read<MealRepository>().getMealById(widget.preview.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.preview.name),
        actions: [FavoriteButton(meal: widget.preview)],
      ),
      body: FutureBuilder<Meal>(
        future: _meal,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorView(onRetry: () => setState(_load));
          }
          return _content(context, snapshot.data!);
        },
      ),
    );
  }

  Widget _content(BuildContext context, Meal meal) {
    final titles = Theme.of(context).textTheme.titleLarge;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: MealImage(meal: meal, width: double.infinity, height: 250),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          children: [
            Chip(
              label: Text('Категория: ${meal.category}'),
              backgroundColor: AppColors.softPink,
            ),
            Chip(
              label: Text('Кухня: ${meal.area}'),
              backgroundColor: AppColors.peach,
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text('Ингредиенты', style: titles),
        const SizedBox(height: 8),
        for (final item in meal.ingredients) Text('• $item'),
        const SizedBox(height: 16),
        Text('Инструкция', style: titles),
        const SizedBox(height: 8),
        Text(meal.instructions, style: const TextStyle(height: 1.5)),
      ],
    );
  }
}
