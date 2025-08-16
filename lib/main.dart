import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:meal_planner/config/dependency_container.dart';
import 'package:meal_planner/config/router.dart';
import 'package:meal_planner/core/hive_constants.dart';
import 'package:meal_planner/data/models/meal_planner/meal_plan_hive_model.dart';
import 'package:meal_planner/data/models/recipe/recipe_hive_model.dart';
import 'package:meal_planner/presentation/ui/recipe_search/recipe_search_screen.dart';
import 'package:path_provider/path_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  setupDependencies();
  var directory = await getApplicationDocumentsDirectory();
  Hive.init(directory.path);

  Hive.registerAdapter(RecipeHiveModelAdapter());
  Hive.registerAdapter(IngredientHiveModelAdapter());
  Hive.registerAdapter(RecipeInstructionHiveModelAdapter());
  Hive.registerAdapter(MealPlanHiveModelAdapter());

  // if (await Hive.boxExists(HiveConstants.mealPlan)) {
  //   await Hive.deleteBoxFromDisk(HiveConstants.mealPlan);
  // }
  // if (await Hive.boxExists(HiveConstants.recipes)) {
  //   await Hive.deleteBoxFromDisk(HiveConstants.recipes);
  // }

  await Hive.openBox<RecipeHiveModel>(HiveConstants.recipes);
  await Hive.openBox<MealPlanHiveModel>(HiveConstants.mealPlan);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: Routes.homeEntry,
      onGenerateRoute: RouteGenerator.getRoute,
      title: 'Meal Planner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const RecipeSearchScreen()
    );
  }
}
