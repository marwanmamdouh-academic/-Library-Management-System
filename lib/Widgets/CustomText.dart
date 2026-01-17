import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Customtext extends StatelessWidget {
  TextEditingController controller;
  String? Function(String?) func;
  final String text;
  final IconData icon;

   Customtext({super.key, required this.text, required this.icon,required this.controller,required this.func});


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: func,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        labelText: text,
        border: OutlineInputBorder()
      ),
    );
  }
}
