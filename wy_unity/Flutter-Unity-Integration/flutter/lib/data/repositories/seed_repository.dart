import 'package:flutter_unity_widget_example/data/models/seed_model.dart';
import 'package:flutter_unity_widget_example/data/providers/api/api_provider.dart';
import 'package:flutter_unity_widget_example/data/providers/database/db_provider.dart';
import 'package:flutter_unity_widget_example/data/providers/local/seed_local_provider.dart';

class SeedRepository {
  final ApiProvider _apiProvider;
  final DatabaseProvider _databaseProvider;
  final String _seedEndpoint = 'seeds';

  SeedRepository(
      {required ApiProvider apiProvider,
      required DatabaseProvider databaseProvider})
      : _apiProvider = apiProvider,
        _databaseProvider = databaseProvider;

  // 从 API 获取种子列表
  Future<List<SeedModel>> _fetchSeedsFromApi() async {
    try {
      final data = await _apiProvider.fetchData(
          _seedEndpoint, (data) => data); // 直接返回 List
      if (data is List) {
        return data.map((json) => SeedModel.fromJson(json)).toList();
      } else {
        throw Exception('Invalid API response format');
      }
    } catch (e) {
      print('Error fetching seeds from API: $e');
      rethrow; // 重新抛出异常，让上层处理
    }
  }

  // 将种子列表保存到本地数据库
  Future<void> _cacheSeedsToDatabase(List<SeedModel> seeds) async {
    final db = await _databaseProvider.database;
    // 清空旧数据
    await db.delete('seeds'); // 假设表名为 seeds
    // 插入新数据
    for (var seed in seeds) {
      await db.insert('seeds', seed.toJson());
    }
  }

  // 从本地数据库获取种子列表
  Future<List<SeedModel>> _getSeedsFromDatabase() async {
    final db = await _databaseProvider.database;
    final List<Map<String, dynamic>> maps = await db.query('seeds');
    return List.generate(maps.length, (i) {
      return SeedModel(
        id: maps[i]['id'],
        name: maps[i]['name'],
        icon: maps[i]['icon'],
        description: maps[i]['description'],
        isUnlocked: maps[i]['isUnlocked'] == 1, // SQLite 没有 bool 类型
      );
    });
  }

  // 获取本地测试用的种子列表
  Future<List<SeedModel>> _getSeedsFromLocalTest() async {
    return await SeedLocalProvider().getSeeds();
  }

  // 获取种子列表，先从本地获取，如果本地没有则从 API 获取并缓存到本地
  Future<List<SeedModel>> getSeeds({bool useApi = false}) async {
    try {
      if (!useApi) {
        // 使用本地测试数据
        print('Loading seeds from local test data');
        return _getSeedsFromLocalTest();
      }

      // 1. 尝试从本地数据库获取
      List<SeedModel> seeds = await _getSeedsFromDatabase();
      if (seeds.isNotEmpty) {
        print('Seeds loaded from local database');
        return seeds;
      }

      // 2. 如果本地没有，则从 API 获取
      print('Fetching seeds from API...');
      seeds = await _fetchSeedsFromApi();

      // 3. 将 API 获取的数据缓存到本地数据库
      await _cacheSeedsToDatabase(seeds);
      print('Seeds cached to local database');

      return seeds;
    } catch (e) {
      // 处理错误，例如显示错误信息或返回默认值
      print('Error getting seeds: $e');
      return []; // 或者抛出异常，让上层处理
    }
  }
}
