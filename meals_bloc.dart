import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/meal.dart';
import '../../domain/repositories/meal_repository.dart';

sealed class MealsEvent {}

class MealsRequested extends MealsEvent {}

class MealsSearchChanged extends MealsEvent {
  final String query;
  MealsSearchChanged(this.query);
}

enum MealsStatus { loading, success, failure }

class MealsState {
  final MealsStatus status;
  final List<Meal> all;
  final String query;

  const MealsState({
    this.status = MealsStatus.loading,
    this.all = const [],
    this.query = '',
  });

  List<Meal> get visible {
    final q = query.trim().toLowerCase();
    return all.where((m) => m.name.toLowerCase().contains(q)).toList();
  }

  MealsState copyWith({MealsStatus? status, List<Meal>? all, String? query}) =>
      MealsState(
        status: status ?? this.status,
        all: all ?? this.all,
        query: query ?? this.query,
      );
}

class MealsBloc extends Bloc<MealsEvent, MealsState> {
  final MealRepository repository;

  MealsBloc(this.repository) : super(const MealsState()) {
    on<MealsRequested>((event, emit) async {
      emit(state.copyWith(status: MealsStatus.loading));
      try {
        final meals = await repository.getMeals();
        emit(state.copyWith(status: MealsStatus.success, all: meals));
      } catch (_) {
        emit(state.copyWith(status: MealsStatus.failure));
      }
    });
    on<MealsSearchChanged>(
      (event, emit) => emit(state.copyWith(query: event.query)),
    );
  }
}
