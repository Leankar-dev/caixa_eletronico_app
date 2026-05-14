import 'package:caixa_eletronico_app/app.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferencesWithCache.create(
    cacheOptions: SharedPreferencesWithCacheOptions(
      allowList: {'themeMode', 'user'},
    ),
  );
  runApp(
    MyApp(
      prefs: prefs,
    ),
  );
}
