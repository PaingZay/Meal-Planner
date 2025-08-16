// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_plan_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MealPlanHiveModelAdapter extends TypeAdapter<MealPlanHiveModel> {
  @override
  final int typeId = 7;

  @override
  MealPlanHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MealPlanHiveModel(
      weekPlan: (fields[0] as Map).cast<String, int?>(),
    );
  }

  @override
  void write(BinaryWriter writer, MealPlanHiveModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.weekPlan);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MealPlanHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
