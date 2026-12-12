import 'package:flutter/material.dart';

import 'app_colors.dart';

class Submit extends StatefulWidget {
  final TextEditingController controller;
  final GlobalKey<FormState> formkey;

  const Submit({super.key, required this.controller, required this.formkey});

  @override
  State<Submit> createState() => _SubmitState();
}

class _SubmitState extends State<Submit> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textPrimary,
        padding: EdgeInsets.only(bottom: 20, top: 20),
      ),
      onPressed: () {
        if (widget.formkey.currentState!.validate()) {
          final name = widget.controller.text;
          Navigator.pushNamed(context, '/task');
        }
      },

      child: Text("Let's Get Started", style: TextStyle(fontSize: 20)),
    );
  }
}
