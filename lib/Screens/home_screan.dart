import 'package:flutter/material.dart';
import 'package:my_app/Widgets/home_form.dart';
import 'package:my_app/Widgets/submit.dart';
import 'package:my_app/Widgets/welcome.dart';

import '../Widgets/app_colors.dart';

class HomeScrean extends StatefulWidget {
  const HomeScrean({super.key});

  @override
  State<HomeScrean> createState() => _HomeScreanState();
}

class _HomeScreanState extends State<HomeScrean> {
  final formkey = GlobalKey<FormState>();
  final _namecontroller = TextEditingController();

  @override
  void dispose() {
    _namecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: Apperbar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 60),
              TextWelcome(),
              Image.asset('assets/images/welcome.jpeg'),
              SizedBox(height: 50),
              Form(
                key: formkey,
                child: TextForm(controller: _namecontroller),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: Submit(controller: _namecontroller, formkey: formkey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
