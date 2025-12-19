
import 'package:flutter/material.dart';
import 'package:taskmanager/App/AppColors.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({super.key, required this.text, required this.ontap});

  final String text;
  final VoidCallback ontap;
  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: ontap,
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        fixedSize: Size.fromWidth(double.maxFinite),
        backgroundColor: AppColors.themeColors1,
      ),
      child: Text(text),
    );
  }
}
