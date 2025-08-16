import 'package:hive/hive.dart';
import 'package:meal_planner/domain/entities/meal_planner/meal_plan.dart';

part 'meal_plan_hive_model.g.dart';

@HiveType(typeId: 7)
class MealPlanHiveModel extends HiveObject {
  @HiveField(0)
  final Map<String, int?> weekPlan;

  MealPlanHiveModel({required this.weekPlan});

  MealPlanHiveModel copyWith({Map<String, int?>? weekPlan}) {
    return MealPlanHiveModel(
      weekPlan: weekPlan ?? this.weekPlan,
    );
  }

  MealPlan toEntity() {
    return MealPlan(
      weekPlan: weekPlan,
    );
  }

  static MealPlanHiveModel fromEntity(MealPlan entity) {
    return MealPlanHiveModel(
      weekPlan: entity.weekPlan,
    );
  }
}
