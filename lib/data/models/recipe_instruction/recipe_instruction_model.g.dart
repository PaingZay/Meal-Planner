// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_instruction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecipeInstructionModel _$RecipeInstructionModelFromJson(
        Map<String, dynamic> json) =>
    RecipeInstructionModel(
      recipeId: (json['recipeId'] as num).toInt(),
      name: json['name'] as String,
      steps: (json['steps'] as List<dynamic>)
          .map((e) => StepModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecipeInstructionModelToJson(
        RecipeInstructionModel instance) =>
    <String, dynamic>{
      'recipeId': instance.recipeId,
      'name': instance.name,
      'steps': instance.steps,
    };

StepModel _$StepModelFromJson(Map<String, dynamic> json) => StepModel(
      number: (json['number'] as num).toInt(),
      step: json['step'] as String,
      ingredients: (json['ingredients'] as List<dynamic>)
          .map((e) =>
              InstructionIngredientModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      equipment: (json['equipment'] as List<dynamic>)
          .map((e) => EquipmentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StepModelToJson(StepModel instance) => <String, dynamic>{
      'number': instance.number,
      'step': instance.step,
      'ingredients': instance.ingredients,
      'equipment': instance.equipment,
    };

InstructionIngredientModel _$InstructionIngredientModelFromJson(
        Map<String, dynamic> json) =>
    InstructionIngredientModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      localizedName: json['localizedName'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$InstructionIngredientModelToJson(
        InstructionIngredientModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'localizedName': instance.localizedName,
      'image': instance.image,
    };

EquipmentModel _$EquipmentModelFromJson(Map<String, dynamic> json) =>
    EquipmentModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$EquipmentModelToJson(EquipmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };
