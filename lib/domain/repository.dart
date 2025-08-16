import 'package:meal_planner/domain/entities/meal_planner/meal_plan.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/domain/entities/recipe_details/recipe_instruction_entity.dart';

abstract class Repository {
  Future<List<RecipeEntity?>?> getRecipesByIngredients({required String ingredients, int? number});
  List<RecipeEntity?>? getFavourites();
  void toggleFavourite(RecipeEntity recipe);
  bool isFavourite(int recipeId);
  Future<void> init();

  Future<RecipeInstructionEntity?> getInstructionByRecipeId({required int recipeId, required bool stepBreakdown});

  Future<void> saveMealPlan(MealPlan mealPlan);
  MealPlan? getMealPlan();
}