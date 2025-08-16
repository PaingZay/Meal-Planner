import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_planner/core/utils/extensions/bloc_extensions.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/presentation/bloc/meal_planner/meal_planner_bloc.dart';

class MealPlannerScreen extends StatefulWidget {
  const MealPlannerScreen({super.key});

  @override
  State<MealPlannerScreen> createState() => _MealPlannerScreenState();
}

class _MealPlannerScreenState extends State<MealPlannerScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.getMealPlannerBloc.add(LoadSavedRecipes());
      context.getMealPlannerBloc.add(LoadMealPlan());
    });
  }

  void _selectRecipe({
    required String day,
    required List<RecipeEntity?> recipes,
  }) async {
    final selectedRecipe = await showDialog<RecipeEntity>(
      context: context,
      builder: (_) => SimpleDialog(
        title: const Text("Select Recipe"),
        children: recipes
            .where((r) => r != null)
            .map(
              (r) => SimpleDialogOption(
                onPressed: () => Navigator.pop(context, r),
                child: Text(r!.title),
              ),
            )
            .toList(),
      ),
    );

    if (selectedRecipe != null && mounted) {
      context.getMealPlannerBloc.add(
        AddRecipeToMealSlot(day: day, recipeId: selectedRecipe.id),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MealPlannerBloc, MealPlannerState>(
      listenWhen: (previous, current) => 
          current is MealPlanSaved,
      listener: (context, state) {
        if (state is MealPlanSaved) {
          context.getMealPlannerBloc.add(LoadMealPlan());
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: BlocBuilder<MealPlannerBloc, MealPlannerState>(
              buildWhen: (previous, current) =>
                  current is MealPlannerLoading ||
                  current is MealPlannerError ||
                  current is MealPlanLoaded,
              builder: (context, state) {
                if (state is MealPlannerLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is MealPlannerError) {
                  return Center(child: Text("Error: ${state.message}"));
                } else if (state is MealPlanLoaded) {
                  final mealPlan = context.getMealPlannerBloc.mealPlan;
                  final savedRecipes = context.getMealPlannerBloc.savedRecipes;
        
                  return Column(
                    children: mealPlan.entries.map((entry) {
                      final day = entry.key;
                      final recipeId = entry.value;
        
                      final recipe = savedRecipes.firstWhere(
                        (r) => r?.id == recipeId,
                        orElse: () => RecipeEntity(id: -1, title: "No Recipe", image: ""),
                      );
        
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            day,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Card(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: ListTile(
                              leading: recipeId != null && recipe?.id != -1
                                  ? Image.network(
                                      recipe?.image ?? '',
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) =>
                                          const Icon(Icons.error),
                                    )
                                  : const Icon(Icons.add_box),
                              title: Text(recipe?.title ?? ''),
                              onTap: () => _selectRecipe(day: day, recipes: savedRecipes),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                      );
                    }).toList(),
                  );
                }
                return const Center(child: Text("No meal plan available"));
              },
            ),
          ),
        ),
      ),
    );
  }
}
