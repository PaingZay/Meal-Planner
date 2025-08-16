import 'package:hive/hive.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/domain/entities/recipe_details/recipe_instruction_entity.dart';

part 'recipe_hive_model.g.dart';

@HiveType(typeId: 0)
class RecipeHiveModel {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String? title;

  @HiveField(2)
  final String? image;

  @HiveField(3)
  final int? usedIngredientCount;

  @HiveField(4)
  final int? missedIngredientCount;

  @HiveField(5)
  final List<IngredientHiveModel>? usedIngredients;

  @HiveField(6)
  final List<IngredientHiveModel>? missedIngredients;

  @HiveField(7)
  final List<IngredientHiveModel>? unusedIngredients;

  @HiveField(8)
  final int? likes;

  @HiveField(9)
  final List<RecipeInstructionHiveModel>? instructions;

  RecipeHiveModel({
    this.id,
    this.title,
    this.image,
    this.usedIngredientCount,
    this.missedIngredientCount,
    this.usedIngredients,
    this.missedIngredients,
    this.unusedIngredients,
    this.likes,
    this.instructions
  });

  RecipeEntity toEntity() => RecipeEntity(
    id: id ?? 0,
    title: title ?? '',
    image: image ?? '',
    usedIngredientCount: usedIngredientCount ?? 0,
    missedIngredientCount: missedIngredientCount ?? 0,
    usedIngredients: usedIngredients?.map((e) => e.toEntity()).toList() ?? [],
    missedIngredients: missedIngredients?.map((e) => e.toEntity()).toList() ?? [],
    unusedIngredients: unusedIngredients?.map((e) => e.toEntity()).toList() ?? [],
    likes: likes ?? 0,
    instructions: instructions?.map((e) => e.toEntity()).toList() ?? [],
  );

  factory RecipeHiveModel.fromEntity(RecipeEntity entity) => RecipeHiveModel(
    id: entity.id,
    title: entity.title,
    image: entity.image,
    usedIngredientCount: entity.usedIngredientCount,
    missedIngredientCount: entity.missedIngredientCount,
    usedIngredients: entity.usedIngredients
        .map((e) => IngredientHiveModel.fromEntity(e))
        .toList(),
    missedIngredients: entity.missedIngredients
        .map((e) => IngredientHiveModel.fromEntity(e))
        .toList(),
    unusedIngredients: entity.unusedIngredients
        .map((e) => IngredientHiveModel.fromEntity(e))
        .toList(),
    likes: entity.likes,
    instructions: entity.instructions.map((e) => RecipeInstructionHiveModel.fromEntity(e)).toList(),
  );
}

@HiveType(typeId: 1)
class IngredientHiveModel {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String? name;

  @HiveField(2)
  final double? amount;

  @HiveField(3)
  final String? unit;

  @HiveField(4)
  final String? original;

  @HiveField(5)
  final String? image;

  IngredientHiveModel({
    this.id,
    this.name,
    this.amount,
    this.unit,
    this.original,
    this.image,
  });

  IngredientEntity toEntity() => IngredientEntity(
    id: id ?? 0,
    name: name ?? '',
    amount: amount ?? 0,
    unit: unit ?? '',
    original: original ?? '',
    image: image ?? '',
  );

  factory IngredientHiveModel.fromEntity(IngredientEntity entity) =>
      IngredientHiveModel(
        id: entity.id,
        name: entity.name,
        amount: entity.amount,
        unit: entity.unit,
        original: entity.original,
        image: entity.image,
      );
}

@HiveType(typeId: 2)
class RecipeInstructionHiveModel {
  @HiveField(0)
  final int recipeId;
  
  @HiveField(1)
  final String? name;

  @HiveField(2)
  final List<StepHiveModel?>? steps;

  RecipeInstructionHiveModel({
    required this.recipeId,
    this.name,
    this.steps,
  });

  RecipeInstructionEntity toEntity() => RecipeInstructionEntity(
        recipeId: recipeId,
        name: name ?? '',
        steps: steps?.where((e) => e != null).map((e) => e!.toEntity()).toList() ?? [],
      );

  factory RecipeInstructionHiveModel.fromEntity(RecipeInstructionEntity entity) => RecipeInstructionHiveModel(
        name: entity.name,
        steps: entity.steps.map((e) => StepHiveModel.fromEntity(e)).toList(), recipeId: entity.recipeId,
      );
}

@HiveType(typeId: 3)
class StepHiveModel {
  @HiveField(0)
  final int? number;

  @HiveField(1)
  final String? step;

  @HiveField(2)
  final List<InstructionIngredientHiveModel>? ingredients;

  @HiveField(3)
  final List<EquipmentHiveModel>? equipment;

  StepHiveModel({
    this.number,
    this.step,
    this.ingredients,
    this.equipment,
  });

  StepEntity toEntity() => StepEntity(
        number: number ?? 0,
        step: step ?? '',
        ingredients: ingredients?.map((e) => e.toEntity()).toList() ?? [],
        equipment: equipment?.map((e) => e.toEntity()).toList() ?? [],
      );

  factory StepHiveModel.fromEntity(StepEntity entity) => StepHiveModel(
        number: entity.number,
        step: entity.step,
        ingredients: entity.ingredients.map((e) => InstructionIngredientHiveModel.fromEntity(e)).toList(),
        equipment: entity.equipment.map((e) => EquipmentHiveModel.fromEntity(e)).toList(),
      );
}

@HiveType(typeId: 4)
class EquipmentHiveModel {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String? name;

  @HiveField(2)
  final String? image;

  EquipmentHiveModel({
    this.id,
    this.name,
    this.image,
  });

  EquipmentEntity toEntity() => EquipmentEntity(
        id: id ?? 0,
        name: name ?? '',
        image: image ?? '',
      );

  factory EquipmentHiveModel.fromEntity(EquipmentEntity entity) => EquipmentHiveModel(
        id: entity.id,
        name: entity.name,
        image: entity.image,
      );
}

@HiveType(typeId: 5)
class InstructionIngredientHiveModel {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String? name;

  @HiveField(2)
  final String? image;

  InstructionIngredientHiveModel({
    this.id,
    this.name,
    this.image,
  });

  InstructionIngredientEntity toEntity() => InstructionIngredientEntity(
        id: id ?? 0,
        name: name ?? '',
        image: image ?? '',
        localizedName: '',
      );

  factory InstructionIngredientHiveModel.fromEntity(
          InstructionIngredientEntity entity) =>
      InstructionIngredientHiveModel(
        id: entity.id,
        name: entity.name,
        image: entity.image,
      );
}
