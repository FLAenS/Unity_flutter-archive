import 'package:flutter/material.dart';
import 'package:flutter_unity_widget_example/data/providers/api/api_provider.dart';
import 'package:flutter_unity_widget_example/data/providers/database/db_provider.dart';
import 'package:flutter_unity_widget_example/data/repositories/seed_repository.dart';
import 'package:flutter_unity_widget_example/presentation/controllers/garden_controller.dart';
import 'package:flutter_unity_widget_example/presentation/pages/secret_garden/secret_garden_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:
          ThemeData(primarySwatch: Colors.grey, canvasColor: Color(0xFFF5F5F5)),
      home: SecretGardenPage(),
    );
  }
}
