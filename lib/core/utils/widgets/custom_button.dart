import 'package:cure_app/core/theme/colors.dart';
import 'package:cure_app/core/theme/styles.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.text, required this.onPressed});
  final String text;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          backgroundColor: AppColors.backgroundPrimaryDefault,
        ),
        onPressed: onPressed,
        child: Text(text, style: AppStyles.montserratMedium16),
      ),
    );
  }
}
