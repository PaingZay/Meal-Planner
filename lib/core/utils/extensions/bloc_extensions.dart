import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_planner/presentation/bloc/home_entry/home_entry_bloc.dart';
import 'package:meal_planner/presentation/bloc/meal_planner/meal_planner_bloc.dart';
import 'package:meal_planner/presentation/bloc/recipe_details/recipe_details_bloc.dart';
import 'package:meal_planner/presentation/bloc/recipe_search/recipe_bloc.dart';
import 'package:meal_planner/presentation/cubit/favourites_cubit.dart';

extension BlocExtensions on BuildContext {
  RecipesBloc get getRecipesBloc => read<RecipesBloc>();
  FavouritesCubit get getFavouritesCubit => read<FavouritesCubit>();
  RecipeDetailsBloc get getRecipeDetailsBloc => read<RecipeDetailsBloc>();
  HomeEntryBloc get getHomeEntryBloc => read<HomeEntryBloc>();
  MealPlannerBloc get getMealPlannerBloc => read<MealPlannerBloc>();
}