import 'package:dio/dio.dart';

class ErrorModel {
  final int? statusCode;
  final String? message;
  ErrorModel({this.message, this.statusCode});
  Map<String, dynamic> toJson() {
    return {'status_code': statusCode, 'message': message};
  }

  factory ErrorModel.somethingWentWrong() =>
      ErrorModel(statusCode: -1, message: 'Something went wrong');

 factory ErrorModel.dio(DioException e) {
  final data = e.response?.data;
  final statusCode = e.response?.statusCode ?? -1;

  String? extractedMessage;

  if (data is Map<String, dynamic>) {
    extractedMessage = data["message"];

    extractedMessage ??= data["errors"]?["message"];

    if (extractedMessage == null && data["errors"] is Map<String, dynamic>) {
      final errors = data["errors"] as Map<String, dynamic>;
      for (final value in errors.values) {
        if (value is List && value.isNotEmpty) {
          extractedMessage = value.first.toString();
          break;
        } else if (value is String) {
          extractedMessage = value;
          break;
        }
      }
    }

    extractedMessage ??= data["error"];
  }

  extractedMessage ??= 'Something went wrong';

  return ErrorModel(
    statusCode: statusCode,
    message: extractedMessage,
  );
}
}
