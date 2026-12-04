import 'package:flutter/material.dart';

// abstract class AppColors {
//   static const Color primaryColor = Color(0xff1B5E37);
//   static const Color primaryFixed = Color(0xff5DB957);
//   static const Color primaryContainer = Color(0xffEBF9F1);

//   static const Color secondryColor = Color(0xffF4A91F);
//   static const Color secondaryContainer = Color(0xffF8C76D);

//   static const Color whitebackground = Colors.white;

//   static const Color iconEnabledColor = Color(
//     0xffEEEEEE,
//   ); // for bottomNavigationBar (activeIcon)
//   static const Color iconArrowBorder = Color(0xffF1F1F5);
//   static const Color surfaceDark = Colors.black;
//   static const Color numberInputFillColor = Color(0xffF9FAFA);
//   static const Color textFieldBorderColor = Color(0xffE6E9EA);
//   static const Color bottonColorBorder = Color(0xffDDDFDF);
//   static const Color textFieldErrorBorderColor = Colors.red;
//   static const Color hintTextFieldColor = Color(0xff949D9E);
//   static const Color passwordVisibleIconColor = Color(0xffC9CECF);
//   static const Color backgroundColorImage = Color(0xffF3F5F7);
//   static const Color transparent = Colors.transparent;
//   static const Color paymentOptionBorder = Color(0xffD6DCE5);
//   static const Color lightBackground = Color(0xFFF8F9FA);
//   static const Color numberOfOrderText = Color(0xff4E5556);
//   static const Color dividerColor = Color(0xffDDDFDF);
//   static const Color forgetPasswordTextColor = Color(0xff616A6B);
//   static const Color itemDetailsInfoBoxColor = Color(0xff979899);
// }

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primaryDark,
    required this.primaryLight,
    required this.primarySurface,
    required this.primaryBorder,
    required this.textBody,
    required this.textHint,
    required this.navItemActiveBg,
    required this.primaryContainerLight,
    required this.dividerColor,
  });

  // 1.1 Brand Extras
  final Color primaryDark;
  final Color primaryLight;
  final Color primaryContainerLight;

  final Color primarySurface;
  final Color primaryBorder;

  // 1.3 Text Extras
  final Color textBody;
  final Color textHint;

  final Color navItemActiveBg;

  final Color dividerColor;

  static const light = AppColors(

    dividerColor: Color(0xFFF2F3F3),

    primarySurface: Color(0xFFECFDF5),
    primaryBorder: Color(0xFF6EE7B7),
    primaryDark: Color(0xFF23AA49),
    textBody: Color(0xFF334155),
    textHint: Color(0xFF949D9E),
    primaryLight: Color(0xFF5DB957),
    navItemActiveBg: Color(0xFFEEEEEE),
    primaryContainerLight: Color(0xFFEBF9F1),
  );

  static const dark = AppColors(
    dividerColor: Color(0xFFF2F3F3),

    primarySurface: Color(0xFFECFDF5),
    primaryBorder: Color(0xFF6EE7B7),
    primaryDark: Color(0xFF23AA49),
    textBody: Color(0xFF334155),
    textHint: Color(0xFF949D9E),
    primaryLight: Color(0xFF5DB957),
    navItemActiveBg: Color(0xFFEEEEEE),
    primaryContainerLight: Color(0xFFEBF9F1),
  );

  @override
  AppColors copyWith({
    Color? primaryDark,
    Color? primaryLight,
    Color? primarySurface,
    Color? primaryBorder,
    Color? textBody,
    Color? textHint,
    Color? ordersIconBg,
    Color? featuredIconBg,
    Color? notificationsIconBg,
    Color? navItemActiveBg,
    Color? primaryContainerLight,
    Color? manageAdminsBg,
    Color? dividerColor,
  }) {
    return AppColors(
      primaryDark: primaryDark ?? this.primaryDark,
      primaryLight: primaryLight ?? this.primaryLight,
      primarySurface: primarySurface ?? this.primarySurface,
      primaryBorder: primaryBorder ?? this.primaryBorder,
      textBody: textBody ?? this.textBody,
      textHint: textHint ?? this.textHint,
      navItemActiveBg: navItemActiveBg ?? this.navItemActiveBg,
      primaryContainerLight:
          primaryContainerLight ?? this.primaryContainerLight,
      dividerColor: dividerColor ?? this.dividerColor,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      primarySurface: Color.lerp(primarySurface, other.primarySurface, t)!,
      primaryBorder: Color.lerp(primaryBorder, other.primaryBorder, t)!,
      textBody: Color.lerp(textBody, other.textBody, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      navItemActiveBg: Color.lerp(navItemActiveBg, other.navItemActiveBg, t)!,
      primaryContainerLight: Color.lerp(
        primaryContainerLight,
        other.primaryContainerLight,
        t,
      )!,
      dividerColor: Color.lerp(dividerColor, other.dividerColor, t)!,
    );
  }
}

extension ThemeShortcuts on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
