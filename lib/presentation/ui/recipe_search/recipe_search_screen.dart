import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_planner/config/dependency_container.dart';
import 'package:meal_planner/config/router.dart';
import 'package:meal_planner/core/utils/extensions/bloc_extensions.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/presentation/bloc/recipe_search/recipe_bloc.dart';
import 'package:meal_planner/presentation/bloc/recipe_search/recipe_events.dart';
import 'package:meal_planner/presentation/bloc/recipe_search/recipe_states.dart';
import 'package:meal_planner/presentation/cubit/favourites_cubit.dart';
import 'package:shimmer/shimmer.dart';

part 'widgets/recipe_grid.dart';
part 'widgets/recipe_grid_shimmer.dart';

class RecipeSearchScreen extends StatefulWidget {
  const RecipeSearchScreen({super.key});

  @override
  State<RecipeSearchScreen> createState() => _RecipeSearchScreenState();
}

class _RecipeSearchScreenState extends State<RecipeSearchScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        backgroundColor: Colors.black,
        title: Row(
          children: [
            InkWell(
              onTap: () => Navigator.pop(context),
              child: const Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
                size: 25,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
        child: IngredientInput(),
      ),
    );
  }
}

class IngredientInput extends StatefulWidget {
  const IngredientInput({super.key});

  @override
  State<IngredientInput> createState() => _IngredientInputState();
}

class _IngredientInputState extends State<IngredientInput> {
  final TextEditingController _ingredientController = TextEditingController();

  @override
  void dispose() {
    _ingredientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            "Find Recipes",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.brown[700],
            ),
          ),
        ),
        Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: Colors.orange[50],
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: BlocBuilder<RecipesBloc, RecipesState>(
              buildWhen: (previous, current) {
                return current is IngredientAdded ||
                    current is IngredientRemoved;
              },
              builder: (context, state) {
                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ...context.getRecipesBloc.selectedIngredients.map((
                      ingredient,
                    ) {
                      return Chip(
                        avatar: const Icon(
                          Icons.restaurant_menu,
                          size: 18,
                          color: Colors.white,
                        ),
                        label: Text(
                          ingredient,
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.orangeAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        onDeleted: () {
                          context.getRecipesBloc.add(
                            RemoveIngredient(ingredient),
                          );
                        },
                      );
                    }),
                    TextFormField(
                      controller: _ingredientController,
                      onFieldSubmitted: (value) {
                        if (value.isNotEmpty) {
                          context.getRecipesBloc.add(AddIngredient(value));
                          _ingredientController.clear();
                        }
                      },
                      decoration: InputDecoration(
                        hintText: "Add an ingredient...",
                        hintStyle: TextStyle(color: Colors.brown[400]),
                        filled: true,
                        fillColor: Colors.orange[50],
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        prefixIcon: const Icon(
                          Icons.add,
                          color: Colors.deepOrange,
                        ),
                      ),
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 24),

        BlocBuilder<RecipesBloc, RecipesState>(
          buildWhen: (previous, current) {
            return current is IngredientAdded || current is IngredientRemoved;
          },
          builder: (context, state) {
            final color = context.getRecipesBloc.selectedIngredients.isEmpty
                ? Colors.grey
                : Colors.deepOrange;
            return SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 4,
                ),
                onPressed: () {
                  context.getRecipesBloc.add(LoadRecipes());
                },
                icon: const Icon(Icons.search, size: 22),
                label: const Text(
                  "Find Recipes",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            );
          },
        ),

        BlocBuilder<RecipesBloc, RecipesState>(
          buildWhen: (previous, current) =>
              current is RecipesLoaded ||
              current is RecipesLoading ||
              current is RecipesFailed,
          builder: (context, state) {
            if (state is RecipesLoading) {
              return Expanded(child: _RecipesGridShimmer(8));
            } else if (state is RecipesLoaded) {
              final recipes = context.getRecipesBloc.recipes;
              return Expanded(child: _RecipesGrid(recipes: recipes));
            } else if (state is RecipesFailed) {
              return Center(
                child: Text(
                  state.error.message ?? 'Failed to load recipes',
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                ),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }
}