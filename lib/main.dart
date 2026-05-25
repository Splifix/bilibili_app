import 'package:bilibi_app/router/app_router.dart';
import 'package:bilibi_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
// 💡 记得引入你刚刚写的工具类（请根据你实际的文件夹路径引入，这里假设你在 core/utils 下）
import 'core/utils/storage_util.dart'; 

void main() async {
  // 1. 🛠️ 确保 Flutter 框架的底层组件已经完全初始化
  // 在 main 函数中运行异步代码（如 SharedPreferences）时，这一行必须加上！
  WidgetsFlutterBinding.ensureInitialized();

  // 2. 📦 异步初始化本地存储工具类（等待它初始化完成后，再往下走）
  await StorageUtil.init();

  // 3. 🚀 正式启动 App
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme, // 挂载标准主题
      routerConfig: AppRouter.router, 
    );
  }
}