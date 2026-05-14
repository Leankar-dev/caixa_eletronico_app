import 'dart:convert';

import 'package:caixa_eletronico_app/features/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends ChangeNotifier {
  final prefs = SharedPreferencesAsync();
  final _nameController = TextEditingController();
  TextEditingController get nameController => _nameController;

  String? _errorText;
  String? get errorText => _errorText;

  Future<void> login(BuildContext context) async {
    final currentName = _nameController.text.trim();

    if (currentName.isEmpty) {
      _errorText = 'Digite um nome válido';
      notifyListeners();

      return;
    }
    clearError();
    _nameController.clear();

    final user = await prefs.getString(currentName);
    final Map<String, dynamic> userMap = user == null ? {'name': currentName, 'balance': 0.0} : jsonDecode(user);

    final currentUser = UserModel.fromJson(userMap);

    Navigator.pushNamed(context, '/home', arguments: currentUser);
  }

  void clearError() {
    _errorText = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
