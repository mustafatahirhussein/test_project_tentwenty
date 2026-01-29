import 'package:flutter/material.dart';
import 'package:test_project_tentwenty/core/theme/app_colors.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        strokeWidth: 2,
        backgroundColor: AppColors.navigationBar,
      ),
    );
  }
}