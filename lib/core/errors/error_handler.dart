import 'package:dio/dio.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/core/errors/failure.dart';

class ErrorHandler {
  ErrorHandler._();

  static Failure handle(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    } else if (error is ServerException) {
      return ServerFailure(error.message, statusCode: error.statusCode);
    } else if (error is CacheException) {
      return CacheFailure(error.message);
    } else if (error is UnauthorizedException) {
      return UnauthorizedFailure(error.message);
    } else if (error is NetworkException) {
      return NetworkFailure(error.message);
    } else if (error is FormatException) {
      return const UnknownFailure('Invalid data format received');
    } else {
      return UnknownFailure(error.toString().replaceAll("Exception: ", ""));
    }
  }

  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const NetworkFailure(
          'Connection error, please check your internet connection',
        );
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;
        final message = _extractErrorMessage(responseData);

        if (statusCode == 401) {
          return UnauthorizedFailure(message);
        }

        return ServerFailure(message, statusCode: statusCode);

      case DioExceptionType.cancel:
        return const UnknownFailure("Request was cancelled");

      default:
        return const UnknownFailure('Something went wrong, please try again');
    }
  }

  static String _extractErrorMessage(dynamic responseData) {
    const fallbackMessage = "Server error, please try again later";

    if (responseData is! Map<String, dynamic>) {
      return fallbackMessage;
    }
    final errors = responseData['errors'];
    if (errors is Map<String, dynamic> && errors['msg'] != null) {
      return errors['msg'].toString();
    }
    if (errors is List && errors.isNotEmpty) {
      final firstError = errors.first;
      if (firstError is Map<String, dynamic> && firstError['msg'] != null) {
        return firstError['msg'].toString();
      }
      if (firstError is String) {
        return firstError;
      }
    }

    final message = responseData['message'] ?? responseData['error'];
    if (message != null && message.toString().toLowerCase() != 'fail') {
      return message.toString();
    }

    return fallbackMessage;
  }
}
