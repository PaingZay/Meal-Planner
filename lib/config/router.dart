import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_planner/config/dependency_container.dart';
import 'package:meal_planner/domain/entities/recipe/recipe_entity.dart';
import 'package:meal_planner/presentation/bloc/home_entry/home_entry_bloc.dart';
import 'package:meal_planner/presentation/bloc/recipe_details/recipe_details_bloc.dart';
import 'package:meal_planner/presentation/bloc/recipe_search/recipe_bloc.dart';
import 'package:meal_planner/presentation/ui/home/entry_home.dart';
import 'package:meal_planner/presentation/ui/recipe_details/recipe_detail_screen.dart';
import 'package:meal_planner/presentation/ui/recipe_search/recipe_search_screen.dart';

class Routes {
  static const recipeSearch = '/recipeSearch';
  static const recipeDetails = '/recipeDetails';
  static const homeEntry = "/homeEntry";
}

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings route) {
    switch (route.name) {
      case Routes.recipeSearch:
        return _animatedRoute(BlocProvider(
          create: (_) => getIt<RecipesBloc>(),
          child: const RecipeSearchScreen()));
      case Routes.recipeDetails:
        final recipe = route.arguments as RecipeEntity;
        return _animatedRoute(
          BlocProvider(
            create: (_) => getIt<RecipeDetailsBloc>(),
            child: RecipeDetailScreen(recipe: recipe))
        );
      case Routes.homeEntry:
        return _animatedRoute(
          BlocProvider(
            create: (_) => getIt<HomeEntryBloc>(),
            child: const HomeEntry(),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("404"))),
        );
    }
  }

  static PageRouteBuilder _animatedRoute(Widget screen) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => screen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const curve = Curves.easeInOut;
        var tween = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).chain(CurveTween(curve: curve));
        var fadeAnimation = animation.drive(tween);
        return FadeTransition(opacity: fadeAnimation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 800),
    );
  }
}
