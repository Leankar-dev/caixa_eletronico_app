import 'package:caixa_eletronico_app/core/utils/spacing.dart';
import 'package:caixa_eletronico_app/features/controllers/account_controller.dart';
import 'package:caixa_eletronico_app/shared/my_theme_float_action_button.dart';
import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final accountController = context.read<AccountController>();
    final formatadorDeMoeda = CurrencyTextInputFormatter.simpleCurrency(
      locale: 'pt_BR',
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        automaticallyImplyLeading: false,
        title: Text(
          'Seja Bem Vindo(a), ${accountController.name}!',
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Saldo Atual',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Spacing.vertical(8),
              Selector<AccountController, double>(
                selector: (context, accountController) =>
                    accountController.balance,
                builder: (context, balance, _) {
                  return Text(
                    formatadorDeMoeda.formatDouble(balance),
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: Colors.green[400],
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
              Spacing.vertical(16),
              Selector<AccountController, String?>(
                selector: (context, accountController) =>
                    accountController.errorText,
                builder: (context, errorText, _) {
                  return TextFormField(
                    controller: accountController.valueController,
                    inputFormatters: [formatadorDeMoeda],
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
                      final valor = formatadorDeMoeda.format.tryParse(value);
                      print('Valor digitado: $valor');
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Valor:',
                      errorText: errorText,
                    ),
                  );
                },
              ),
              Spacing.vertical(16),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber[50],
                  ),
                  onPressed: () async {
                    final currentValue =
                        formatadorDeMoeda.format.tryParse(
                              accountController.valueController.text,
                            )
                            as double?;
                    if (currentValue != null) {
                      final saqueEfetuado = await accountController.withdraw(
                        currentValue,
                      );
                      if (saqueEfetuado && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Saque realizado com sucesso!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    }
                  },
                  child: Text(
                    'Sacar',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.amber[800],
                    ),
                  ),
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
                  onPressed: () async {
                    final currentValue =
                        formatadorDeMoeda.format.tryParse(
                              accountController.valueController.text,
                            )
                            as double?;
                    if (currentValue != null) {
                      final deuTudoCerto = await accountController.deposit(
                        currentValue,
                      );
                      if (deuTudoCerto && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Depósito realizado com sucesso!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    }
                  },
                  child: Text(
                    'Depositar',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.amber[800],
                    ),
                  ),
                ),
              ),
              Spacing.vertical(16),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  // style: ButtonStyle(
                  //   backgroundColor: WidgetStatePropertyAll(Colors.red),
                  // ),
                  onPressed: () async {
                    await accountController.deletarUsuario();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Usuário deletado com sucesso!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: Text(
                    'Deletar Usuario',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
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
    );
  }
}
