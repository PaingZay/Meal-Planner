import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_planner/core/utils/extensions/bloc_extensions.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/domain/entities/recipe_details/recipe_instruction_entity.dart';
import 'package:meal_planner/presentation/bloc/recipe_details/recipe_details_bloc.dart';

part 'recipe_detail_header.dart';
part 'ingredients_section.dart';

class RecipeDetailScreen extends StatefulWidget {
  final RecipeEntity recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.getRecipeDetailsBloc.add(LoadInstructions(widget.recipe.id));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _RecipeDetailHeader(recipe: widget.recipe),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IngredientsSection(recipe: widget.recipe),
                  const SizedBox(height: 24),
                  _buildInstructionsSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildInstructionsSection() {
    return BlocBuilder<RecipeDetailsBloc, RecipeDetailsState>(
      buildWhen: (previous, current) =>
          current is InstructionsLoaded || current is InstructionsFailed,
      builder: (context, state) {
        switch (state) {
          case InstructionsFailed():
            return Center(child: Text("Couldn't load instructions"));
          case InstructionsLoaded():
            final instruction = state.instruction;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Instructions",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown,
                  ),
                ),
                const SizedBox(height: 12),
                if (instruction.steps.isEmpty)
                  const Text(
                    "No instructions available",
                    style: TextStyle(color: Colors.grey),
                  ),
                ...instruction.steps.map((step) => _stepTile(step)),
              ],
            );
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _stepTile(StepEntity step) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: ExpansionTile(
        leading: CircleAvatar(
          radius: 16,
          backgroundColor: Colors.brown[100],
          child: Text(
            step.number.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.brown,
            ),
          ),
        ),
        title: Text(
          step.step,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(step.step, style: const TextStyle(fontSize: 15)),
          ),
          if (step.ingredients.isNotEmpty) ...[
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(
                "Ingredients:",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                children: step.ingredients
                    .map(
                      (i) => Chip(
                        avatar: i.image.isNotEmpty
                            ? CircleAvatar(
                                backgroundImage: NetworkImage(i.image),
                              )
                            : null,
                        label: Text(i.name),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
          if (step.equipment.isNotEmpty) ...[
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(
                "Equipment:",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                children: step.equipment
                    .map(
                      (e) => Chip(
                        avatar: e.image.isNotEmpty
                            ? CircleAvatar(
                                backgroundImage: NetworkImage(e.image),
                              )
                            : null,
                        label: Text(e.name),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
