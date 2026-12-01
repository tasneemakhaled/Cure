import 'package:cure_app/core/theme/styles.dart';
import 'package:cure_app/features/Onboarding/data/models/onboarding_model.dart';
import 'package:flutter/material.dart';

class OnboardingPageViewItem extends StatelessWidget {
  const OnboardingPageViewItem({super.key, required this.onboardingModel});
  final OnboardingModel onboardingModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(onboardingModel.image),
        SizedBox(height: 24),
        Text(onboardingModel.title, style: AppStyles.georgiaRegular24),
        SizedBox(height: 12),
        Text(onboardingModel.subTitle, style: AppStyles.montserratMedium16),
      ],
    );
  }
}
