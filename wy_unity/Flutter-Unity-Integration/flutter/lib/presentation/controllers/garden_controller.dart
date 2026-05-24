import 'package:flutter/material.dart';
import 'package:flutter_unity_widget_example/data/repositories/seed_repository.dart';
import 'package:flutter_unity_widget_example/domain/entities/seed.dart';
import 'package:flutter_unity_widget_example/presentation/pages/widget/seed_item.dart';

class GardenController {
  final SeedRepository _seedRepository;

  GardenController({required SeedRepository seedRepository})
      : _seedRepository = seedRepository;

  // 获取种子列表
  Future<List<Seed>> getSeeds() async {
    return await _seedRepository.getSeeds();
  }
}
