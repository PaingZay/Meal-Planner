import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_planner/config/dependency_container.dart';
import 'package:meal_planner/core/utils/extensions/bloc_extensions.dart';
import 'package:meal_planner/presentation/bloc/home_entry/home_entry_bloc.dart';
import 'package:meal_planner/presentation/bloc/meal_planner/meal_planner_bloc.dart';
import 'package:meal_planner/presentation/bloc/recipe_search/recipe_bloc.dart';
import 'package:meal_planner/presentation/ui/meal_planner/meal_planner_screen.dart';
import 'package:meal_planner/presentation/ui/recipe_search/recipe_search_screen.dart';


class HomeEntry extends StatefulWidget {
  const HomeEntry({super.key});

  @override
  State<HomeEntry> createState() => _HomeEntryState();
}

class _HomeEntryState extends State<HomeEntry> {
  final _pages = [
    BlocProvider<RecipesBloc>(
      create: (_) => getIt<RecipesBloc>(),
      child: const RecipeSearchScreen(),
    ),
    BlocProvider<MealPlannerBloc>(
      create: (_) => getIt<MealPlannerBloc>(),
      child: MealPlannerScreen(),
    ),
  ];

  void onItemTapped(int index) {
    context.getHomeEntryBloc.add(TabChangedEvent(index));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeEntryBloc, HomeEntryState>(
      builder: (context, state) {
        final selectedIndex = context.getHomeEntryBloc.currentTabIndex;
        return Scaffold(
          body: IndexedStack(index: selectedIndex, children: _pages),
          bottomNavigationBar: Theme(
            data: Theme.of(
              context,
            ).copyWith(splashFactory: NoSplash.splashFactory),
            child: BottomNavigationBar(
              onTap: onItemTapped,
              type: BottomNavigationBarType.fixed,
              currentIndex: selectedIndex,
              selectedItemColor: Colors.red,
              selectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w600,
              ),
              unselectedItemColor: Colors.grey,
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w400,
              ),
              backgroundColor: Colors.white,
              items: [
                BottomNavigationBarItem(
                    icon: Icon(Icons.restaurant_menu, size: 30),
                  label: 'Recipes',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.calendar_today, size: 30),
                  label: 'Meal Plan',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
