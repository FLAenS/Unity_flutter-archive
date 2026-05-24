import 'package:flutter_unity_widget_example/data/models/seed_model.dart';

abstract class SeedProviderInterface {
  Future<List<SeedModel>> getSeeds();
}
