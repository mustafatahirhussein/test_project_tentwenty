import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:test_project_tentwenty/core/extensions/padding_ext.dart';
import 'package:test_project_tentwenty/core/theme/app_colors.dart';
import 'package:test_project_tentwenty/shared/widgets/app_text.dart';

class AppButton extends StatelessWidget {
  const AppButton({super.key, this.label, this.onTap, this.transparent  = false,});

  final String? label;
  final VoidCallback? onTap;
  final bool transparent;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 8.sh,
        decoration: BoxDecoration(
          color: transparent ? Colors.transparent : AppColors.lightBlue,
          borderRadius: .circular(3.sw),
          border: transparent ? .all(
            color: AppColors.lightBlue,
            width: 2
          ) : null,
        ),
        child: Center(
          child: AppText(label: label ?? "", color: AppColors.white,),
        ),
      ),
    ).applyPadding(h: 0, v: 5);
  }
}