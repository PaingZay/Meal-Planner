// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RecipeHiveModelAdapter extends TypeAdapter<RecipeHiveModel> {
  @override
  final int typeId = 0;

  @override
  RecipeHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RecipeHiveModel(
      id: fields[0] as int?,
      title: fields[1] as String?,
      image: fields[2] as String?,
      usedIngredientCount: fields[3] as int?,
      missedIngredientCount: fields[4] as int?,
      usedIngredients: (fields[5] as List?)?.cast<IngredientHiveModel>(),
      missedIngredients: (fields[6] as List?)?.cast<IngredientHiveModel>(),
      unusedIngredients: (fields[7] as List?)?.cast<IngredientHiveModel>(),
      likes: fields[8] as int?,
      instructions: (fields[9] as List?)?.cast<RecipeInstructionHiveModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, RecipeHiveModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.image)
      ..writeByte(3)
      ..write(obj.usedIngredientCount)
      ..writeByte(4)
      ..write(obj.missedIngredientCount)
      ..writeByte(5)
      ..write(obj.usedIngredients)
      ..writeByte(6)
      ..write(obj.missedIngredients)
      ..writeByte(7)
      ..write(obj.unusedIngredients)
      ..writeByte(8)
      ..write(obj.likes)
      ..writeByte(9)
      ..write(obj.instructions);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecipeHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class IngredientHiveModelAdapter extends TypeAdapter<IngredientHiveModel> {
  @override
  final int typeId = 1;

  @override
  IngredientHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return IngredientHiveModel(
      id: fields[0] as int?,
      name: fields[1] as String?,
      amount: fields[2] as double?,
      unit: fields[3] as String?,
      original: fields[4] as String?,
      image: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, IngredientHiveModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.amount)
      ..writeByte(3)
      ..write(obj.unit)
      ..writeByte(4)
      ..write(obj.original)
      ..writeByte(5)
      ..write(obj.image);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IngredientHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class RecipeInstructionHiveModelAdapter
    extends TypeAdapter<RecipeInstructionHiveModel> {
  @override
  final int typeId = 2;

  @override
  RecipeInstructionHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RecipeInstructionHiveModel(
      recipeId: fields[0] as int,
      name: fields[1] as String?,
      steps: (fields[2] as List?)?.cast<StepHiveModel?>(),
    );
  }

  @override
  void write(BinaryWriter writer, RecipeInstructionHiveModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.recipeId)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.steps);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecipeInstructionHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StepHiveModelAdapter extends TypeAdapter<StepHiveModel> {
  @override
  final int typeId = 3;

  @override
  StepHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StepHiveModel(
      number: fields[0] as int?,
      step: fields[1] as String?,
      ingredients: (fields[2] as List?)?.cast<InstructionIngredientHiveModel>(),
      equipment: (fields[3] as List?)?.cast<EquipmentHiveModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, StepHiveModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.number)
      ..writeByte(1)
      ..write(obj.step)
      ..writeByte(2)
      ..write(obj.ingredients)
      ..writeByte(3)
      ..write(obj.equipment);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StepHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class EquipmentHiveModelAdapter extends TypeAdapter<EquipmentHiveModel> {
  @override
  final int typeId = 4;

  @override
  EquipmentHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return EquipmentHiveModel(
      id: fields[0] as int?,
      name: fields[1] as String?,
      image: fields[2] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, EquipmentHiveModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.image);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EquipmentHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class InstructionIngredientHiveModelAdapter
    extends TypeAdapter<InstructionIngredientHiveModel> {
  @override
  final int typeId = 5;

  @override
  InstructionIngredientHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InstructionIngredientHiveModel(
      id: fields[0] as int?,
      name: fields[1] as String?,
      image: fields[2] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, InstructionIngredientHiveModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.image);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InstructionIngredientHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
