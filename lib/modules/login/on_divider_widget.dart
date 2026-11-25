import 'package:flutter/material.dart';
import 'package:watch4me/core/theme/app_colors.dart';

class OnDividerWidget extends StatelessWidget {
  const OnDividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: AppColors.stroke, thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'or',
            style: TextStyle(color: AppColors.muted, fontSize: 14),
          ),
        ),
        Expanded(child: Divider(color: AppColors.stroke, thickness: 1)),
      ],
    );
  }
}
