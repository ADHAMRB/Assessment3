import 'package:flutter/material.dart';

class Textwidget extends StatelessWidget {
  Textwidget({super.key, required this.hint, required controller, required this.validator, required this.icon });
  final String hint;
  final Icon icon;
  final controller = TextEditingController();
  final FormFieldValidator<String> validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        icon: icon
      ),
      
      validator: validator,
    );
  }
}