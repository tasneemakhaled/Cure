import 'package:cure_app/core/constants/app_images.dart';
import 'package:cure_app/core/theme/styles.dart';
import 'package:flutter/material.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(Assets.assetsImagesAssetsOnboardingPicsLoginPic),
        Text('Enter your phone number', style: AppStyles.georgiaRegular16),
      ],
    );
  }
}
