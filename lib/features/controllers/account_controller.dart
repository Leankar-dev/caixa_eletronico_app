import 'dart:convert';

import 'package:caixa_eletronico_app/features/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountController extends ChangeNotifier {
  final prefs = SharedPreferencesAsync();
  final String _name;
  String get name => _name;

  String? _errorText;
  String? get errorText => _errorText;

  final _valueController = TextEditingController();
  TextEditingController get valueController => _valueController;

  double _balance;
  double get balance => _balance;

  AccountController({
    required String name,
    required double balance,
  }) : _name = name,
       _balance = balance;

  Future<bool> deposit(double value) async {
    if (value <= 0) {
      _errorText = 'Digite um valor válido';
      notifyListeners();
      return false;
    }
    _balance += value;
    _valueController.clear();
    clearError();

    final user = UserModel(name: name, balance: balance);
    final userMap = user.toJson();
    // prefs.setString('user', userMap.toString());
    await prefs.setString('user', jsonEncode(userMap));
    return true;
  }

  Future<bool> withdraw(double value) async {
    if (value <= 0) {
      _errorText = 'Digite um valor válido';
      notifyListeners();
      return false;
    }
    if (value > _balance) {
      _errorText = 'Saldo insuficiente';
      notifyListeners();
      return false;
    }
    _balance -= value;
    _valueController.clear();
    clearError();

    final user = UserModel(name: name, balance: balance);
    final userMap = user.toJson();
    // prefs.setString('user', userMap.toString());
    await prefs.setString('user', jsonEncode(userMap));
    return true;
  }

  void clearError() {
    _errorText = null;
    notifyListeners();
  }

  Future<void> deletarUsuario() async {
    await prefs.remove(name);
  }

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }
}
