// main.dart
import 'package:flutter/material.dart';
import 'core/routes/app_router.dart';
import 'core/storage/shared_prefs_service.dart';
import 'app.dart';
import 'package:flutter/material.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefsService.init();
  runApp(MyApp());
}



