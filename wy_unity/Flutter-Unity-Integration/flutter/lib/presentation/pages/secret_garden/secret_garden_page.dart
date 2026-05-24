import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_unity_widget_example/data/providers/api/api_provider.dart';
import 'package:flutter_unity_widget_example/data/providers/database/db_provider.dart';
import 'package:flutter_unity_widget_example/data/repositories/seed_repository.dart';
import 'package:flutter_unity_widget_example/presentation/controllers/garden_controller.dart';
import 'package:flutter_unity_widget_example/presentation/pages/widget/planting_dialog.dart';
import 'package:flutter_unity_widget/flutter_unity_widget.dart';

class SecretGardenPage extends StatefulWidget {
  @override
  _SecretGardenPageState createState() => _SecretGardenPageState();
}

class _SecretGardenPageState extends State<SecretGardenPage> {
  final double _iconSize = 56.0;
  final Color _iconColor = Colors.grey[600]!;
  int selectedSeedIndex = 0;
  double selectedDuration = 25;
  bool showPlantingDialog = false;
  late GardenController _gardenController;

  @override
  void initState() {
    super.initState();
    _gardenController = GardenController(
      seedRepository: SeedRepository(
        apiProvider: ApiProvider(),
        databaseProvider: DatabaseProvider(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Unity视图层
          UnityWidget(
            onUnityCreated: onUnityCreated,
          ),

          // 功能图标层
          _buildFunctionIconsLayer(),

          // 种植弹窗
          if (showPlantingDialog) _buildPlantingDialog()
        ],
      ),
    );
  }

  Widget _buildFunctionIconsLayer() {
    return Stack(
      children: [
        // 退出按钮
        Positioned(
          top: 48,
          left: 24,
          child: _buildIconButton(Icons.arrow_back, () {}),
        ),
        // 专注按钮
        Positioned(
          top: 48,
          right: 24,
          child: _buildIconButton(
              Icons.timer, () => setState(() => showPlantingDialog = true)),
        ),
        // 功能切换
        Positioned(
          bottom: 48,
          left: 24,
          child: _buildIconButton(Icons.widgets_rounded, () {}),
        ),
        // 背包
        Positioned(
          bottom: 48,
          right: 24,
          child: _buildIconButton(CupertinoIcons.bag, () {}),
        ),
      ],
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: _iconSize,
        height: _iconSize,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(blurRadius: 8, color: Colors.black12)],
        ),
        child: Icon(icon, size: 32, color: _iconColor),
      ),
    );
  }

  // 种植弹窗
  Widget _buildPlantingDialog() {
    return PlantingDialog(
      gardenController: _gardenController,
      onConfirm: () => setState(() {
        showPlantingDialog = false;
      }),
    );
  }

  void onUnityCreated(UnityWidgetController controller) {
    // 在这里可以处理 Unity 相关的逻辑
  }
}
