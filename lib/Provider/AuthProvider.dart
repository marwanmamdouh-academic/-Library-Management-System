import 'package:flutter/material.dart';
import 'package:untitled2/Serviecs/AuthServies.dart';

import '../Models/AuthModel.dart' show Auth;

class AuthProvider extends ChangeNotifier
{
  Auth? Model ;
  Future<void> SiginUp({required String name,required String phoneNumber,required String email,required String password})async
  {
    Model = await AuthServies.SignUp(name: name, phoneNumber: phoneNumber, email: email, password: password);
  }
  Future<void> SignIn({required String email,required String password})async
  {
    Model = await AuthServies.SignIN( email: email, password: password);
  }
}