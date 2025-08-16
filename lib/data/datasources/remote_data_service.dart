import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:meal_planner/core/utils/constants/api_constants.dart';
import 'package:meal_planner/data/datasources/remote_data_source.dart';
import 'package:meal_planner/data/models/recipe/recipe_model.dart';
import 'package:meal_planner/data/models/recipe_instruction/recipe_instruction_model.dart';

class RemoteDataService implements RemoteDataSource {
  RemoteDataService()
    : _baseUrl = 'https://api.spoonacular.com',
      _token = 'e9249f84d5cb462b814155b9a35604b0',
      _client =
          Dio(
              BaseOptions(
                receiveDataWhenStatusError: true,
                connectTimeout: const Duration(minutes: 1),
                receiveTimeout: const Duration(minutes: 1),
                sendTimeout: const Duration(minutes: 1),
              ),
            )
            ..interceptors.addAll([
              LogInterceptor(
                requestBody: kDebugMode ? true : false,
                responseBody: kDebugMode ? true : false,
                requestHeader: kDebugMode ? true : false,
              ),
              InterceptorsWrapper(
                onError: (DioException error, handler) {
                  if (error.response?.statusCode == 401) {
                  }
                  return handler.next(error);
                },
              ),
            ]);

  final Dio _client;
  final String _baseUrl;
  final String _token;

  Future<Response> _getAPI(
    String url, {
    Map<String, dynamic>? queryParam,
  }) async {
    final token = _token;

    final options = Options(
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    final response = await _client.get(
      url,
      options: options,
      queryParameters: queryParam,
    );
    // appLogger(endPoint: _url, resp: response.data);
    return response;
  }

  @override
  Future<List<RecipeModel>> getRecipesByIngredients({
    required String ingredients,
    int? number,
  }) async {
    try {
      final response = await _getAPI(
        '$_baseUrl${ApiConstants.searchRecipesByIngredient}',
        queryParam: {
          'number': number,
          'apiKey': _token,
          'ingredients': ingredients,
        },
      );
      return (response.data as List)
          .map((recipeJson) => RecipeModel.fromJson(recipeJson))
          .toList();
    } on DioException catch (_) {
      rethrow;
    }
  }

  @override
  Future<List<RecipeInstructionModel?>?> getInstructionByRecipeId({required int recipeId, required bool stepBreakdown}) async {
    try {
      final response = await _getAPI(
        '$_baseUrl${ApiConstants.getAnalyzedRecipeInstructions(recipeId)}',
        queryParam: {
          'apiKey': _token,
          'stepBreakdown': stepBreakdown,
        },
      );
      final ss = (response.data as List)
          .map((recipeJson) => RecipeInstructionModel.fromJson(recipeJson))
          .toList();
      return ss.isEmpty ? null : ss;
    } on DioException catch (_) {
      rethrow;
    }
  }
}
