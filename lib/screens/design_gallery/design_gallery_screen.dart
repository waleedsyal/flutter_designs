import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common_widgets/app_card.dart';
import '../../constants/data_constants.dart';
import '../../constants/design_theme.dart';
import '../../constants/theme_constants.dart';
import '../../models/models.dart';
import '../../utils/routes.dart';

class DesignGalleryScreen extends StatelessWidget {
  const DesignGalleryScreen({super.key});

  static final List<AppDesign> _designs = [
    AppDesign(
      title: 'Finly Wallet',
      subtitle: 'Personal finance, cards & payments',
      icon: Icons.account_balance_wallet_rounded,
      accentColor: AppColors.primaryBrand,
      route: Routes.financeOnboarding,
      tags: ['Charts', 'Multi-step flow', 'Form validation'],
    ),
    AppDesign(
      title: 'Health Care App',
      subtitle: 'Book appointments & chat with specialists',
      icon: Icons.local_hospital_rounded,
      accentColor: BrandColors.healthcare.primary,
      route: Routes.healthcareHome,
      tags: ['Live search', 'Shimmer loading'],
    ),
    AppDesign(
      title: 'Bus Booking',
      subtitle: 'Pick a date, choose a seat & book your ride',
      icon: Icons.directions_bus_filled_rounded,
      accentColor: BrandColors.bus.primary,
      route: Routes.busHome,
      tags: ['Seat map', 'Booking flow'],
    ),
    AppDesign(
      title: 'E-Commerce Store',
      subtitle: 'Live product catalog with hero animations',
      icon: Icons.shopping_bag_rounded,
      accentColor: Color(0xff1F4E79),
      route: Routes.ecommerceProducts,
      tags: ['REST API', 'Hero animation', 'Infinite scroll'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBg,
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.pageSpacingSmall,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20.spMin,
            children: [
              AppSpacing.verticalXSpacing(space: 4),
              Text(Constants.appName, style: AppTextStyle.poppinsW700(28)),
              Text(
                'A collection of app UIs built end-to-end in Flutter.',
                style: AppTextStyle.interW400(
                  14,
                  fontColor: AppColors.secondaryBlack,
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: _designs.length,
                  separatorBuilder:
                      (context, index) => AppSpacing.verticalXSpacing(space: 14),
                  itemBuilder: (context, index) => _designTile(context, _designs[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _designTile(BuildContext context, AppDesign design) {
    return AppCard(
      action: () => Navigator.pushNamed(context, design.route),
      border: Border.all(color: AppColors.mediumStroke),
      child: Row(
        spacing: 14.spMin,
        children: [
          Container(
            height: 52.spMin,
            width: 52.spMin,
            decoration: BoxDecoration(
              color: design.accentColor.withValues(alpha: 0.12),
              borderRadius: AppRoundBorder.circularXpx(pixel: 14),
            ),
            child: Icon(design.icon, color: design.accentColor, size: 26.spMin),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2.spMin,
              children: [
                Text(design.title, style: AppTextStyle.poppinsW600(15)),
                Text(
                  design.subtitle,
                  style: AppTextStyle.interW400(
                    12,
                    fontColor: AppColors.tertiaryBlack,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 6.spMin),
                  child: Wrap(
                    spacing: 6.spMin,
                    runSpacing: 6.spMin,
                    children: [
                      for (final tag in design.tags)
                        _tag(tag, design.accentColor),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: AppColors.tertiaryBlack,
            size: 22.spMin,
          ),
        ],
      ),
    );
  }

  Widget _tag(String label, Color color) => Container(
    padding: EdgeInsets.symmetric(horizontal: 8.spMin, vertical: 2.spMin),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: AppRoundBorder.circularXpx(pixel: 20),
    ),
    child: Text(
      label,
      style: AppTextStyle.interW600(10, fontColor: color),
    ),
  );
}
