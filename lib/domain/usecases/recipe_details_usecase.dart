import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:meal_planner/core/data/model/error_model.dart';
import 'package:meal_planner/domain/entities/recipe_details/recipe_instruction_entity.dart';
import 'package:meal_planner/domain/repository.dart';

class RecipeDetailsUsecase {
  RecipeDetailsUsecase({required Repository repo}): _repo = repo;

  final Repository _repo;

  Future<void> init() async {
    _repo.init();
  }

  Future<Either<ErrorModel,RecipeInstructionEntity?>> getInstructionByRecipeId({required int recipeId, required bool stepBreakdown}) async {
    try {
      final result = await _repo.getInstructionByRecipeId(recipeId: recipeId, stepBreakdown: stepBreakdown);
      return Right(result);
    } on DioException catch (e) {
      return Left(ErrorModel.dio(e));
    }
  }
}