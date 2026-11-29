import 'package:flutter/material.dart';

/// Cure colors, generated from the Figma design tokens
/// (design/design-tokens.tokens.json, exported 29 Nov 2026). Don't edit by hand.
///
/// Two layers, exactly like Figma:
/// 1. **Tokens** (use these in UI): named like Figma's color names.
///    Figma `Text/Neutral/Darker` → `AppColors.textNeutralDarker`.
///    Figma spells "Default" as "Defult"; here it is spelled `Default`.
/// 2. **Primitives**: the raw palette the tokens point to (primary50 … primary900, …).
abstract final class AppColors {
  AppColors._();

  // ================================================================ TOKENS

  // ---------------------------------------------------------------- background
  /// Figma: Background/Primary/Lightest
  static const Color backgroundPrimaryLightest = primary50;

  /// Figma: Background/Primary/Lighter
  static const Color backgroundPrimaryLighter = primary300;

  /// Figma: Background/Primary/Defult
  static const Color backgroundPrimaryDefault = primary500;

  /// Figma: Background/Primary/Darker
  static const Color backgroundPrimaryDarker = primary700;

  /// Figma: Background/Primary/Darkest
  static const Color backgroundPrimaryDarkest = primary900;

  /// Figma: Background/Secondary/Lightest
  static const Color backgroundSecondaryLightest = secondary100;

  /// Figma: Background/Secondary/Lighter
  static const Color backgroundSecondaryLighter = secondary300;

  /// Figma: Background/Secondary/Defult
  static const Color backgroundSecondaryDefault = secondary500;

  /// Figma: Background/Secondary/Darker
  static const Color backgroundSecondaryDarker = secondary700;

  /// Figma: Background/Secondary/Darkest
  static const Color backgroundSecondaryDarkest = secondary900;

  /// Figma: Background/Defult/White
  static const Color backgroundDefaultWhite = white;

  /// Figma: Background/Defult/Black
  static const Color backgroundDefaultBlack = black;

  /// Figma: Background/Neutral/Lightest
  static const Color backgroundNeutralLightest = neutral50;

  /// Figma: Background/Neutral/Lighter
  static const Color backgroundNeutralLighter = neutral300;

  /// Figma: Background/Neutral/Defult
  static const Color backgroundNeutralDefault = neutral500;

  /// Figma: Background/Neutral/Darker
  static const Color backgroundNeutralDarker = neutral700;

  /// Figma: Background/Neutral/Darkest
  static const Color backgroundNeutralDarkest = neutral900;

  /// Figma: Background/Semantic/Success/Lightest
  static const Color backgroundSemanticSuccessLightest = success50;

  /// Figma: Background/Semantic/Success/Lighter
  static const Color backgroundSemanticSuccessLighter = success400;

  /// Figma: Background/Semantic/Success/Defult
  static const Color backgroundSemanticSuccessDefault = success500;

  /// Figma: Background/Semantic/Success/Darker
  static const Color backgroundSemanticSuccessDarker = success700;

  /// Figma: Background/Semantic/Success/Darkest
  static const Color backgroundSemanticSuccessDarkest = success900;

  /// Figma: Background/Semantic/Warning/Lightest
  static const Color backgroundSemanticWarningLightest = warning50;

  /// Figma: Background/Semantic/Warning/Lighter
  static const Color backgroundSemanticWarningLighter = warning300;

  /// Figma: Background/Semantic/Warning/Defult
  static const Color backgroundSemanticWarningDefault = warning500;

  /// Figma: Background/Semantic/Warning/Darker
  static const Color backgroundSemanticWarningDarker = warning700;

  /// Figma: Background/Semantic/Warning/Darkest
  static const Color backgroundSemanticWarningDarkest = warning900;

  /// Figma: Background/Semantic/Error/Lightest
  static const Color backgroundSemanticErrorLightest = error50;

  /// Figma: Background/Semantic/Error/Lighter
  static const Color backgroundSemanticErrorLighter = error300;

  /// Figma: Background/Semantic/Error/Defult
  static const Color backgroundSemanticErrorDefault = error500;

  /// Figma: Background/Semantic/Error/Darker
  static const Color backgroundSemanticErrorDarker = error700;

  /// Figma: Background/Semantic/Error/Darkest
  static const Color backgroundSemanticErrorDarkest = error900;

