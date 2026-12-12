import 'package:flutter/material.dart';

import 'app_colors.dart';

class TextForm extends StatelessWidget {
  final TextEditingController controller;
  const TextForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(color: AppColors.textPrimary),
      decoration: decorated(),
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      controller: controller,
      keyboardType: TextInputType.name,
      maxLength: 40,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Please Enter Your name";
        }
        return null;
      },
    );
  }

  InputDecoration decorated() {
    return InputDecoration(
      hintText: "mohamed abdullah",
      hintStyle: TextStyle(color: AppColors.textSecondary),
      prefixIcon: Icon(Icons.person, color: AppColors.textSecondary),
      suffixIcon: Icon(Icons.check, color: AppColors.textSecondary),

      filled: true,
      fillColor: AppColors.inputBackground,
      contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
