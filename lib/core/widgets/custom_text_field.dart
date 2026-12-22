import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget{
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool isPassword;
  final String? Function(String?)? validator;

  const CustomTextField({super.key, required this.controller, required this.label,
    required this.icon, this.isPassword = false, this.validator});

  @override
  Widget build(BuildContext context){
    InputDecoration decoration = InputDecoration(labelText: label, prefixIcon: Icon(icon));

    TextFormField textFormField = TextFormField(controller: controller, obscureText: isPassword,
      validator:  validator, decoration: decoration);
    
    Padding padding = Padding(padding: const EdgeInsets.symmetric(vertical: 8),child: textFormField);

    return padding;
  }
}