  /// Figma: Background/Semantic/Info/Lightest
  static const Color backgroundSemanticInfoLightest = info100;

  /// Figma: Background/Semantic/Info/Lighter
  static const Color backgroundSemanticInfoLighter = info300;

  /// Figma: Background/Semantic/Info/Defult
  static const Color backgroundSemanticInfoDefault = info500;

  /// Figma: Background/Semantic/Info/Darker
  static const Color backgroundSemanticInfoDarker = info700;

  /// Figma: Background/Semantic/Info/Darkest
  static const Color backgroundSemanticInfoDarkest = info900;

  // ---------------------------------------------------------------- text
  /// Figma: Text/Primary/Lightest
  static const Color textPrimaryLightest = primary100;

  /// Figma: Text/Primary/Lighter
  static const Color textPrimaryLighter = primary300;

  /// Figma: Text/Primary/Defult
  static const Color textPrimaryDefault = primary500;

  /// Figma: Text/Primary/Darker
  static const Color textPrimaryDarker = primary700;

  /// Figma: Text/Primary/Darkest
  static const Color textPrimaryDarkest = primary900;

  /// Figma: Text/Secondary/Lightest
  static const Color textSecondaryLightest = secondary100;

  /// Figma: Text/Secondary/Lighter
  static const Color textSecondaryLighter = secondary300;

  /// Figma: Text/Secondary/Defult
  static const Color textSecondaryDefault = secondary500;

  /// Figma: Text/Secondary/Darker
  static const Color textSecondaryDarker = secondary700;

  /// Figma: Text/Secondary/Darkest
  static const Color textSecondaryDarkest = secondary900;

  /// Figma: Text/Defult/Black
  static const Color textDefaultBlack = black;

  /// Figma: Text/Defult/White
  static const Color textDefaultWhite = white;

  /// Figma: Text/Neutral/Lightest
  static const Color textNeutralLightest = neutral100;

  /// Figma: Text/Neutral/Lighter
  static const Color textNeutralLighter = neutral300;

  /// Figma: Text/Neutral/Defult
  static const Color textNeutralDefault = neutral500;

  /// Figma: Text/Neutral/Darker
  static const Color textNeutralDarker = neutral700;

  /// Figma: Text/Neutral/Darkest
  static const Color textNeutralDarkest = neutral900;

  /// Figma: Text/Semantic/Success/Lightest
  static const Color textSemanticSuccessLightest = success100;

  /// Figma: Text/Semantic/Success/Lighter
  static const Color textSemanticSuccessLighter = success300;

  /// Figma: Text/Semantic/Success/Defult
  static const Color textSemanticSuccessDefault = success500;

  /// Figma: Text/Semantic/Success/Darker
  static const Color textSemanticSuccessDarker = success700;

  /// Figma: Text/Semantic/Success/Darkest
  static const Color textSemanticSuccessDarkest = success900;

  /// Figma: Text/Semantic/Warning/Lightest
  static const Color textSemanticWarningLightest = warning100;

  /// Figma: Text/Semantic/Warning/Lighter
  static const Color textSemanticWarningLighter = warning300;

  /// Figma: Text/Semantic/Warning/Defult
  static const Color textSemanticWarningDefault = warning500;

  /// Figma: Text/Semantic/Warning/Darker
  static const Color textSemanticWarningDarker = warning700;

  /// Figma: Text/Semantic/Warning/Darkest
  static const Color textSemanticWarningDarkest = warning900;

  /// Figma: Text/Semantic/Error/Lightest
  static const Color textSemanticErrorLightest = error100;

  /// Figma: Text/Semantic/Error/Lighter
  static const Color textSemanticErrorLighter = error300;

  /// Figma: Text/Semantic/Error/Defult
  static const Color textSemanticErrorDefault = error500;

  /// Figma: Text/Semantic/Error/Darker
  static const Color textSemanticErrorDarker = error700;

  /// Figma: Text/Semantic/Error/Darkest
  static const Color textSemanticErrorDarkest = error900;

  /// Figma: Text/Semantic/Info/Lightest
  static const Color textSemanticInfoLightest = info100;

  /// Figma: Text/Semantic/Info/Lighter
  static const Color textSemanticInfoLighter = info300;

