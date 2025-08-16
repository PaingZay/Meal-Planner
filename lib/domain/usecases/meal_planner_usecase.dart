import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:meal_planner/core/data/model/error_model.dart';
import 'package:meal_planner/domain/entities/meal_planner/meal_plan.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/domain/repository.dart';

class MealPlannerUsecase {
  MealPlannerUsecase({required Repository repo}): _repo = repo;

  final Repository _repo;

  Future<void> init() async {
    _repo.init();
  }

  Future<Either<ErrorModel, Unit>> saveMealPlan(MealPlan mealPlan) async {
    try {
      await _repo.saveMealPlan(mealPlan);
      return Right(unit);
    } catch (e) {
      return Left(ErrorModel(message: 'Failed to save meal plan: $e'));
    }
  }

  List<RecipeEntity?>? getFavourites() {
    try {
      return _repo.getFavourites();
    } on HiveError catch (e) {
      if (kDebugMode) {
        print('Failed to retrieve favourites: $e');
      }
      return null;
    }
  }

  MealPlan? getMealPlan() {
    try {
      return _repo.getMealPlan();
    } on HiveError catch (e) {
      if (kDebugMode) {
        print('Failed to retrieve meal plan: $e');
      }
      return null;
    }
  }
}