import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:meal_planner/core/data/model/error_model.dart';
import 'package:meal_planner/core/hive_constants.dart';
import 'package:meal_planner/data/models/meal_planner/meal_plan_hive_model.dart';
import 'package:meal_planner/domain/entities/meal_planner/meal_plan.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/domain/usecases/meal_planner_usecase.dart';

part 'meal_planner_events.dart';
part 'meal_planner_states.dart';

class MealPlannerBloc extends Bloc<MealPlannerEvent, MealPlannerState> {
  MealPlannerBloc(this._usecase) : super(MealPlannerLoading()) {
    on<AddRecipeToMealSlot>(_onSavePlan);
    on<LoadSavedRecipes>(_onLoadSavedRecipes);
    on<LoadMealPlan>(_onLoadMealPlan);
    _init();
  }
  final MealPlannerUsecase _usecase;
  final List<RecipeEntity?> _savedRecipes = [];

  List<RecipeEntity?> get savedRecipes => _savedRecipes;

  final Map<String, int?> _mealPlan = {
    'Mon': null,
    'Tue': null,
    'Wed': null,
    'Thu': null,
    'Fri': null,
    'Sat': null,
    'Sun': null,
  };

  Map<String, int?> get mealPlan => _mealPlan;

  Future<void> _init() async {
    await _usecase.init();
  }

  Future<void> _onLoadSavedRecipes(
    LoadSavedRecipes event,
    Emitter<MealPlannerState> emit,
  ) async {
    emit(SavedRecipesLoading());
    final savedRecipes = _usecase.getFavourites();
    _savedRecipes.addAll(savedRecipes ?? []);
    emit(SavedRecipesLoaded(savedRecipes: savedRecipes ?? []));
  }

  Future<void> _onSavePlan(
  AddRecipeToMealSlot event,
  Emitter<MealPlannerState> emit,
) async {
  try {
    final mealPlanBox = Hive.box<MealPlanHiveModel>(HiveConstants.mealPlan);

    MealPlanHiveModel mealPlan = mealPlanBox.get(HiveConstants.mealPlan) ??
        MealPlanHiveModel(weekPlan: {
          'Mon': ?null,
          'Tue': ?null,
          'Wed': ?null,
          'Thu': ?null,
          'Fri': ?null,
          'Sat': ?null,
          'Sun': ?null,
        });

    final updatedWeekPlan = Map<String, int?>.from(mealPlan.weekPlan);
    updatedWeekPlan[event.day] = event.recipeId;

    final updatedMealPlan = mealPlan.copyWith(weekPlan: updatedWeekPlan);

    await mealPlanBox.put(HiveConstants.mealPlan, updatedMealPlan);

    emit(MealPlanSaved());
  } catch (e) {
    print(e);
  }
}


  Future<void> _onLoadMealPlan(
  LoadMealPlan event,
  Emitter<MealPlannerState> emit,
) async {
  emit(MealPlanLoading());

  final mealPlan = _usecase.getMealPlan();

    mealPlan?.weekPlan.forEach((key, value) {
      if (_mealPlan.containsKey(key)) {
        _mealPlan[key] = value;
      }
    });

    emit(MealPlanLoaded(mealPlan: mealPlan));
}
}