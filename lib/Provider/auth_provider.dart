import 'package:eco_system/Models/auth_model.dart';
import 'package:eco_system/Services/auth_services.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;
  Future<bool> Login({required String email, required String password}) async {
    final log = await AuthServices.LoginRequest(
      email: email,
      password: password,
    );
    notifyListeners();
    authModel = log;
    return log.status;
  }

  Future<bool> SignUp({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    final sign = await AuthServices.SignUpRequest(
      email: email,
      password: password,
      name: name,
      phone: phone,
    );
    notifyListeners();
    authModel = sign;
    return sign.status;
  }
}
