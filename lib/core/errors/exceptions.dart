import 'package:dio/dio.dart';
import 'package:galaxy_emms_mobile/core/common/helper/is_arabic_fun.dart';
import 'package:galaxy_emms_mobile/core/errors/failure.dart';

class ServerFailure extends Failure {
  ServerFailure(super.message);

  factory ServerFailure.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(
          isArabicFun()
              ? 'انتهت مهلة الاتصال بالخادم'
              : 'Connection timeout with the API server',
        );
      case DioExceptionType.sendTimeout:
        return ServerFailure(
          isArabicFun()
              ? 'انتهت مهلة إرسال الطلب إلى الخادم'
              : 'Send timeout with the API server',
        );
      case DioExceptionType.receiveTimeout:
        return ServerFailure(
          isArabicFun()
              ? 'انتهت مهلة انتظار استجابة الخادم'
              : 'Receive timeout with the API server',
        );
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          error.response?.statusCode ?? 0,
          error.response?.data,
        );
      case DioExceptionType.cancel:
        return ServerFailure(
          isArabicFun() ? 'تم إلغاء الطلب' : 'The request was cancelled',
        );
      case DioExceptionType.badCertificate:
        return ServerFailure(
          isArabicFun()
              ? 'تعذر التحقق من شهادة الخادم'
              : 'The server certificate could not be verified',
        );
      case DioExceptionType.connectionError:
        return ServerFailure(
          isArabicFun()
              ? 'تعذر الاتصال بالخادم'
              : 'Could not connect to the API server',
        );
      case DioExceptionType.unknown:
        final description = '${error.message} ${error.error}';
        if (description.contains('SocketException')) {
          return ServerFailure(
            isArabicFun()
                ? 'لا يوجد اتصال بالإنترنت'
                : 'No internet connection',
          );
        }
        return ServerFailure(
          isArabicFun()
              ? 'حدث خطأ غير متوقع، يرجى المحاولة لاحقًا'
              : 'Unexpected error, please try again later',
        );
      case DioExceptionType.transformTimeout:
        return ServerFailure(
          isArabicFun()
              ? 'استغرقت معالجة استجابة الخادم وقتًا طويلًا'
              : 'The server response took too long to process',
        );
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    final serverMessage = _messageFromResponse(response);
    if (serverMessage != null && serverMessage.isNotEmpty) {
      return ServerFailure(serverMessage);
    }

    if (statusCode == 400 ||
        statusCode == 401 ||
        statusCode == 403 ||
        statusCode == 409) {
      return ServerFailure(
        isArabicFun()
            ? 'تعذر تنفيذ الطلب، يرجى التحقق والمحاولة مرة أخرى'
            : 'The request could not be completed. Please check and try again',
      );
    }
    if (statusCode == 404) {
      return ServerFailure(
        isArabicFun()
            ? 'نقطة الاتصال المطلوبة غير موجودة'
            : 'The requested endpoint was not found',
      );
    }
    if (statusCode >= 500) {
      return ServerFailure(
        isArabicFun()
            ? 'حدث خطأ داخلي في الخادم، يرجى المحاولة لاحقًا'
            : 'Internal server error, please try again later',
      );
    }
    return ServerFailure(
      isArabicFun()
          ? 'حدث خطأ غير متوقع، يرجى المحاولة لاحقًا'
          : 'Unexpected error, please try again later',
    );
  }

  static String? _messageFromResponse(dynamic response) {
    if (response is! Map) return null;

    final preferredKey = isArabicFun() ? 'messageAr' : 'messageEn';
    final fallbackKey = isArabicFun() ? 'messageEn' : 'messageAr';
    final preferred = response[preferredKey]?.toString();
    if (preferred != null && preferred.isNotEmpty) return preferred;

    final fallback = response[fallbackKey]?.toString();
    if (fallback != null && fallback.isNotEmpty) return fallback;

    final message = response['message']?.toString();
    if (message != null && message.isNotEmpty) return message;

    final error = response['error'];
    return error is Map ? error['message']?.toString() : null;
  }

  @override
  String toString() => isArabicFun() ? 'خطأ: $message' : 'Error: $message';
}
