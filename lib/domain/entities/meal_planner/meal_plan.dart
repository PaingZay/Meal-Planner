class MealPlan {
  final Map<String, int?> weekPlan;

  MealPlan({required this.weekPlan});

  MealPlan copyWith({Map<String, int?>? weekPlan}) {
    return MealPlan(weekPlan: weekPlan ?? this.weekPlan);
  }
}
