import 'package:cure_app/core/constants/app_images.dart';
import 'package:cure_app/core/theme/colors.dart';
import 'package:cure_app/core/theme/styles.dart';
import 'package:cure_app/features/Onboarding/presentation/views/widgets/onboarding_view_body.dart';
import 'package:flutter/material.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Skip',
              style: AppStyles.montserratMedium16.copyWith(
                color: AppColors.textNeutralDarker,
              ),
            ),
          ),
        ],
      ),
      body: OnboardingViewBody(
        image: Assets.assetsImagesAssetsonboardingpicsOnboarding1,
        title: 'Book Your Appointment Easily',
        subTitle:
            'Choose your preferred doctor, pick a suitable time, and confirm your visit in just a few taps. No calls, no waiting—just simple and fast booking.',
      ),
    );
  }
}
