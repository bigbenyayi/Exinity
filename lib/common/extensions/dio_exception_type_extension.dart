import 'package:dio/dio.dart';

extension DioExceptionTypeExtension on DioExceptionType {
  String get userFriendlyErrorMessage {
    switch (this) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout: The server is taking too long to respond. Please try again later.';
      case DioExceptionType.sendTimeout:
        return 'Send timeout: Unable to send your request. Please check your internet connection and try again.';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout: The server is taking too long to respond. Please try again shortly.';
      case DioExceptionType.badCertificate:
        return 'Security issue: There is an issue with the server’s security certificate. Please ensure the server is trusted.';
      case DioExceptionType.badResponse:
        return 'Bad response: The server sent an invalid or unexpected response. Please try again later.';
      case DioExceptionType.cancel:
        return 'Request cancelled: Your request was cancelled. Please try again if this was a mistake.';
      case DioExceptionType.connectionError:
        return 'Connection error: There was an issue connecting to the server. Please check your internet connection.';
      case DioExceptionType.unknown:
        return 'Unknown error: An unexpected error occurred. Please try again later or contact support if the problem persists.';
    }
  }
}