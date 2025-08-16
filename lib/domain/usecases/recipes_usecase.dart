import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:meal_planner/core/data/model/error_model.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/domain/repository.dart';

class RecipesUsecase {
  RecipesUsecase({required Repository repo}) : _repo = repo;

  final Repository _repo;

  Future<void> init() async {
    _repo.init();
  }

  Future<Either<ErrorModel, List<RecipeEntity?>?>> getRecipesByIngredients({
    required String ingredients,
    int? number,
  }) async {
    try {
      final result = await _repo.getRecipesByIngredients(
        ingredients: ingredients,
        number: number,
      );
      return Right(result);
    } on DioException catch (e) {
      return Left(ErrorModel.dio(e));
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

  void toggleFavourite(RecipeEntity recipe) {
    try {
      _repo.toggleFavourite(recipe);
    } on HiveError catch (e) {
      if (kDebugMode) {
        print('Failed to save favourite: $e');
      }
    }
  }

  bool isFavourite(int recipeId) {
    try {
      return _repo.isFavourite(recipeId);
    } on HiveError catch (e) {
      if (kDebugMode) {
        print('Failed to get favourite status: $e');
      }
      return false;
    }
  }
}
