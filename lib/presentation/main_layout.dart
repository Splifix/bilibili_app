import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainLayout({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 主体内容：直接渲染 go_router 提供的导航外壳
      body: navigationShell,

      // 底部导航栏
      bottomNavigationBar: BottomNavigationBar(
        // 当前高亮的索引
        currentIndex: navigationShell.currentIndex,
        // 点击切换板块
        onTap: (index) {
          navigationShell.goBranch(
            index,
            // 支持点击当前处于高亮的 Tab 时回到该板块的顶端
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        // 样式配置（哔哩粉色调）
        selectedItemColor: const Color(0xFFFB7299),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: '首页'),
          BottomNavigationBarItem(
              icon: Icon(Icons.movie_filter_rounded), label: '动态'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded), label: '我的'),
        ],
      ),
    );
  }
}
