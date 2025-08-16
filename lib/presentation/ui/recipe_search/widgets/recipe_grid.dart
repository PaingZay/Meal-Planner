part of '../recipe_search_screen.dart';

class _RecipesGrid extends StatelessWidget {
  final List<RecipeEntity?> recipes;

  const _RecipesGrid({required this.recipes});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final recipe = recipes[index];
        if (recipe == null) return const SizedBox.shrink();

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: Colors.orange[50],
          elevation: 4,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Navigator.pushNamed(context, Routes.recipeDetails, arguments: recipe);
            },
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Flexible(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        child: Image.network(
                          recipe.image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              child: Text(
                                recipe.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.brown,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(
                                  Icons.restaurant_menu,
                                  size: 14,
                                  color: Colors.deepOrange,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "${recipe.usedIngredientCount} used",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.brown[400],
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.remove_circle_outline,
                                  size: 14,
                                  color: Colors.redAccent,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "${recipe.missedIngredientCount} missing",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.redAccent[200],
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Row(
                              children: [
                                const Icon(
                                  Icons.favorite,
                                  size: 14,
                                  color: Colors.pinkAccent,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "${recipe.likes} likes",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.pinkAccent,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: BlocProvider(
                    create: (_) => getIt<FavouritesCubit>(),
                    child: BlocBuilder<FavouritesCubit, List<RecipeEntity?>>(
                      builder: (context, favs) {
                        final isFav = favs.any((r) => r?.id == recipe.id);

                        return IconButton(
                          icon: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? Colors.red : Colors.white,
                          ),
                          iconSize: 24,
                          onPressed: () => context
                              .read<FavouritesCubit>()
                              .toggleFavourite(recipe),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}