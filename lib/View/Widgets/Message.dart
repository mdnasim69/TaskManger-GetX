import 'package:flutter/material.dart';

ShowMessage(context, String text, [error = false]) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(text),
      backgroundColor: error ? Colors.redAccent : Colors.greenAccent,
    ),
  );
}
