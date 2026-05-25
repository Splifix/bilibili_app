import 'package:bilibi_app/presentation/common_widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart'; // 💡 引入路由

import '../../../core/utils/storage_util.dart';
// 💡 引入你的公共组件、存储和 Toast 工具（请根据你实际的相对路径调整 import）
import '../../../core/utils/toast_util.dart';
import 'login_cubit.dart';
import 'login_state.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: const LoginView(),
    );
  }
}

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  // 别忘了销毁控制器，释放内存
  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('登录'), centerTitle: true),
      // 🌟 BlocListener 依然保留，但内部逻辑变得极度清爽
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) async {
          if (state is LoginFailure) {
            // 使用封装好的 Toast，一句话搞定错误提示，背景自动变红
            ToastUtil.show(state.errorMessage, isError: true);
          }
          if (state is LoginSuccess) {
            // 1. 持久化保存 Token
            await StorageUtil.setToken(state.token);

            // 2. 提示登录成功
            ToastUtil.show('欢迎回来，${state.username}!');

            // 3. 🚀 飞向首页
            if (context.mounted) {
              context.go('/home');
            }
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 这里的 TextField 会自动读取你在 AppTheme 里配好的圆角、边框和背景色
              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: '账号',
                  hintText: '请输入账号',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: '密码',
                  hintText: '请输入密码',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 32),

              // 🌟 重点：因为 PrimaryButton 内部自己处理了 Loading 状态
              // 我们不需要再用 BlocBuilder 去返还不同的组件了，直接用 BlocBuilder 包裹它传参即可！
              BlocBuilder<LoginCubit, LoginState>(
                builder: (context, state) {
                  return PrimaryButton(
                    text: '登 录',
                    isLoading: state is LoginLoading, // 直接把状态传给组件内部去转圈
                    onPressed: () {
                      context.read<LoginCubit>().login(
                            _usernameController.text,
                            _passwordController.text,
                          );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
