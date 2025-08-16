import 'package:meal_planner/data/models/recipe/recipe_model.dart';
import 'package:meal_planner/data/models/recipe_instruction/recipe_instruction_model.dart';

abstract class RemoteDataSource {
  Future<List<RecipeModel?>?> getRecipesByIngredients({required String ingredients,
    int? number});
  Future<List<RecipeInstructionModel?>?> getInstructionByRecipeId({required int recipeId, required bool stepBreakdown});
}