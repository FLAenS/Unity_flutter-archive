import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_unity_widget_example/domain/entities/seed.dart';

class SeedItem extends StatelessWidget {
  final Seed seed;

  SeedItem({required this.seed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: Center(
        child: _buildSeedIcon(seed),
      ),
    );
  }

  // 构建种子图标
  Widget _buildSeedIcon(Seed seed) {
    return Image.asset(
      seed.icon,
      errorBuilder: (context, error, stackTrace) {
        return Icon(
          seed.isUnlocked ? CupertinoIcons.tree : Icons.lock,
          size: 48,
          color: Colors.grey,
        );
      },
    );
  }
}
