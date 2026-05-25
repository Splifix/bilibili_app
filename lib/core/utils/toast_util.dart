import 'package:flutter/material.dart';

class ToastUtil {
  // 全局的全局的 key，用来无 context 弹出提示
  static final GlobalKey<ScaffoldMessengerState> messengerKey = GlobalKey<ScaffoldMessengerState>();

  static void show(String message, {bool isError = false}) {
    messengerKey.currentState?.hideCurrentSnackBar(); // 先隐藏当前的
    messengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating, // 悬浮样式
        duration: const Duration(seconds: 2),
      ),
    );
  }
}