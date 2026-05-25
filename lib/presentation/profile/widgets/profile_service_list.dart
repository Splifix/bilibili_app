import 'package:flutter/material.dart';

class ProfileServiceList extends StatelessWidget {
  const ProfileServiceList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      sliver: SliverToBoxAdapter(
        child: Card(
          color: Colors.white,
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            children: [
              _buildListTile(
                  Icons.account_balance_wallet_rounded, '我的钱包', 'B币券可用'),
              const Divider(height: 1, indent: 56, color: Color(0xFFF4F5F7)),
              _buildListTile(Icons.shopping_bag_rounded, '会员购中心', '手办特惠'),
              const Divider(height: 1, indent: 56, color: Color(0xFFF4F5F7)),
              _buildListTile(Icons.videogame_asset_rounded, '游戏中心', '新游预约'),
              const Divider(height: 1, indent: 56, color: Color(0xFFF4F5F7)),
              _buildListTile(Icons.headset_mic_rounded, '我的客服', ''),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, String trailingText) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF757575)),
      title: Text(title,
          style: const TextStyle(fontSize: 14, color: Color(0xFF212121))),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText.isNotEmpty)
            Text(trailingText,
                style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(width: 4),
          const Icon(Icons.arrow_forward_ios_rounded,
              size: 12, color: Colors.grey),
        ],
      ),
      onTap: () {},
    );
  }
}
