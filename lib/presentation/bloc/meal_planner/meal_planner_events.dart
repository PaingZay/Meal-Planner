part of 'meal_planner_bloc.dart';

abstract class MealPlannerEvent {}

class LoadMealPlan extends MealPlannerEvent {}

class LoadSavedRecipes extends MealPlannerEvent {}

class AddRecipeToMealSlot  extends MealPlannerEvent {
  final String day;
  final int recipeId;
  AddRecipeToMealSlot({required this.day, required this.recipeId});
}

class RemoveRecipeFromMealSlot extends MealPlannerEvent {
  final String day;
  final int slotIndex;

  RemoveRecipeFromMealSlot({required this.day, required this.slotIndex});
}

class GenerateMealPlan extends MealPlannerEvent {}