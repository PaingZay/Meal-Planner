import 'package:meal_planner/data/datasources/local_datasource/local_datasource.dart';
import 'package:meal_planner/data/datasources/remote_data_source.dart';
import 'package:meal_planner/data/models/meal_planner/meal_plan_hive_model.dart';
import 'package:meal_planner/data/models/recipe/recipe_hive_model.dart';
import 'package:meal_planner/data/models/recipe/recipe_model.dart';
import 'package:meal_planner/domain/entities/meal_planner/meal_plan.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/domain/entities/recipe_details/recipe_instruction_entity.dart';
import 'package:meal_planner/domain/repository.dart';

class RepositoryImpl implements Repository {
  RepositoryImpl({
    required RemoteDataSource remote,
    required LocalDataSource local,
  }) : _remote = remote,
       _local = local;
  final RemoteDataSource _remote;
  final LocalDataSource _local;

  @override
  Future<void> init() async {
    _local.init();
  }

  @override
  Future<List<RecipeEntity>> getRecipesByIngredients({
    required String ingredients,
    int? number,
  }) async {
    final apiModels = await _remote.getRecipesByIngredients(
      ingredients: ingredients,
      number: number,
    );
    return apiModels
            ?.where((r) => r != null)
            .map((r) => r!.toEntity())
            .toList() ??
        [];
  }

  @override
  List<RecipeEntity?>? getFavourites() {
    final models = _local.getFavourites();
    return models?.map((model) => model?.toEntity()).toList();
  }
  
  @override
  void toggleFavourite(RecipeEntity recipe) {
    final hiveModel = RecipeHiveModel.fromEntity(recipe);
    _local.toggleFavourite(hiveModel);
  }

  @override
  bool isFavourite(int recipeId) => _local.isFavourite(recipeId);

  @override
  Future<RecipeInstructionEntity?> getInstructionByRecipeId({required int recipeId, required bool stepBreakdown}) async {
    final models = await _remote.getInstructionByRecipeId(recipeId: recipeId, stepBreakdown: stepBreakdown);
    final instruction = models?.first?.toEntity();
    return instruction;
  }

  @override
  MealPlan? getMealPlan() {
    return _local.getMealPlan()?.toEntity();
  }

  @override
  Future<void> saveMealPlan(MealPlan mealPlan) async {
    final hiveModel = MealPlanHiveModel.fromEntity(mealPlan);
    await _local.saveMealPlan(hiveModel);
  }

}
