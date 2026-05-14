import 'package:caixa_eletronico_app/features/controllers/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyThemeFloatActionButton extends StatelessWidget {
  const MyThemeFloatActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeController>(
      builder: (context, themeController, child) {
        return FloatingActionButton(
          onPressed: () {
            themeController.toggleTheme();
          },
          child: themeController.isDarkMode
              ? Icon(Icons.dark_mode)
              : Icon(Icons.light_mode),
        );
      },
    );
  }
}
