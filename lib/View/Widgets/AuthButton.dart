
import 'package:flutter/material.dart';
import 'package:taskmanager/App/AppColors.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: () {},
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        fixedSize: Size.fromWidth(double.maxFinite),
        backgroundColor: AppColors.themeColors1,
      ),
      child: Text(text),
    );
  }
}
