import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/datasources/meal_remote_datasource.dart';
import 'data/datasources/my_recipes_datasource.dart';
import 'data/repositories/favorites_repository_impl.dart';
import 'data/repositories/meal_repository_impl.dart';
import 'domain/repositories/meal_repository.dart';
import 'presentation/bloc/favorites_cubit.dart';
import 'presentation/bloc/meals_bloc.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/theme.dart';

void main() {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://www.themealdb.com/api/json/v1/1/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );
  final MealRepository meals = MealRepositoryImpl(
    MealRemoteDataSource(dio),
    MyRecipesDataSource(),
  );

  runApp(
    RepositoryProvider<MealRepository>.value(
      value: meals,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => MealsBloc(meals)..add(MealsRequested())),
          BlocProvider(
            create: (_) => FavoritesCubit(FavoritesRepositoryImpl())..load(),
          ),
        ],
        child: const RecipeApp(),
      ),
    ),
  );
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Книга рецептов',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const HomePage(),
    );
  }
}
