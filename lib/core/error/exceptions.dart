import 'package:dio/dio.dart';

/// 1. 全局统一异常基类
abstract class AppException implements Exception {
  final String message;
  final int? code;

  AppException(this.message, [this.code]);

  @override
  String toString() => 'AppException: [$code] $message';
}

/// 2. 网络相关异常（连接超时、404、500等）
class NetworkException extends AppException {
  NetworkException(String message, [int? code]) : super(message, code);

  /// 将 DioError/DioException 转换为我们自定义的 NetworkException
  factory NetworkException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return NetworkException('连接服务器超时，请稍后再试', 408);
      case DioExceptionType.sendTimeout:
        return NetworkException('请求发送超时，请检查网络', 408);
      case DioExceptionType.receiveTimeout:
        return NetworkException('服务器响应超时', 408);
      case DioExceptionType.badResponse:
        // 服务器有响应，但状态码不对（如 404, 500）
        final statusCode = error.response?.statusCode;
        switch (statusCode) {
          case 400:
            return NetworkException('请求参数错误', statusCode);
          case 401:
            return NetworkException('登录已过期，请重新登录', statusCode);
          case 403:
            return NetworkException('服务器拒绝访问', statusCode);
          case 404:
            return NetworkException('请求的资源不存在', statusCode);
          case 500:
            return NetworkException('服务器内部错误，请稍后再试', statusCode);
          default:
            return NetworkException('服务器异常 ($statusCode)', statusCode);
        }
      case DioExceptionType.cancel:
        return NetworkException('请求已被取消', -1);
      case DioExceptionType.connectionError:
        return NetworkException('网络连接失败，请检查网络设置', -2);
      case DioExceptionType.unknown:
      default:
        if (error.message != null && error.message!.contains('SocketException')) {
          return NetworkException('网络未连接，请检查您的网络', -2);
        }
        return NetworkException('未知错误，请稍后再试', -3);
    }
  }
}

/// 3. 业务逻辑异常（接口通了，但后端返回 code 错误，比如密码错误、余额不足）
class BusinessException extends AppException {
  BusinessException(String message, [int? code]) : super(message, code);
}

/// 4. 缓存/本地存储异常（可选）
class CacheException extends AppException {
  CacheException(String message) : super(message);
}