import 'package:cure_app/core/theme/colors.dart';
import 'package:cure_app/core/theme/styles.dart';
import 'package:cure_app/core/utils/constants/app_images.dart';
import 'package:cure_app/core/utils/widgets/custom_button.dart';
import 'package:cure_app/features/Onboarding/data/models/onboarding_model.dart';
import 'package:cure_app/features/Onboarding/presentation/views/widgets/onboarding_page_view_item.dart';
import 'package:flutter/material.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late PageController pageController;
  var currentIndex = 0;
  List<OnboardingModel> pages = [
    OnboardingModel(
      image: Assets.assetsImagesAssetsAndonboardingpicsOnboarding1,
      title: 'Book Your Appointment Easily',
      subTitle:
          'Choose your preferred doctor, pick a suitable time, and confirm your visit in just a few taps. No calls, no waiting—just simple and fast booking.',
    ),
    OnboardingModel(
      image: Assets.assetsImagesAssetsAndonboardingpicsOnboarding2,
      title: 'Find Doctors Around You',
      subTitle:
          'Quickly discover trusted doctors near your area. Whether you need a general checkup or a specialist, we connect you with nearby clinics for fast and convenient care.',
    ),
  ];
  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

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
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: pageController,
              onPageChanged: (index) {
                currentIndex = index;
                setState(() {});
              },
              itemCount: pages.length,
              itemBuilder: (context, index) {
                return OnboardingPageViewItem(onboardingModel: pages[index]);
              },
            ),
          ),
          Row(
            children: List.generate(pages.length, (index) {
              return AnimatedContainer(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: currentIndex == index
                      ? AppColors.backgroundPrimaryDarker
                      : AppColors.backgroundNeutralLighter,
                ),
                duration: Duration(milliseconds: 300),
                width: currentIndex == index ? 24 : 8,
                height: 8,
              );
            }),
          ),
          CustomButton(
            backgroundColor: AppColors.backgroundPrimaryDefault,
            onPressed: () {
              pageController.nextPage(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeIn,
              );
            },
            text: currentIndex == pages.length - 1 ? 'GetStarted' : 'Next',
          ),
        ],
      ),
    );
  }
}
