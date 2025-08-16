import 'package:meal_planner/core/data/model/error_model.dart';

sealed class RecipesState {
  const RecipesState();
}

final class RecipesInitial extends RecipesState {}

final class RecipesLoading extends RecipesState {}

final class RecipesLoaded extends RecipesState {}

final class RecipesFailed extends RecipesState {
  final ErrorModel error;
  const RecipesFailed(this.error);
}

final class IngredientAdded extends RecipesState {}

final class IngredientRemoved extends RecipesState {}