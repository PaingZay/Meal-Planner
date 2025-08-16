part of 'recipe_detail_screen.dart';

class IngredientsSection extends StatelessWidget {
  const IngredientsSection({super.key, required this.recipe});

  final RecipeEntity recipe;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
      "Ingredients",
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.brown,
      ),
    ),
        const SizedBox(height: 12),

        if (recipe.usedIngredients.isNotEmpty)
          _buildIngredientChips(
            "Used",
            recipe.usedIngredients,
            Colors.green[50]!,
          ),

        if (recipe.missedIngredients.isNotEmpty)
          _buildIngredientChips(
            "Missed",
            recipe.missedIngredients,
            Colors.red[50]!,
          ),

        if (recipe.unusedIngredients.isNotEmpty)
          _buildIngredientChips(
            "Unused",
            recipe.unusedIngredients,
            Colors.orange[50]!,
          ),
      ],
    );
  }

  Widget _buildIngredientChips(
    String title,
    List<IngredientEntity> items,
    Color bgColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: items
              .map(
                (ing) => Chip(
                  backgroundColor: bgColor,
                  avatar: ing.image.isNotEmpty
                      ? CircleAvatar(backgroundImage: NetworkImage(ing.image))
                      : null,
                  label: Text("${ing.amount} ${ing.unit} ${ing.name}"),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}