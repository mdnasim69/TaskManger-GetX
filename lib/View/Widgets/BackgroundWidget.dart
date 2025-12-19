import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskmanager/Utils/ImagePath.dart';

class SvgBackground extends StatelessWidget {
  const SvgBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SafeArea(child: SvgPicture.asset(ImagePath.background, fit: BoxFit.cover,)),
        child,
      ],
    );
  }
}
