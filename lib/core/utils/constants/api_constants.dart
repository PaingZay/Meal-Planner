class ApiConstants {
  static const String searchRecipesByIngredient = '/recipes/findByIngredients?';
  static String getAnalyzedRecipeInstructions(int recipeId) => '/recipes/$recipeId/analyzedInstructions?stepBreakdown=true';
}