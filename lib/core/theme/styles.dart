import 'package:flutter/material.dart';

/// Cure text styles, generated from the Figma design tokens
/// (design/design-tokens.tokens.json, exported 29 Nov 2026).
///
/// WHAT ARE 400 AND 500? "Weight" = how THICK the letters are (0–900).
///   400 = Regular (normal text)       → name has "Regular" → FontWeight.w400
///   500 = Medium  (a bit thicker)     → name has "Medium"  → FontWeight.w500
///   (for reference: 300 Light, 600 SemiBold, 700 Bold — Cure doesn't use them)
///
/// HOW TO PICK THE STYLE: click the text in Figma → Typography panel, read 3 things:
///   Font (Georgia / Montserrat) + Weight (400 / 500) + Size (or the style name):
///     Georgia/Heading 3, Weight 400, (size 24)  →  AppStyles.georgiaRegular24
///     Montserrat Medium, Weight 500, Size 16    →  AppStyles.montserratMedium16
///     Montserrat Regular, Weight 400, Size 14   →  AppStyles.montserratRegular14
///   Then read Colors in the same panel, e.g. Text/Secondary/Defult
///     →  .copyWith(color: AppColors.textSecondaryDefault)
///   Horizontal align Center → textAlign: TextAlign.center on the Text widget.
///
/// Figma style names → size:
///   heading 1      = 40
///   heading 2      = 32
///   heading 3      = 24
///   subheading     = 20
///   button         = 16
///   caption        = 14
///   small caption  = 12
///
/// Only family + weight + size (no height, no color). Add color where you use it:
/// `AppStyles.montserratMedium16.copyWith(color: AppColors.textNeutralDarker)`.
abstract final class AppStyles {
  AppStyles._();

  /// Body font (Figma "family body").
  static const String montserrat = 'Montserrat';

  /// Title font (Figma "family title" = Georgia). Georgia's license doesn't allow
  /// bundling it in an app, so we ship Gelasio: a free font made to match Georgia.
  static const String georgia = 'Gelasio';

  // georgia  (Georgia Regular 400)
  static const TextStyle georgiaRegular40 = TextStyle(
    fontFamily: georgia,
    fontSize: 40,
    fontWeight: FontWeight.w400,
  ); // heading 1
  static const TextStyle georgiaRegular32 = TextStyle(
    fontFamily: georgia,
    fontSize: 32,
    fontWeight: FontWeight.w400,
  ); // heading 2
  static const TextStyle georgiaRegular24 = TextStyle(
    fontFamily: georgia,
    fontSize: 24,
    fontWeight: FontWeight.w400,
  ); // heading 3
  static const TextStyle georgiaRegular20 = TextStyle(
    fontFamily: georgia,
    fontSize: 20,
    fontWeight: FontWeight.w400,
  ); // subheading
  static const TextStyle georgiaRegular16 = TextStyle(
    fontFamily: georgia,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  ); // button
  static const TextStyle georgiaRegular14 = TextStyle(
    fontFamily: georgia,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  ); // caption
  static const TextStyle georgiaRegular12 = TextStyle(
    fontFamily: georgia,
    fontSize: 12,
    fontWeight: FontWeight.w400,
  ); // smal caption

  // montserrat  (Montserrat Regular 400)
  static const TextStyle montserratRegular40 = TextStyle(
    fontFamily: montserrat,
    fontSize: 40,
    fontWeight: FontWeight.w400,
  ); // heading 1
  static const TextStyle montserratRegular32 = TextStyle(
    fontFamily: montserrat,
    fontSize: 32,
    fontWeight: FontWeight.w400,
  ); // heading 2
  static const TextStyle montserratRegular24 = TextStyle(
    fontFamily: montserrat,
    fontSize: 24,
    fontWeight: FontWeight.w400,
  ); // heading 3
  static const TextStyle montserratRegular20 = TextStyle(
    fontFamily: montserrat,
    fontSize: 20,
    fontWeight: FontWeight.w400,
  ); // subheading
  static const TextStyle montserratRegular16 = TextStyle(
    fontFamily: montserrat,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  ); // button
  static const TextStyle montserratRegular14 = TextStyle(
    fontFamily: montserrat,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  ); // caption
  static const TextStyle montserratRegular12 = TextStyle(
    fontFamily: montserrat,
    fontSize: 12,
    fontWeight: FontWeight.w400,
  ); // small caption

  // montserrat ' medium'  (Montserrat Medium 500)
  static const TextStyle montserratMedium40 = TextStyle(
    fontFamily: montserrat,
    fontSize: 40,
    fontWeight: FontWeight.w500,
  ); // heading 1
  static const TextStyle montserratMedium32 = TextStyle(
    fontFamily: montserrat,
    fontSize: 32,
    fontWeight: FontWeight.w500,
  ); // heading 2
  static const TextStyle montserratMedium24 = TextStyle(
    fontFamily: montserrat,
    fontSize: 24,
    fontWeight: FontWeight.w500,
  ); // heading 3
  static const TextStyle montserratMedium20 = TextStyle(
    fontFamily: montserrat,
    fontSize: 20,
    fontWeight: FontWeight.w500,
  ); // subheading
  static const TextStyle montserratMedium16 = TextStyle(
    fontFamily: montserrat,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  ); // button
  static const TextStyle montserratMedium14 = TextStyle(
    fontFamily: montserrat,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  ); // caption
  static const TextStyle montserratMedium12 = TextStyle(
    fontFamily: montserrat,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  ); // small caption

  /// For a size the design system doesn't have (e.g. the OTP keypad digits, 25).
  static TextStyle custom({
    required double size,
    String family = montserrat,
    FontWeight weight = FontWeight.w400,
  }) => TextStyle(fontFamily: family, fontSize: size, fontWeight: weight);
}