  /// Figma: Text/Semantic/Info/Defult
  static const Color textSemanticInfoDefault = info500;

  /// Figma: Text/Semantic/Info/Darker
  static const Color textSemanticInfoDarker = info600;

  /// Figma: Text/Semantic/Info/Darkest
  static const Color textSemanticInfoDarkest = info900;

  // ---------------------------------------------------------------- icon
  /// Figma: Icon/Primary/Lightest
  static const Color iconPrimaryLightest = primary100;

  /// Figma: Icon/Primary/Lighter
  static const Color iconPrimaryLighter = primary300;

  /// Figma: Icon/Primary/Defult
  static const Color iconPrimaryDefault = primary500;

  /// Figma: Icon/Primary/Darker
  static const Color iconPrimaryDarker = primary700;

  /// Figma: Icon/Primary/Darkest
  static const Color iconPrimaryDarkest = primary900;

  /// Figma: Icon/Secondary/Lightest
  static const Color iconSecondaryLightest = secondary100;

  /// Figma: Icon/Secondary/Lighter
  static const Color iconSecondaryLighter = secondary300;

  /// Figma: Icon/Secondary/Defult
  static const Color iconSecondaryDefault = secondary500;

  /// Figma: Icon/Secondary/Darker
  static const Color iconSecondaryDarker = secondary700;

  /// Figma: Icon/Secondary/Darkest
  static const Color iconSecondaryDarkest = secondary900;

  /// Figma: Icon/Defult/Black
  static const Color iconDefaultBlack = black;

  /// Figma: Icon/Defult/White
  static const Color iconDefaultWhite = white;

  /// Figma: Icon/Neutral/Lightest
  static const Color iconNeutralLightest = neutral100;

  /// Figma: Icon/Neutral/Lighter
  static const Color iconNeutralLighter = neutral300;

  /// Figma: Icon/Neutral/Defult
  static const Color iconNeutralDefault = neutral500;

  /// Figma: Icon/Neutral/Darker
  static const Color iconNeutralDarker = neutral700;

  /// Figma: Icon/Neutral/Darkest
  static const Color iconNeutralDarkest = neutral900;

  /// Figma: Icon/Semantic/Success/Lightest
  static const Color iconSemanticSuccessLightest = success100;

  /// Figma: Icon/Semantic/Success/Lighter
  static const Color iconSemanticSuccessLighter = success300;

  /// Figma: Icon/Semantic/Success/Defult
  static const Color iconSemanticSuccessDefault = success500;

  /// Figma: Icon/Semantic/Success/Darker
  static const Color iconSemanticSuccessDarker = success700;

  /// Figma: Icon/Semantic/Success/Darkest
  static const Color iconSemanticSuccessDarkest = success900;

  /// Figma: Icon/Semantic/Warning/Lightest
  static const Color iconSemanticWarningLightest = warning100;

  /// Figma: Icon/Semantic/Warning/Lighter
  static const Color iconSemanticWarningLighter = warning300;

  /// Figma: Icon/Semantic/Warning/Defult
  static const Color iconSemanticWarningDefault = warning500;

  /// Figma: Icon/Semantic/Warning/Darker
  static const Color iconSemanticWarningDarker = warning700;

  /// Figma: Icon/Semantic/Warning/Darkest
  static const Color iconSemanticWarningDarkest = warning900;

  /// Figma: Icon/Semantic/Error/Lightest
  static const Color iconSemanticErrorLightest = error100;

  /// Figma: Icon/Semantic/Error/Lighter
  static const Color iconSemanticErrorLighter = error300;

  /// Figma: Icon/Semantic/Error/Defult
  static const Color iconSemanticErrorDefault = error500;

  /// Figma: Icon/Semantic/Error/Darker
  static const Color iconSemanticErrorDarker = error700;

  /// Figma: Icon/Semantic/Error/Darkest
  static const Color iconSemanticErrorDarkest = error900;

  /// Figma: Icon/Semantic/Info/Lightest
  static const Color iconSemanticInfoLightest = info100;

  /// Figma: Icon/Semantic/Info/Lighter
  static const Color iconSemanticInfoLighter = info300;

  /// Figma: Icon/Semantic/Info/Defult
  static const Color iconSemanticInfoDefault = info500;

  /// Figma: Icon/Semantic/Info/Darker
  static const Color iconSemanticInfoDarker = info700;

