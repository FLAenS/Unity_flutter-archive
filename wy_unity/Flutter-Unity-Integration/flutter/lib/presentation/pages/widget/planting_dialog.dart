import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_unity_widget_example/domain/entities/seed.dart';
import 'package:flutter_unity_widget_example/presentation/controllers/garden_controller.dart';
import 'package:flutter_unity_widget_example/presentation/pages/widget/seed_item.dart';

class PlantingDialog extends StatefulWidget {
  final GardenController gardenController;
  final Function onConfirm;

  PlantingDialog({required this.gardenController, required this.onConfirm});

  @override
  _PlantingDialogState createState() => _PlantingDialogState();
}

class _PlantingDialogState extends State<PlantingDialog> {
  // 种子列表
  List<Seed> _seeds = [];

  // 当前选择的种子索引
  int _selectedSeedIndex = 0;

  // 种植时间
  double _selectedDuration = 25;

  @override
  void initState() {
    super.initState();
    _loadSeeds();
  }

  // 加载种子数据
  Future<void> _loadSeeds() async {
    final seeds = await widget.gardenController.getSeeds();
    setState(() {
      _seeds = seeds;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.6,
        height: MediaQuery.of(context).size.height * 0.6,
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 标题
            Center(
              child: Text(
                '种植',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 16),

            // 种子选择
            if (_seeds.isEmpty)
              Expanded(child: Center(child: CircularProgressIndicator()))
            else
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: _seeds.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedSeedIndex = index;
                          });
                        },
                        child: SeedItem(seed: _seeds[index]));
                  },
                ),
              ),

            // 种植时间
            SizedBox(height: 16),
            Text('种植时间'),
            SizedBox(height: 8),
            Slider(
              value: _selectedDuration,
              min: 10,
              max: 60,
              divisions: 5,
              label: '${_selectedDuration.toInt()} 分钟',
              onChanged: (value) {
                setState(() {
                  _selectedDuration = value;
                });
              },
            ),
            // 种子介绍
            Row(
              children: [
                _buildSeedDescription(),
                // 确认按钮
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    widget.onConfirm();
                  },
                  child: Text('确认'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeedDescription() {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 种子名称
            Text(
              _seeds.isNotEmpty ? _seeds[_selectedSeedIndex].name : '请选择种子',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            // 种子描述
            Text(
              _seeds.isNotEmpty
                  ? _seeds[_selectedSeedIndex].description
                  : '种子描述',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
