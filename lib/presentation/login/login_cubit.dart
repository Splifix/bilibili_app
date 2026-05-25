import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'login_state.dart';
import '../../../core/error/exceptions.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  /// 模拟登录业务
  Future<void> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      emit(LoginFailure('账号或密码不能为空'));
      return;
    }

    // 1. 进入正在登录状态（让 UI 转圈圈）
    emit(LoginLoading());

    try {
      // 2. ⏳ 模拟网络延时 2 秒，体验 Loading 效果
      await Future.delayed(const Duration(seconds: 2));

      // 3. 🚀 读取我们刚才在 assets 放的 mock json
      // (未来有后端了，这里直接换成: final response = await _dioClient.post('/login', ...))
      final jsonString = await rootBundle.loadString('assets/mock/login_success.json');
      final Map<String, dynamic> responseData = json.decode(jsonString);

      // 4. 判断后端业务状态码
      if (responseData['code'] == 200) {
        final data = responseData['data'];
        // 登录成功，发射成功状态
        emit(LoginSuccess(
          token: data['token'],
          username: data['username'],
        ));
      } else {
        // 业务错误
        throw BusinessException(responseData['message'], responseData['code']);
      }

    } on AppException catch (e) {
      // 捕获我们在第一步定义的统一异常
      emit(LoginFailure(e.message));
    } catch (e) {
      // 未知异常
      emit(LoginFailure('系统开小差了，请稍后再试'));
    }
  }
}