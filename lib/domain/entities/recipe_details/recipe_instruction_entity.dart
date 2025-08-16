class RecipeInstructionEntity {
  final int recipeId;
  final String name;
  final List<StepEntity> steps;

  const RecipeInstructionEntity({
    required this.recipeId,
    required this.name,
    required this.steps,
  });
}

class StepEntity {
  final int number;
  final String step;
  final List<InstructionIngredientEntity> ingredients;
  final List<EquipmentEntity> equipment;

  const StepEntity({
    this.number = 0,
    this.step = '',
    this.ingredients = const [],
    this.equipment = const [],
  });
}

class InstructionIngredientEntity {
  final int id;
  final String name;
  final String localizedName;
  final String image;

  InstructionIngredientEntity({
    required this.id,
    required this.name,
    required this.localizedName,
    String? image,
  }) : image = (image != null && Uri.tryParse(image)?.hasAbsolutePath == true)
            ? image
            : '';
}

class EquipmentEntity {
  final int id;
  final String name;
  final String image;

  EquipmentEntity({
    required this.id,
    this.name = '',
    String? image,
  }) : image = (image != null && Uri.tryParse(image)?.hasAbsolutePath == true)
            ? image
            : '';
}

