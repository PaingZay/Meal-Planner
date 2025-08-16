import 'package:meal_planner/domain/entities/recipe_details/recipe_instruction_entity.dart';

class RecipeEntity {
  final int id;
  final String title;
  final String image;
  final int usedIngredientCount;
  final int missedIngredientCount;
  final List<IngredientEntity> usedIngredients;
  final List<IngredientEntity> missedIngredients;
  final List<IngredientEntity> unusedIngredients;
  final int likes;
  final List<RecipeInstructionEntity> instructions;

  const RecipeEntity({
    required this.id,
    required this.title,
    this.image = '',
    this.usedIngredientCount = 0,
    this.missedIngredientCount = 0,
    this.usedIngredients = const [],
    this.missedIngredients = const [],
    this.unusedIngredients = const [],
    this.likes = 0,
    this.instructions = const [],
  });
}

class IngredientEntity {
  final int id;
  final String name;
  final double amount;
  final String unit;
  final String original;
  final String image;

  const IngredientEntity({
    required this.id,
    this.name = '',
    this.amount = 0.0,
    this.unit = '',
    this.original = '',
    this.image = '',
  });
}
