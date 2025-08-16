part of 'meal_planner_bloc.dart';

abstract class MealPlannerState {}

final class MealPlannerLoading extends MealPlannerState {}

final class MealPlannerLoaded extends MealPlannerState {
  final Map<String, int?> weekPlan;

  MealPlannerLoaded({required this.weekPlan});
}


final class MealPlannerError extends MealPlannerState {
  final String message;

  MealPlannerError({required this.message});
}

final class SavedRecipesLoading extends MealPlannerState {}

final class SavedRecipesError extends MealPlannerState {
  final ErrorModel message;
  SavedRecipesError({required this.message});
}

final class SavedRecipesLoaded extends MealPlannerState {
  final List<RecipeEntity?> savedRecipes;
  SavedRecipesLoaded({required this.savedRecipes});
}

final class MealPlanLoading extends MealPlannerState {}

final class MealPlanLoaded extends MealPlannerState {
  final MealPlan? mealPlan;

  MealPlanLoaded({required this.mealPlan});
}

final class MealPlanFailed extends MealPlannerState {
  final ErrorModel error;
  MealPlanFailed({required this.error});
}

final class MealPlanSaved extends MealPlannerState {}