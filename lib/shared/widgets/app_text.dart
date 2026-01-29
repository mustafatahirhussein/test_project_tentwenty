import 'package:flutter/material.dart';
import 'package:test_project_tentwenty/core/theme/app_colors.dart';
import 'package:test_project_tentwenty/gen/fonts.gen.dart';

class AppText extends Text{
  AppText({super.key, required String label, Color? color, double? fontSize, FontWeight? fontWeight}) : super(
    label,
    maxLines: 2,
    overflow: .visible,
    style: TextStyle(
      fontFamily: FontFamily.poppins,
      color: color ?? AppColors.black,
      fontSize: fontSize,
      fontWeight: fontWeight ?? FontWeight.normal,
    ),
  );
}