import 'package:flutter/material.dart';

import 'widgets/profile_data_board.dart';
import 'widgets/profile_grid_menu.dart';
// 💡 引入刚才拆分出去的 4 个局部小组件
import 'widgets/profile_header.dart';
import 'widgets/profile_service_list.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF4F5F7),
      body: CustomScrollView(
        slivers: [
          ProfileHeader(), // 1. 伸缩头部
          ProfileDataBoard(), // 2. 数据面板 (动态/关注/粉丝)
          SliverToBoxAdapter(child: SizedBox(height: 12)),
          ProfileGridMenu(), // 3. 金刚区网格 (缓存/历史/收藏)
          SliverToBoxAdapter(child: SizedBox(height: 12)),
          ProfileServiceList(), // 4. 工具服务列表
          SliverToBoxAdapter(child: SizedBox(height: 30)), // 底部留白
        ],
      ),
    );
  }
}
