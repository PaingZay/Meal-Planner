import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meal_planner/core/data/model/error_model.dart';
import 'package:meal_planner/domain/entities/recipe_details/recipe_instruction_entity.dart';
import 'package:meal_planner/domain/usecases/recipe_details_usecase.dart';

part 'recipe_details_events.dart';
part 'recipe_details_states.dart';

class RecipeDetailsBloc extends Bloc<RecipeDetailsEvent, RecipeDetailsState> {
  RecipeDetailsBloc(this._usecase) : super(RecipeDetailsInitial()) {
    on<LoadInstructions>(_onLoadInstructions);
  }

  final RecipeDetailsUsecase _usecase;

  Future<void> _onLoadInstructions(
    LoadInstructions event,
    Emitter<RecipeDetailsState> emit,
  ) async {
    emit(InstructionsLoading());
    try {
      final result = await _usecase.getInstructionByRecipeId(
        recipeId: event.recipeId,
        stepBreakdown: true,
      );
      result.fold(
          (error) => emit(InstructionsFailed(error)),
          (data) {
            if(data == null) return emit(InstructionsFailed(ErrorModel(message: 'There is no available instruction')));
            emit(InstructionsLoaded(data));
          },
        );
    } catch (e) {
      emit(InstructionsFailed(ErrorModel.somethingWentWrong()));
    }
  }
}