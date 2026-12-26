import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/meals_bloc.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import 'favorites_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Книга рецептов 🌸'),
        actions: [
          IconButton(
            tooltip: 'Избранное',
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const FavoritesPage()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (text) =>
                  context.read<MealsBloc>().add(MealsSearchChanged(text)),
              decoration: InputDecoration(
                hintText: 'Поиск по названию',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<MealsBloc, MealsState>(
              builder: (context, state) {
                switch (state.status) {
                  case MealsStatus.loading:
                    return const Center(child: CircularProgressIndicator());
                  case MealsStatus.failure:
                    return ErrorView(
                      onRetry: () =>
                          context.read<MealsBloc>().add(MealsRequested()),
                    );
                  case MealsStatus.success:
                    final meals = state.visible;
                    if (meals.isEmpty) {
                      return const Center(child: Text('Ничего не найдено'));
                    }
                    return ListView.builder(
                      itemCount: meals.length,
                      itemBuilder: (_, i) => MealCard(meal: meals[i]),
                    );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
