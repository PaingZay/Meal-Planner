import 'package:get_it/get_it.dart';
import 'package:meal_planner/data/datasources/local_datasource/hive_local_datasource.dart';
import 'package:meal_planner/data/datasources/local_datasource/local_datasource.dart';
import 'package:meal_planner/data/datasources/remote_data_service.dart';
import 'package:meal_planner/data/datasources/remote_data_source.dart';
import 'package:meal_planner/data/repository_impl.dart';
import 'package:meal_planner/domain/usecases/meal_planner_usecase.dart';
import 'package:meal_planner/domain/usecases/recipe_details_usecase.dart';
import 'package:meal_planner/domain/usecases/recipes_usecase.dart';
import 'package:meal_planner/domain/repository.dart';
import 'package:meal_planner/presentation/bloc/home_entry/home_entry_bloc.dart';
import 'package:meal_planner/presentation/bloc/meal_planner/meal_planner_bloc.dart';
import 'package:meal_planner/presentation/bloc/recipe_details/recipe_details_bloc.dart';
import 'package:meal_planner/presentation/bloc/recipe_search/recipe_bloc.dart';
import 'package:meal_planner/presentation/cubit/favourites_cubit.dart';

final GetIt getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<RemoteDataSource>(() => RemoteDataService());
  getIt.registerLazySingleton<LocalDataSource>(() => HiveLocalDataSource());

  getIt.registerLazySingleton<Repository>(
    () => RepositoryImpl(
      remote: getIt<RemoteDataSource>(),
      local: getIt<LocalDataSource>(),
    ),
  );
  getIt.registerFactory<RecipesBloc>(
    () => RecipesBloc(RecipesUsecase(repo: getIt<Repository>())),
  );
  getIt.registerFactory<FavouritesCubit>(
    () => FavouritesCubit(RecipesUsecase(repo: getIt<Repository>())),
  );
  getIt.registerFactory<RecipeDetailsBloc>(
   () => RecipeDetailsBloc(RecipeDetailsUsecase(repo: getIt<Repository>())),
  );
  getIt.registerFactory<HomeEntryBloc>(() => HomeEntryBloc());
  getIt.registerFactory<MealPlannerBloc>(
    () => MealPlannerBloc(
      MealPlannerUsecase(repo: getIt<Repository>()),
    ),
  );
}
