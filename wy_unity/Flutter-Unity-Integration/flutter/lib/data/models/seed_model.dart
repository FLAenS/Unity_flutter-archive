import 'package:flutter_unity_widget_example/domain/entities/seed.dart';

class SeedModel extends Seed {
  SeedModel(
      {required super.id,
      required super.name,
      required super.icon,
      required super.isUnlocked,
      required super.description});

  // JSON 转换方法
  factory SeedModel.fromJson(Map<String, dynamic> json) {
    return SeedModel(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
      isUnlocked: json['isUnlocked'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'isUnlocked': isUnlocked,
      'description': description,
    };
  }
}