  /// Figma: Icon/Semantic/Info/Darkest
  static const Color iconSemanticInfoDarkest = info900;

  // ---------------------------------------------------------------- border
  /// Figma: Border/Primary/Lightest
  static const Color borderPrimaryLightest = primary100;

  /// Figma: Border/Primary/Lighter
  static const Color borderPrimaryLighter = primary300;

  /// Figma: Border/Primary/Defult
  static const Color borderPrimaryDefault = primary500;

  /// Figma: Border/Primary/Darker
  static const Color borderPrimaryDarker = primary700;

  /// Figma: Border/Primary/Darkest
  static const Color borderPrimaryDarkest = primary900;

  /// Figma: Border/Secondary/Lightest
  static const Color borderSecondaryLightest = secondary100;

  /// Figma: Border/Secondary/Lighter
  static const Color borderSecondaryLighter = secondary300;

  /// Figma: Border/Secondary/Defult
  static const Color borderSecondaryDefault = secondary500;

  /// Figma: Border/Secondary/Darker
  static const Color borderSecondaryDarker = secondary700;

  /// Figma: Border/Secondary/Darkest
  static const Color borderSecondaryDarkest = secondary900;

  /// Figma: Border/Defult/White
  static const Color borderDefaultWhite = white;

  /// Figma: Border/Defult/Black
  static const Color borderDefaultBlack = black;

  /// Figma: Border/Neutral/Lightest
  static const Color borderNeutralLightest = neutral50;

  /// Figma: Border/Neutral/Lighter
  static const Color borderNeutralLighter = neutral300;

  /// Figma: Border/Neutral/Defult
  static const Color borderNeutralDefault = neutral500;

  /// Figma: Border/Neutral/Darker
  static const Color borderNeutralDarker = neutral700;

  /// Figma: Border/Neutral/Darkest
  static const Color borderNeutralDarkest = neutral900;

  /// Figma: Border/Semantic/Success/Lightest
  static const Color borderSemanticSuccessLightest = success100;

  /// Figma: Border/Semantic/Success/Lighter
  static const Color borderSemanticSuccessLighter = success300;

  /// Figma: Border/Semantic/Success/Defult
  static const Color borderSemanticSuccessDefault = success500;

  /// Figma: Border/Semantic/Success/Darker
  static const Color borderSemanticSuccessDarker = success700;

  /// Figma: Border/Semantic/Success/Darkest
  static const Color borderSemanticSuccessDarkest = success900;

  /// Figma: Border/Semantic/Warning/Lightest
  static const Color borderSemanticWarningLightest = warning100;

  /// Figma: Border/Semantic/Warning/Lighter
  static const Color borderSemanticWarningLighter = warning300;

  /// Figma: Border/Semantic/Warning/Defult
  static const Color borderSemanticWarningDefault = warning500;

  /// Figma: Border/Semantic/Warning/Darker
  static const Color borderSemanticWarningDarker = warning700;

  /// Figma: Border/Semantic/Warning/Darkest
  static const Color borderSemanticWarningDarkest = warning900;

  /// Figma: Border/Semantic/Error/Lightest
  static const Color borderSemanticErrorLightest = error100;

  /// Figma: Border/Semantic/Error/Lighter
  static const Color borderSemanticErrorLighter = error300;

  /// Figma: Border/Semantic/Error/Defult
  static const Color borderSemanticErrorDefault = error500;

  /// Figma: Border/Semantic/Error/Darker
  static const Color borderSemanticErrorDarker = error700;

  /// Figma: Border/Semantic/Error/Darkest
  static const Color borderSemanticErrorDarkest = error900;

  /// Figma: Border/Semantic/Info/Lightest
  static const Color borderSemanticInfoLightest = info100;

  /// Figma: Border/Semantic/Info/Lighter
  static const Color borderSemanticInfoLighter = info300;

  /// Figma: Border/Semantic/Info/Defult
  static const Color borderSemanticInfoDefault = info500;

  /// Figma: Border/Semantic/Info/Darker
  static const Color borderSemanticInfoDarker = info700;

  /// Figma: Border/Semantic/Info/Darkest
  static const Color borderSemanticInfoDarkest = info900;

  // ============================================================ PRIMITIVES

