/// lib/core/network/interceptors/mock_interceptor.dart
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

class MockInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // 如果你的请求路径包含 '/api/mock/', 就拦截并返回本地 JSON
    if (options.path.contains('/api/mock/')) {
      final fileName = options.path.split('/').last; // 比如 'user_profile'
      // 读取本地的 assets/mock/user_profile.json
      final jsonString = await rootBundle.loadString('assets/mock/$fileName.json');
      
      // 直接模拟一个 200 的成功响应返回给上层
      return handler.resolve(Response(
        requestOptions: options,
        data: jsonString,
        statusCode: 200,
      ));
    }
    super.onRequest(options, handler);
  }
}