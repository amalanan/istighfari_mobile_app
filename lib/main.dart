
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/storage/local_storage.dart';
import 'core/theme/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await LocalStorage.init();

  ThemeController.instance = ThemeController();

  final prefs = await SharedPreferences.getInstance();

  runApp(
    // DevicePreview(
    //   enabled: kDebugMode,
    //   builder: (context) =>
       IstighfariApp(
        prefs: prefs,
    //   ),
    ),
  );
}