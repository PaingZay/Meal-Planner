import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/domain/usecases/recipes_usecase.dart';

class FavouritesCubit extends Cubit<List<RecipeEntity?>> {
  final RecipesUsecase _usecase;

  FavouritesCubit(this._usecase) : super([]) {
    _init();
  }
  
  Future<void> _init() async {
    await _usecase.init();
  }

  void toggleFavourite(RecipeEntity recipe) {
    _usecase.toggleFavourite(recipe);
    final favRecipes = _usecase.getFavourites();
    emit(favRecipes ?? []);
  }

  bool isFavourite(int recipeId) {
    return _usecase.isFavourite(recipeId);
  }
}
