import 'package:caixa_eletronico_app/core/utils/spacing.dart';
import 'package:caixa_eletronico_app/features/controllers/login_controller.dart';
import 'package:caixa_eletronico_app/shared/my_theme_float_action_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = context.read<LoginController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Caixa Eletronico'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Digite o seu Nome para acessar sua conta',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Spacing.vertical(24),
              Selector<LoginController, String?>(
                selector: (_, controller) => controller.errorText,
                builder: (_, errorText, _) => TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Nome',
                    errorText: errorText,
                  ),
                  controller: loginController.nameController,
                ),
              ),
              Spacing.vertical(16),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber[50],
                  ),
                  onPressed: () {
                    loginController.login(context);

                    if (loginController.errorText == null) {
                      Navigator.pushReplacementNamed(context, '/home');
                    }
                  },
                  child: Text(
                    'Entrar',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 18,
                      color: Colors.amber[800],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(8.0),
        child: const MyThemeFloatActionButton(),
      ),

      // bottomNavigationBar: BottomNavigationBar(
      //   items: const [
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.dark_mode),
      //       label: 'Theme',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.settings),
      //       label: 'Settings',
      //     ),
      //   ],
      // ),
    );
  }
}
