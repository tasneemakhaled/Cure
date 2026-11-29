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
      body: OnboardingViewBody(),
    );
  }
}
