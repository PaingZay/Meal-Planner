part of 'recipe_details_bloc.dart';

sealed class RecipeDetailsEvent {}

final class LoadInstructions extends RecipeDetailsEvent {
  final int recipeId;
  LoadInstructions(this.recipeId);
}