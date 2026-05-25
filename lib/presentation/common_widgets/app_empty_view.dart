import 'package:flutter/material.dart';

enum EmptyType { noData, noNetwork, error }

class AppEmptyView extends StatelessWidget {
  final EmptyType type;
  final VoidCallback? onRetry; // 点击重试的回调

  const AppEmptyView({
    super.key,
    this.type = EmptyType.noData,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    String message = '暂无数据';
    IconData icon = Icons.data_object_rounded;

    if (type == EmptyType.noNetwork) {
      message = '网络好像断开了...';
      icon = Icons.wifi_off_rounded;
    } else if (type == EmptyType.error) {
      message = '加载失败，请稍后再试';
      icon = Icons.error_outline_rounded;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(message, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          if (onRetry != null) ...[
            const SizedBox(height: 16),
            TextButton(
              onPressed: onRetry,
              child: const Text('重新加载'),
            ),
          ],
        ],
      ),
    );
  }
}