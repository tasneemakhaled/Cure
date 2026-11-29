import 'package:cure_app/core/constants/app_images.dart';
import 'package:cure_app/core/utils/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class OnboardingViewBody extends StatelessWidget {
  const OnboardingViewBody({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
  });
  final String image, title, subTitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Image.asset(image),
          Text(title),
          Text(subTitle),
          CustomButton(),
        ],
      ),
    );
  }
}
