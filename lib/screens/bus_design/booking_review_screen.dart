import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../common_widgets/app_card.dart';
import '../../common_widgets/custom_appbar.dart';
import '../../common_widgets/round_action_button.dart';
import '../../constants/data_constants.dart';
import '../../constants/design_theme.dart';
import '../../constants/enums.dart';
import '../../constants/theme_constants.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../utils/extensions.dart';
import '../../utils/routes.dart';

class BusBookingReviewScreen extends StatelessWidget {
  final Bus bus;

  const BusBookingReviewScreen({super.key, required this.bus});

  @override
  Widget build(BuildContext context) {
    return Consumer<BusProvider>(
      builder: (context, provider, _) {
        final seat = provider.selectedSeat(bus);
        final total = bus.price + Constants.busServiceFee;
        return Scaffold(
          backgroundColor: AppColors.primaryWhite,
          appBar: const CustomAppbar(title: 'Review Booking'),
          body: SafeArea(
            top: false,
            child: Padding(
              padding: AppSpacing.pageSpacingSmall,
              child: Column(
                children: [
                  Expanded(
                    child: Column(
                      spacing: 16.spMin,
                      children: [
                        AppCard(
                          border: Border.all(color: AppColors.mediumStroke),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 8.spMin,
                            children: [
                              Text(
                                bus.operatorName,
                                style: AppTextStyle.poppinsW600(15),
                              ),
                              Text(
                                bus.busType,
                                style: AppTextStyle.interW400(
                                  12,
                                  fontColor: AppColors.tertiaryBlack,
                                ),
                              ),
                              Divider(
                                height: 20.spMin,
                                color: AppColors.mediumStroke,
                              ),
                              _row('Route', '${bus.from} → ${bus.to}'),
                              _row('Date', provider.selectedDate.format()),
                              _row('Departure', bus.departureTime),
                              _row('Arrival', bus.arrivalTime),
                            ],
                          ),
                        ),
                        AppCard(
                          border: Border.all(color: AppColors.mediumStroke),
                          child: Row(
                            children: [
                              Container(
                                height: 44.spMin,
                                width: 44.spMin,
                                decoration: BoxDecoration(
                                  color: (seat?.gender?.color ??
                                          context.brand.primary)
                                      .withValues(alpha: 0.12),
                                  borderRadius: AppRoundBorder.circularXpx(
                                    pixel: 12,
                                  ),
                                ),
                                child: Icon(
                                  seat?.gender?.icon ?? Icons.event_seat_rounded,
                                  color:
                                      seat?.gender?.color ??
                                      context.brand.primary,
                                ),
                              ),
                              AppSpacing.horizontalXSpacing(space: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Seat ${seat?.seatNumber ?? '-'}',
                                      style: AppTextStyle.interW600(14),
                                    ),
                                    Text(
                                      seat?.gender?.title ?? 'Passenger',
                                      style: AppTextStyle.interW400(
                                        12,
                                        fontColor: AppColors.tertiaryBlack,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        AppCard(
                          border: Border.all(color: AppColors.mediumStroke),
                          child: Column(
                            children: [
                              _row('Ticket Price', bus.price.currency),
                              _divider,
                              _row(
                                'Service Fee',
                                Constants.busServiceFee.currency,
                              ),
                              _divider,
                              _row(
                                'Total',
                                total.currency,
                                valueColor: context.brand.primary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  RoundActionButton(
                    text: 'Confirm Booking',
                    isLoading: provider.isBooking,
                    action:
                        seat == null
                            ? null
                            : () async {
                              final bookedSeat = seat;
                              await provider.confirmBooking(bus);
                              if (!context.mounted) return;
                              Navigator.pushNamed(
                                context,
                                Routes.busBookingSuccess,
                                arguments: {'bus': bus, 'seat': bookedSeat},
                              );
                            },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget get _divider => Divider(height: 24.spMin, color: AppColors.mediumStroke);

  Widget _row(String label, String value, {Color? valueColor}) => Padding(
    padding: EdgeInsets.symmetric(vertical: 4.spMin),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyle.interW400(14, fontColor: AppColors.tertiaryBlack),
        ),
        Text(
          value,
          style: AppTextStyle.interW600(
            14,
            fontColor: valueColor ?? AppColors.primaryBlack,
          ),
        ),
      ],
    ),
  );
}
