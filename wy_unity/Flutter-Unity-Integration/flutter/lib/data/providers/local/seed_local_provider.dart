import 'package:flutter_unity_widget_example/data/models/seed_model.dart';
import 'package:flutter_unity_widget_example/data/providers/seed_provider_interface.dart';

class SeedLocalProvider implements SeedProviderInterface {
  // 模拟本地数据
  List<SeedModel> _seeds = [
    SeedModel(
        id: 1,
        name: '鸢尾花',
        icon: 'assets/images/seed1.png',
        description: '花瓣形如鸢鸟之尾，其拉丁属名“iris” 为希腊语“彩虹”之意，喻指花色丰富',
        isUnlocked: true),
    SeedModel(
        id: 2,
        name: '月光百合',
        icon: 'assets/images/seed2.png',
        description: '夜间盛放的美丽花朵，散发着清香，需要在阴凉处种植，避免阳光直射。',
        isUnlocked: true),
    SeedModel(
        id: 3,
        name: '火焰草',
        icon: 'assets/images/seed3.png',
        description: '叶片呈红色，如同火焰般燃烧，需要充足的阳光和水分才能生长旺盛。',
        isUnlocked: true),
    SeedModel(
        id: 4,
        name: '银杏树',
        icon: 'assets/images/seed4.png',
        description: '古老的树种，寿命长，树叶呈扇形，秋季会变成金黄色，非常美丽。',
        isUnlocked: true),
    SeedModel(
        id: 5,
        name: '蓝莓',
        icon: 'assets/images/seed5.png',
        description: '富含花青素的浆果，酸甜可口，需要在酸性土壤中种植。',
        isUnlocked: true),
    SeedModel(
        id: 6,
        name: '向日葵',
        icon: 'assets/images/seed6.png',
        description: '总是朝着太阳生长，花朵巨大，颜色鲜艳，象征着希望和光明。',
        isUnlocked: false),
    SeedModel(
        id: 7,
        name: '薰衣草',
        icon: 'assets/images/seed7.png',
        description: '散发着迷人的香气，花朵呈紫色，可以用来制作香包和精油。',
        isUnlocked: false),
    SeedModel(
        id: 8,
        name: '玫瑰',
        icon: 'assets/images/seed8.png',
        description: '浪漫的花朵，颜色多样，象征着爱情和美丽。',
        isUnlocked: false),
    SeedModel(
        id: 9,
        name: '苹果树',
        icon: 'assets/images/seed9.png',
        description: '果实香甜可口，富含维生素，需要在凉爽湿润的环境下种植。',
        isUnlocked: false),
    SeedModel(
        id: 10,
        name: '草莓',
        icon: 'assets/images/seed10.png',
        description: '鲜红多汁的浆果，味道酸甜，可以用来制作果酱和蛋糕。',
        isUnlocked: false),
    SeedModel(
        id: 11,
        name: '水仙花',
        icon: 'assets/images/seed11.png',
        description: '清香的花朵，花瓣呈白色，象征着纯洁和高雅。',
        isUnlocked: false),
    SeedModel(
        id: 12,
        name: '竹子',
        icon: 'assets/images/seed12.png',
        description: '生长迅速，象征着坚韧和正直，可以用来制作家具和工艺品。',
        isUnlocked: false),
    SeedModel(
        id: 13,
        name: '仙人掌',
        icon: 'assets/images/seed13.png',
        description: '耐旱的植物，叶片呈刺状，可以用来制作药材和观赏植物。',
        isUnlocked: false),
    SeedModel(
        id: 14,
        name: '葡萄',
        icon: 'assets/images/seed14.png',
        description: '果实酸甜可口，可以用来制作葡萄酒和果干。',
        isUnlocked: false),
    SeedModel(
        id: 15,
        name: '牡丹',
        icon: 'assets/images/seed15.png',
        description: '富贵的花朵，花瓣硕大，颜色鲜艳，象征着富贵和吉祥。',
        isUnlocked: false),
    SeedModel(
        id: 16,
        name: '茶树',
        icon: 'assets/images/seed16.png',
        description: '可以用来制作茶叶，具有提神醒脑的功效。',
        isUnlocked: false),
    SeedModel(
        id: 17,
        name: '兰花',
        icon: 'assets/images/seed17.png',
        description: '清香的花朵，花瓣呈白色或紫色，象征着高洁和典雅。',
        isUnlocked: false),
    SeedModel(
        id: 18,
        name: '荷花',
        icon: 'assets/images/seed18.png',
        description: '生长在水中的花朵，花瓣洁白，象征着纯洁和高尚。',
        isUnlocked: false),
    SeedModel(
        id: 19,
        name: '枫树',
        icon: 'assets/images/seed19.png',
        description: '秋季树叶会变成红色，非常美丽，可以用来制作家具和工艺品。',
        isUnlocked: false),
    SeedModel(
        id: 20,
        name: '松树',
        icon: 'assets/images/seed20.png',
        description: '常绿树种，象征着坚韧和长寿，可以用来制作木材和药材。',
        isUnlocked: false),
  ];

  // 获取本地种子列表
  Future<List<SeedModel>> getSeeds() async {
    // 模拟延迟加载
    await Future.delayed(const Duration(milliseconds: 500));
    return _seeds;
  }
}
