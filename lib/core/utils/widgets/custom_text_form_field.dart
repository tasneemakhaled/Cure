import 'package:cure_app/core/theme/colors.dart';
import 'package:cure_app/core/theme/styles.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
  });
  final String hintText;
  final Widget prefixIcon;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        hintText: hintText,
        hintStyle: AppStyles.montserratMedium16.copyWith(
          color: AppColors.backgroundDefaultWhite,
        ),
      ),
    );
  }
}
