import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common_widgets/app_card.dart';
import '../../common_widgets/round_action_button.dart';
import '../../constants/data_constants.dart';
import '../../constants/design_theme.dart';
import '../../constants/enums.dart';
import '../../constants/theme_constants.dart';
import '../../models/models.dart';
import '../../utils/extensions.dart';
import '../../utils/routes.dart';

class BusBookingSuccessScreen extends StatelessWidget {
  final Bus bus;
  final BusSeat seat;

  const BusBookingSuccessScreen({
    super.key,
    required this.bus,
    required this.seat,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryWhite,
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.pageSpacingSmall,
          child: Column(
            children: [
              const Spacer(),
              Container(
                height: 96.spMin,
                width: 96.spMin,
                decoration: BoxDecoration(
                  color: AppColors.successChipBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_rounded,
                  color: AppColors.successChip,
                  size: 48.spMin,
                ),
              ),
              AppSpacing.verticalXSpacing(space: 24),
              Text('Booking Confirmed!', style: AppTextStyle.poppinsW700(22)),
              AppSpacing.verticalXSpacing(space: 8),
              Text(
                'Seat ${seat.seatNumber} on ${bus.operatorName} is booked for you.',
                style: AppTextStyle.interW400(
                  14,
                  fontColor: AppColors.secondaryBlack,
                ),
                textAlign: TextAlign.center,
              ),
              AppSpacing.verticalXSpacing(space: 24),
              AppCard(
                border: Border.all(color: AppColors.mediumStroke),
                child: Column(
                  children: [
                    _row('Route', '${bus.from} → ${bus.to}'),
                    _divider,
                    _row('Departure', bus.departureTime),
                    _divider,
                    _row('Seat', seat.seatNumber),
                    _divider,
                    _row('Passenger', seat.gender?.title ?? '-'),
                    _divider,
                    _row(
                      'Total Paid',
                      (bus.price + Constants.busServiceFee).currency,
                      valueColor: context.brand.primary,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              RoundActionButton(
                text: 'Back to Home',
                action:
                    () => Navigator.popUntil(
                      context,
                      ModalRoute.withName(Routes.busHome),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget get _divider => Divider(height: 20.spMin, color: AppColors.mediumStroke);

  Widget _row(String label, String value, {Color? valueColor}) => Padding(
    padding: EdgeInsets.symmetric(vertical: 2.spMin),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyle.interW400(13, fontColor: AppColors.tertiaryBlack),
        ),
        Text(
          value,
          style: AppTextStyle.interW600(
            13,
            fontColor: valueColor ?? AppColors.primaryBlack,
          ),
        ),
      ],
    ),
  );
}
