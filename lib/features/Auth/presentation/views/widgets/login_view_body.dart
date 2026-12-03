import 'package:cure_app/core/theme/colors.dart';
import 'package:cure_app/core/theme/styles.dart';
import 'package:cure_app/core/utils/constants/app_images.dart';
import 'package:cure_app/core/utils/widgets/custom_button.dart';
import 'package:cure_app/core/utils/widgets/custom_text_form_field.dart';
import 'package:cure_app/features/Auth/presentation/views/widgets/login_google_button.dart';
import 'package:cure_app/features/Auth/presentation/views/widgets/nationality_drop_drown.dart';
import 'package:flutter/material.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(Assets.assetsImagesAssetsAndonboardingpicsLoginPic),
        Text('Enter your phone number', style: AppStyles.georgiaRegular16),
        CustomTextFormField(
          hintText: 'Enter your number',
          prefixIcon: NationalityDropDrown(),
        ),
        CustomButton(
          text: 'Sign in with your Phone Number',
          onPressed: () {},
          backgroundColor: AppColors.backgroundNeutralLighter,
        ),
        Row(children: [Divider(), Text('Or'), Divider()]),
        LoginGoogleButton(
          onPressed: () {},
          child: Row(
            children: [
              Image.asset(Assets.assetsImagesIconsGoogleIcon),
              Text('Sign in with Google'),
            ],
          ),
        ),
        Row(children: [Text('Don’t have an account?'), Text('Sign up')]),
      ],
    );
  }
}
