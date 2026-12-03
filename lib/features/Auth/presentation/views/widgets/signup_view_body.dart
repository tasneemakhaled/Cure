import 'package:cure_app/core/theme/colors.dart';
import 'package:cure_app/core/theme/styles.dart';
import 'package:cure_app/core/utils/constants/app_images.dart';
import 'package:cure_app/core/utils/widgets/custom_button.dart';
import 'package:cure_app/core/utils/widgets/custom_text_form_field.dart';
import 'package:cure_app/features/Auth/presentation/views/widgets/login_google_button.dart';
import 'package:cure_app/features/Auth/presentation/views/widgets/nationality_drop_drown.dart';
import 'package:flutter/material.dart';

class SignupViewBody extends StatelessWidget {
  const SignupViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Image.asset(Assets.assetsImagesLogoLogoBlue),
          Text('Create New Account', style: AppStyles.georgiaRegular16),
          CustomTextFormField(
            hintText: 'FullName',
            prefixIcon: Icon(
              Icons.person,
              color: AppColors.backgroundNeutralDefault,
            ),
          ),
          CustomTextFormField(
            hintText: 'Email',
            prefixIcon: Icon(
              Icons.email,
              color: AppColors.backgroundNeutralDefault,
            ),
          ),
          CustomTextFormField(
            hintText: 'Enter your number',
            prefixIcon: NationalityDropDrown(),
          ),
          CustomButton(
            text: 'Sign up',
            onPressed: () {},
            backgroundColor: AppColors.backgroundPrimaryDefault,
          ),
          GoogleButton(
            onPressed: () {},
            child: Row(
              children: [
                Image.asset(Assets.assetsImagesIconsGoogleIcon),
                Text('Sign up with Google'),
              ],
            ),
          ),
          Row(children: [Text('Already have an account!'), Text('Sign in')]),
        ],
      ),
    );
  }
}
