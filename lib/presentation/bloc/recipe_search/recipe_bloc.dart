import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_planner/core/data/model/error_model.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/domain/usecases/recipes_usecase.dart';
import 'package:meal_planner/presentation/bloc/recipe_search/recipe_events.dart';
import 'package:meal_planner/presentation/bloc/recipe_search/recipe_states.dart';

class RecipesBloc extends Bloc<RecipesEvent, RecipesState> {
  RecipesBloc(this._usecase) : super(RecipesInitial()) {
    on<LoadRecipes>(_onLoadRecipes);
    on<AddIngredient>(_onAddIngredient);
    on<RemoveIngredient>(_onRemoveIngredient);
  }

  final RecipesUsecase _usecase;
  final List<String> _selectedIngredients = [];
  List<RecipeEntity?> _recipes = [];

  List<String> get selectedIngredients => _selectedIngredients;
  List<RecipeEntity?> get recipes => _recipes;

  Future<void> _onLoadRecipes(
    LoadRecipes event,
    Emitter<RecipesState> emit,
  ) async {
    emit(RecipesLoading());
    try {
      final result = await _usecase.getRecipesByIngredients(
        ingredients: _selectedIngredients.join(','),
        number: 10,
      );
      result.fold(
          (error) => emit(RecipesFailed(error)),
          (data) {
            _recipes = data ?? [];
            return emit(RecipesLoaded());
          },
        );
    } catch (e) {
      emit(RecipesFailed(ErrorModel.somethingWentWrong()));
    }
  }

  void _onAddIngredient(
    AddIngredient event,
    Emitter<RecipesState> emit
  ) async{
    if (!_selectedIngredients.contains(event.ingredient)) {
      _selectedIngredients.add(event.ingredient);
      return emit(IngredientAdded());
    }
  }

  void _onRemoveIngredient(
    RemoveIngredient event,
    Emitter<RecipesState> emit
  ) {
    _selectedIngredients.remove(event.ingredient);
    return emit(IngredientRemoved());
  }
}