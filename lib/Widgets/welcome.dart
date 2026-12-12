import 'package:flutter/material.dart';

import 'app_colors.dart';

class Apperbar extends StatelessWidget implements PreferredSizeWidget {
  const Apperbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: Padding(
        padding: const EdgeInsets.only(left: 110),
        child: const Icon(
          Icons.check_circle_sharp,
          color: AppColors.primary,
          size: 55,
        ),
      ),
      backgroundColor: AppColors.background,
      title: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: const Text(
          "Tasky",
          style: TextStyle(color: Colors.white, fontSize: 35),
        ),
      ),
      centerTitle: true,
    );
  }
}

class TextWelcome extends StatelessWidget {
  const TextWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: 35),
          child: Text(
            "Welcome To Tasky 👋🏻",
            style: TextStyle(color: AppColors.textPrimary, fontSize: 30),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 20),
          child: Text(
            "Your productivity journey starts here.",
            style: TextStyle(color: AppColors.textSecondary, fontSize: 20),
          ),
        ),
      ],
    );
  }
}
