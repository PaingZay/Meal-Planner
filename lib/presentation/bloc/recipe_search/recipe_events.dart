sealed class RecipesEvent {
}

final class LoadRecipes extends RecipesEvent {}

final class AddIngredient extends RecipesEvent {
  final String ingredient;
  AddIngredient(this.ingredient);
}

final class RemoveIngredient extends RecipesEvent {
  final String ingredient;
  RemoveIngredient(this.ingredient);
}