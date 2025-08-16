import 'package:hive/hive.dart';
import 'package:meal_planner/core/hive_constants.dart';
import 'package:meal_planner/data/datasources/local_datasource/local_datasource.dart';
import 'package:meal_planner/data/models/meal_planner/meal_plan_hive_model.dart';
import 'package:meal_planner/data/models/recipe/recipe_hive_model.dart';

class HiveLocalDataSource implements LocalDataSource {
  late Box<RecipeHiveModel> _favouritesBox;

  @override
  Future<void> init() async {
    _favouritesBox = Hive.box<RecipeHiveModel>(HiveConstants.recipes);
  }

  @override
  List<RecipeHiveModel> getFavourites() {
    return _favouritesBox.values
        .map((hiveModel) => hiveModel)
        .toList();
  }

  @override
  Future<void> toggleFavourite(RecipeHiveModel recipe) async {
    if (_favouritesBox.containsKey(recipe.id)) {
      _favouritesBox.delete(recipe.id);
    } else {
      await _favouritesBox.put(recipe.id, recipe);
    }
  }

  @override
  bool isFavourite(int recipeId) {
    return _favouritesBox.containsKey(recipeId);
  }

  @override
  RecipeHiveModel? getRecipeById(int recipeId) {
    return _favouritesBox.get(recipeId.toString());
  }

  @override
  Future<void> saveRecipe(RecipeHiveModel recipe) async {
    await _favouritesBox.put(recipe.id.toString(), recipe);
  }

  @override
  Future<void> saveMealPlan(MealPlanHiveModel mealPlan) async {
    final mealPlanBox = Hive.box<MealPlanHiveModel>(HiveConstants.mealPlan);
    await mealPlanBox.put(HiveConstants.mealPlan, mealPlan);
  }

  @override
  MealPlanHiveModel? getMealPlan() {
    final mealPlanBox = Hive.box<MealPlanHiveModel>(HiveConstants.mealPlan);
    return mealPlanBox.get(HiveConstants.mealPlan);
  }
}
