import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  final String hintText;
  final String labelText;
  final TextEditingController controller;
  const AppTextField({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText ?? "Enter Email",
        labelText: labelText ?? "Email",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
