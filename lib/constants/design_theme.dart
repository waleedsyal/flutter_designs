import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'theme_constants.dart';

/// The brand shades a design is painted with.
class BrandColors extends ThemeExtension<BrandColors> {
  final Color primary;
  final Color secondary;
  final Color tertiary;
  final Color quaternary;

  const BrandColors({
    required this.primary,
    required this.secondary,
    required this.tertiary,
    required this.quaternary,
  });

  static const finly = BrandColors(
    primary: AppColors.primaryBrand,
    secondary: AppColors.secondaryBrand,
    tertiary: AppColors.tertiaryBrand,
    quaternary: AppColors.quaternaryBrand,
  );

  static const healthcarePrimary = Color(0xff066797);

  static const healthcare = BrandColors(
    primary: healthcarePrimary,
    secondary: Color(0xff31B5F7),
    tertiary: Color(0xff9DDCFB),
    quaternary: Color(0xffEBF8FE),
  );

  static const bus = BrandColors(
    primary: Color(0xffC2491D),
    secondary: Color(0xffE8703F),
    tertiary: Color(0xffF9C4AD),
    quaternary: Color(0xffFDEEE7),
  );

  @override
  BrandColors copyWith({
    Color? primary,
    Color? secondary,
    Color? tertiary,
    Color? quaternary,
  }) => BrandColors(
    primary: primary ?? this.primary,
    secondary: secondary ?? this.secondary,
    tertiary: tertiary ?? this.tertiary,
    quaternary: quaternary ?? this.quaternary,
  );

  @override
  BrandColors lerp(BrandColors? other, double t) {
    if (other == null) return this;
    return BrandColors(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      quaternary: Color.lerp(quaternary, other.quaternary, t)!,
    );
  }
}

extension BrandContext on BuildContext {
  BrandColors get brand =>
      Theme.of(this).extension<BrandColors>() ?? BrandColors.finly;
}

class DesignTheme {
  /// The theme of the app shell (splash and gallery).
  static ThemeData get base => ThemeData(
    appBarTheme: const AppBarTheme(
      centerTitle: false,
      surfaceTintColor: Colors.transparent,
      backgroundColor: AppColors.primaryWhite,
      elevation: 0,
      shadowColor: Colors.transparent,
      // Keeps the status bar readable above transparent app bars.
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    scaffoldBackgroundColor: AppColors.primaryWhite,
    canvasColor: AppColors.primaryWhite,
    primaryColor: AppColors.primaryBrand,
    useMaterial3: true,
  );

  static ThemeData of(BrandColors brand) => base.copyWith(
    colorScheme: ColorScheme.fromSeed(
      seedColor: brand.primary,
      primary: brand.primary,
    ),
    primaryColor: brand.primary,
    extensions: [brand],
  );
}
