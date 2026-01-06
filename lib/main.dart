// main.dart
import 'package:flutter/material.dart';
import 'core/routes/app_router.dart';
import 'core/storage/shared_prefs_service.dart';
import 'app.dart';
import 'package:flutter/material.dart';

import 'di/init_di.dart';
void main() async {
  configureDependencies();
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefsService.init();
  runApp(MyApp());
}



