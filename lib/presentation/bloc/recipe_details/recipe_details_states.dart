part of 'recipe_details_bloc.dart';

sealed class RecipeDetailsState {}

final class RecipeDetailsInitial extends RecipeDetailsState {}

final class InstructionsLoading extends RecipeDetailsState {}

final class InstructionsLoaded extends RecipeDetailsState {
  RecipeInstructionEntity instruction;
  InstructionsLoaded(this.instruction);
}

final class InstructionsFailed extends RecipeDetailsState {
  ErrorModel error;
  InstructionsFailed(this.error);
}
