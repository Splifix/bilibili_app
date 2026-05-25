import 'package:dio/dio.dart';
import '../error/exceptions.dart';

class DioClient {
  // 单例模式
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;

  late final Dio _dio;

  DioClient._internal() {
    // 1. 基础配置
    final options = BaseOptions(
      baseUrl: 'https://api.example.com', // 💡 后面可以替换为你的环境配置
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      responseType: ResponseType.json,
    );

    _dio = Dio(options);

    // 2. 添加拦截器
    _dio.interceptors.addAll([
      _AuthInterceptor(),    // Token 拦截器
      _ErrorInterceptor(),   // ⚠️ 错误转换拦截器（核心）
      LogInterceptor(        // 自带的日志拦截器（开发阶段控制台打印）
        requestBody: true,
        responseBody: true,
      ),
    ]);
  }

  // 暴露 dio 实例供特殊情况使用
  Dio get dio => _dio;

  // 3. 封装通用的 GET 请求
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  // 4. 封装通用的 POST 请求
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }
}

/// 🔑 拦截器 1：自动携带 Token
class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // 💡 实际项目中，从本地存储（如 SharedPreferences）读取 token
    const String? token = "YOUR_SAVED_TOKEN"; 
    
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }
}

/// 🛑 拦截器 2：统一错误转换（将 DioException 包装为我们的 AppException）
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // 1. 使用我们在第一步写的 NetworkException.fromDioException 进行转换
    final appException = NetworkException.fromDioException(err);
    
    // 💡 可以在这里做全局的特殊状态码处理，比如 401 跳转登录页
    if (appException.code == 401) {
      // TODO: 发送全局事件或清空本地 Token，引导用户去登录
    }

    // 2. 将转换后的错误通过 DioException.copyWith 传给下一层
    // 这样在 Repository 层 try-catch 时，err.error 就是我们的 AppException
    final upgradedError = err.copyWith(error: appException);
    
    super.onError(upgradedError, handler);
  }
}