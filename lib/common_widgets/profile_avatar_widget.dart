import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/design_theme.dart';
import '../constants/theme_constants.dart';

class ProfileAvatarWidget extends StatelessWidget {
  final String initials;
  final double size;
  final Function()? action;
  final Color? bgColor;

  const ProfileAvatarWidget({
    super.key,
    required this.initials,
    this.size = 44,
    this.action,
    this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: action,
      child: Container(
        height: size.spMin,
        width: size.spMin,
        decoration: BoxDecoration(
          color: bgColor ?? context.brand.primary,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            initials,
            style: AppTextStyle.poppinsW600(
              size / 2.4,
              fontColor: AppColors.primaryWhite,
            ),
          ),
        ),
      ),
    );
  }
}
