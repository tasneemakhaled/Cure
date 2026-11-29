import 'package:cure_app/core/constants/app_images.dart';
import 'package:flutter/material.dart';

class OnboardingViewBody extends StatelessWidget {
  const OnboardingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Image.asset(Assets.assetsImagesAssetsonboardingpicsOnboarding1),
        ],
      ),
    );
  }
}