  // primary
  static const Color primary50 = Color(0xFFE8EFF8);
  static const Color primary100 = Color(0xFFB6CDE9);
  static const Color primary200 = Color(0xFF93B4DE);
  static const Color primary300 = Color(0xFF6292CF);
  static const Color primary400 = Color(0xFF437DC6);
  static const Color primary500 = Color(0xFF145DB8);
  static const Color primary600 = Color(0xFF1255A7);
  static const Color primary700 = Color(0xFF0E4283);
  static const Color primary800 = Color(0xFF0B3365);
  static const Color primary900 = Color(0xFF08274D);

  // secondary
  static const Color secondary50 = Color(0xFFE6E8EA);
  static const Color secondary100 = Color(0xFFB2B7BE);
  static const Color secondary200 = Color(0xFF8C949E);
  static const Color secondary300 = Color(0xFF586372);
  static const Color secondary400 = Color(0xFF374556);
  static const Color secondary500 = Color(0xFF05162C);
  static const Color secondary600 = Color(0xFF051428);
  static const Color secondary700 = Color(0xFF04101F);
  static const Color secondary800 = Color(0xFF030C18);
  static const Color secondary900 = Color(0xFF020912);

  // neutral
  static const Color black = Color(0xFF000000);
  static const Color neutral50 = Color(0xFFF5F6F7);
  static const Color neutral100 = Color(0xFFDFE2E5);
  static const Color neutral200 = Color(0xFFD0D4D8);
  static const Color neutral300 = Color(0xFFBBC1C7);
  static const Color neutral400 = Color(0xFFADB5BC);
  static const Color neutral500 = Color(0xFF99A2AB);
  static const Color neutral600 = Color(0xFF8B939C);
  static const Color neutral700 = Color(0xFF6D7379);
  static const Color neutral800 = Color(0xFF54595E);
  static const Color neutral900 = Color(0xFF404448);
  static const Color white = Color(0xFFFFFFFF);

  // success
  static const Color success50 = Color(0xFFEDF7EE);
  static const Color success100 = Color(0xFFC8E6C9);
  static const Color success200 = Color(0xFFADDAAF);
  static const Color success300 = Color(0xFF87C98A);
  static const Color success400 = Color(0xFF70BF73);
  static const Color success500 = Color(0xFF4CAF50);
  static const Color success600 = Color(0xFF459F49);
  static const Color success700 = Color(0xFF367C39);
  static const Color success800 = Color(0xFF2A602C);
  static const Color success900 = Color(0xFF204A22);

  // warning
  static const Color warning50 = Color(0xFFFFF6E9);
  static const Color warning100 = Color(0xFFFFE4BC);
  static const Color warning200 = Color(0xFFFFD79B);
  static const Color warning300 = Color(0xFFFFC46E);
  static const Color warning400 = Color(0xFFFFB951);
  static const Color warning500 = Color(0xFFFFA726);
  static const Color warning600 = Color(0xFFE89823);
  static const Color warning700 = Color(0xFFB5771B);
  static const Color warning800 = Color(0xFF8C5C15);
  static const Color warning900 = Color(0xFF6B4610);

  // error
  static const Color error50 = Color(0xFFFFEDED);
  static const Color error100 = Color(0xFFFEC7C8);
  static const Color error200 = Color(0xFFFEACAE);
  static const Color error300 = Color(0xFFFD8688);
  static const Color error400 = Color(0xFFFD6F71);
  static const Color error500 = Color(0xFFFC4B4E);
  static const Color error600 = Color(0xFFE54447);
  static const Color error700 = Color(0xFFB33537);
  static const Color error800 = Color(0xFF8B292B);
  static const Color error900 = Color(0xFF6A2021);

  // info
  static const Color info50 = Color(0xFFE8F4FC);
  static const Color info100 = Color(0xFFB6DDF6);
  static const Color info200 = Color(0xFF93CCF2);
  static const Color info300 = Color(0xFF62B5EC);
  static const Color info400 = Color(0xFF43A6E9);
  static const Color info500 = Color(0xFF1490E3);
  static const Color info600 = Color(0xFF1283CF);
  static const Color info700 = Color(0xFF0E66A1);
  static const Color info800 = Color(0xFF0B4F7D);
  static const Color info900 = Color(0xFF083C5F);
}
