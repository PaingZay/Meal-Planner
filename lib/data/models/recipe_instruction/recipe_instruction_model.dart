import 'package:json_annotation/json_annotation.dart';
import 'package:meal_planner/domain/entities/recipe_details/recipe_instruction_entity.dart';

part 'recipe_instruction_model.g.dart';

@JsonSerializable()
class RecipeInstructionModel {
  final int recipeId;
  final String name;
  final List<StepModel> steps;

  RecipeInstructionModel({required this.recipeId, required this.name, required this.steps});

  factory RecipeInstructionModel.fromJson(Map<String, dynamic> json) =>
      _$RecipeInstructionModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecipeInstructionModelToJson(this);

  RecipeInstructionEntity toEntity() => RecipeInstructionEntity(
        recipeId: recipeId,
        name: name,
        steps: steps.map((s) => s.toEntity()).toList(),
      );
}

@JsonSerializable()
class StepModel {
  final int number;
  final String step;
  final List<InstructionIngredientModel> ingredients;
  final List<EquipmentModel> equipment;

  StepModel({
    required this.number,
    required this.step,
    required this.ingredients,
    required this.equipment,
  });

  factory StepModel.fromJson(Map<String, dynamic> json) =>
      _$StepModelFromJson(json);

  Map<String, dynamic> toJson() => _$StepModelToJson(this);

  StepEntity toEntity() => StepEntity(
        number: number,
        step: step,
        ingredients: ingredients.map((i) => i.toEntity()).toList(),
        equipment: equipment.map((e) => e.toEntity()).toList(),
      );
}

@JsonSerializable()
class InstructionIngredientModel {
  final int id;
  final String name;
  final String localizedName;
  final String image;

  InstructionIngredientModel({
    required this.id,
    required this.name,
    required this.localizedName,
    required this.image,
  });

  factory InstructionIngredientModel.fromJson(Map<String, dynamic> json) =>
      _$InstructionIngredientModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstructionIngredientModelToJson(this);

  InstructionIngredientEntity toEntity() => InstructionIngredientEntity(
        id: id,
        name: name,
        image: image,
        localizedName: localizedName,
      );
}


@JsonSerializable()
class EquipmentModel {
  final int id;
  final String name;
  final String image;

  EquipmentModel({
    required this.id,
    required this.name,
    required this.image,
  });

  factory EquipmentModel.fromJson(Map<String, dynamic> json) =>
      _$EquipmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$EquipmentModelToJson(this);

  EquipmentEntity toEntity() => EquipmentEntity(
        id: id,
        name: name,
        image: image,
      );
}
