import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/dynamic/dynamic_page.dart';
import '../../presentation/home/home_page.dart';
// 引入你的各个页面
import '../../presentation/login/login_page.dart';
import '../../presentation/main_layout.dart';
import '../../presentation/profile/profile_page.dart';
import '../core/utils/storage_util.dart';

class AppRouter {
  // 1. 声明三个独立分支的 Navigator Key，用于保持各自的页面状态
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _homeNavigatorKey = GlobalKey<NavigatorState>();
  static final _dynamicNavigatorKey = GlobalKey<NavigatorState>();
  static final _profileNavigatorKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/home',

    // 登录守卫保持不变
    redirect: (context, state) {
      final token = StorageUtil.getToken();
      final isLoggingIn = state.matchedLocation == '/login';
      if (token.isEmpty) {
        return isLoggingIn ? null : '/login';
      }
      if (token.isNotEmpty && isLoggingIn) {
        return '/home';
      }
      return null;
    },

    routes: [
      // 独立的登录页
      GoRoute(
        path: '/login',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const LoginPage(),
      ),

      // 🌟 核心：使用 StatefulShellRoute.indexedStack 实现状态保持的底部导航
      StatefulShellRoute.indexedStack(
        parentNavigatorKey: _rootNavigatorKey,
        // 绑定我们刚刚写好的 MainLayout 外壳
        builder: (context, state, navigationShell) {
          return MainLayout(navigationShell: navigationShell);
        },
        // 定义底部的分支（注意顺序必须和 BottomNavigationBarItem 一致！）
        branches: [
          // 分支 1：首页
          StatefulShellBranch(
            navigatorKey: _homeNavigatorKey,
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          // 分支 2：动态
          StatefulShellBranch(
            navigatorKey: _dynamicNavigatorKey,
            routes: [
              GoRoute(
                path: '/dynamic',
                builder: (context, state) => const DynamicPage(),
              ),
            ],
          ),
          // 分支 3：我的
          StatefulShellBranch(
            navigatorKey: _profileNavigatorKey,
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
