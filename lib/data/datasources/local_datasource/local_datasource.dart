import 'package:meal_planner/data/models/meal_planner/meal_plan_hive_model.dart';
import 'package:meal_planner/data/models/recipe/recipe_hive_model.dart';

abstract class LocalDataSource {
  Future<void> init();
  List<RecipeHiveModel?>? getFavourites();
  void toggleFavourite(RecipeHiveModel recipe);
  bool isFavourite(int recipeId);
  RecipeHiveModel? getRecipeById(int recipeId);
  Future<void> saveRecipe(RecipeHiveModel recipe);
  MealPlanHiveModel? getMealPlan();
  Future<void> saveMealPlan(MealPlanHiveModel mealPlan);
}