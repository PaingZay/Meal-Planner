import 'package:json_annotation/json_annotation.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';

part 'recipe_model.g.dart';

@JsonSerializable()
class RecipeModel {
  final int id;
  final String title;
  final String image;
  final int usedIngredientCount;
  final int missedIngredientCount;
  final List<IngredientModel> usedIngredients;
  final List<IngredientModel> missedIngredients;
  final List<IngredientModel> unusedIngredients;
  final int likes;

  RecipeModel({
    required this.id,
    required this.title,
    required this.image,
    required this.usedIngredientCount,
    required this.missedIngredientCount,
    required this.usedIngredients,
    required this.missedIngredients,
    required this.unusedIngredients,
    required this.likes,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) =>
      _$RecipeModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecipeModelToJson(this);
}

@JsonSerializable()
class IngredientModel {
  final int id;
  final String name;
  final double amount;
  final String unit;
  final String original;
  final String image;

  IngredientModel({
    required this.id,
    required this.name,
    required this.amount,
    required this.unit,
    required this.original,
    required this.image,
  });

  factory IngredientModel.fromJson(Map<String, dynamic> json) =>
      _$IngredientModelFromJson(json);

  Map<String, dynamic> toJson() => _$IngredientModelToJson(this);
}

extension RecipeModelMapper on RecipeModel {
  RecipeEntity toEntity() {
    return RecipeEntity(
      id: id,
      title: title,
      image: image,
      usedIngredientCount: usedIngredientCount,
      missedIngredientCount: missedIngredientCount,
      usedIngredients: usedIngredients.map((e) => e.toEntity()).toList(),
      missedIngredients: missedIngredients.map((e) => e.toEntity()).toList(),
      unusedIngredients: unusedIngredients.map((e) => e.toEntity()).toList(),
      likes: likes,
    );
  }
}

extension IngredientMapper on IngredientModel {
  IngredientEntity toEntity() {
    return IngredientEntity(
      id: id,
      name: name,
      amount: amount,
      unit: unit,
      original: original,
      image: image,
    );
  }
}
