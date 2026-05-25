abstract class LoginState {}

/// 1. 初始状态（按钮可点击，输入框为空）
class LoginInitial extends LoginState {}

/// 2. 正在登录状态（界面弹 Loading 框或者按钮变成转圈圈）
class LoginLoading extends LoginState {}

/// 3. 登录成功状态（携带返回的用户信息或 Token）
class LoginSuccess extends LoginState {
  final String token;
  final String username;
  LoginSuccess({required this.token, required this.username});
}

/// 4. 登录失败状态（携带错误提示信息）
class LoginFailure extends LoginState {
  final String errorMessage;
  LoginFailure(this.errorMessage);
}