import 'package:caixa_eletronico_app/features/auth/presentation/screens/login/login_screen.dart';
import 'package:caixa_eletronico_app/features/controllers/account_controller.dart';
import 'package:caixa_eletronico_app/features/controllers/login_controller.dart';
import 'package:caixa_eletronico_app/features/controllers/theme_controller.dart';
import 'package:caixa_eletronico_app/features/home/presentation/screens/home_screen.dart';
import 'package:caixa_eletronico_app/features/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/src/shared_preferences_async.dart';

class MyApp extends StatelessWidget {
  final SharedPreferencesWithCache prefs;

  const MyApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeController(prefs: prefs)..loadThemeMode(),
          lazy: false,
        ),
      ],
      child: Consumer<ThemeController>(
        builder: (context, themeController, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Caixa Eletronico',
            themeMode: themeController.themeMode,
            theme: ThemeData(
              colorScheme: .fromSeed(seedColor: Colors.orange),
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.orange,
                brightness: Brightness.dark,
              ),
            ),
            // home: const LoginScreen(),
            initialRoute: '/',
            routes: {
              '/': (context) => ChangeNotifierProvider(
                create: (BuildContext context) {
                  return LoginController();
                },
                child: const LoginScreen(),
              ),
              // '/home': (context) => const HomeScreen(),
            },
            onGenerateRoute: (settings) {
              switch (settings.name) {
                case '/home':
                  final currentUser = settings.arguments as UserModel;
                  return MaterialPageRoute(
                    builder: (context) => ChangeNotifierProvider(
                      create: (BuildContext context) => AccountController(
                        name: currentUser.name,
                        balance: currentUser.balance,
                      ),
                      child: HomeScreen(),
                    ),
                  );
              }
              return null;
            },
          );
        },
      ),
    );
  }
}
