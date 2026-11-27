import 'package:cure_app/core/theme/colors.dart';
import 'package:cure_app/core/utils/constants/app_images.dart';
import 'package:flutter/material.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.primary,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(),
          Image.asset(Assets.assetsImagesLogoLogoWhite, height: 60, width: 60),
          Spacer(),
          Image.asset(Assets.assetsImagesAssetsonboardingpicsTrailingSplash),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}
