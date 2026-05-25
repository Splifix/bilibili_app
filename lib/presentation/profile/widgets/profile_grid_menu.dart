import 'package:flutter/material.dart';

class ProfileGridMenu extends StatelessWidget {
  const ProfileGridMenu({super.key});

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
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              mainAxisSpacing: 16,
              children: [
                _buildGridItem(
                    Icons.download_for_offline_rounded, '离线缓存', Colors.blue),
                _buildGridItem(Icons.history_rounded, '历史记录', Colors.orange),
                _buildGridItem(Icons.star_rounded, '我的收藏', Colors.amber),
                _buildGridItem(Icons.watch_later_rounded, '稍后再看', Colors.teal),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGridItem(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 28, color: color),
        const SizedBox(height: 8),
        Text(label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF212121))),
      ],
    );
  }
}
