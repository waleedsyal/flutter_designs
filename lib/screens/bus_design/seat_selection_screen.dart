import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../common_widgets/custom_appbar.dart';
import '../../common_widgets/round_action_button.dart';
import '../../constants/enums.dart';
import '../../constants/design_theme.dart';
import '../../constants/theme_constants.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../utils/extensions.dart';
import '../../utils/routes.dart';

class BusSeatSelectionScreen extends StatelessWidget {
  final Bus bus;

  const BusSeatSelectionScreen({super.key, required this.bus});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryWhite,
      appBar: const CustomAppbar(title: 'Select Seat'),
      body: SafeArea(
        top: false,
        child: Consumer<BusProvider>(
          builder: (context, provider, _) {
            final seats = provider.seatsFor(bus);
            final selectedSeat = provider.selectedSeat(bus);
            final brand = context.brand;
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: AppSpacing.pageSpacingSmall,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 16.spMin,
                      children: [
                        _tripSummary(brand),
                        _genderToggle(provider),
                        _legend(brand),
                        _seatMap(provider, seats, brand),
                      ],
                    ),
                  ),
                ),
                _bottomBar(context, selectedSeat),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _tripSummary(BrandColors brand) {
    return Container(
      padding: EdgeInsets.all(14.spMin),
      decoration: BoxDecoration(
        color: AppColors.screenBg,
        borderRadius: AppRoundBorder.circularXpx(pixel: 14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2.spMin,
              children: [
                Text(bus.operatorName, style: AppTextStyle.poppinsW600(14)),
                Text(
                  '${bus.from} → ${bus.to} • ${bus.departureTime}',
                  style: AppTextStyle.interW400(
                    12,
                    fontColor: AppColors.tertiaryBlack,
                  ),
                ),
              ],
            ),
          ),
          Text(
            bus.price.currency,
            style: AppTextStyle.poppinsW600(
              16,
              fontColor: brand.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _genderToggle(BusProvider provider) {
    return Row(
      spacing: 10.spMin,
      children:
          SeatGender.values.map((gender) {
            final isSelected = provider.selectedGender == gender;
            return Expanded(
              child: GestureDetector(
                onTap: () => provider.setGender(gender),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10.spMin),
                  decoration: BoxDecoration(
                    color:
                        isSelected
                            ? gender.color.withValues(alpha: 0.12)
                            : AppColors.primaryWhite,
                    border: Border.all(
                      color:
                          isSelected ? gender.color : AppColors.mediumStroke,
                    ),
                    borderRadius: AppRoundBorder.circularXpx(pixel: 12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 6.spMin,
                    children: [
                      Icon(gender.icon, color: gender.color, size: 18.spMin),
                      Text(
                        gender.title,
                        style: AppTextStyle.interW600(
                          13,
                          fontColor:
                              isSelected
                                  ? gender.color
                                  : AppColors.tertiaryBlack,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
    );
  }

  Widget _legend(BrandColors brand) {
    Widget item(Color color, String label, {bool outline = false}) => Row(
      spacing: 6.spMin,
      children: [
        Container(
          height: 14.spMin,
          width: 14.spMin,
          decoration: BoxDecoration(
            color: outline ? AppColors.primaryWhite : color,
            border: Border.all(
              color: outline ? AppColors.mediumStroke : color,
            ),
            borderRadius: AppRoundBorder.circularXpx(pixel: 4),
          ),
        ),
        Text(
          label,
          style: AppTextStyle.interW400(11, fontColor: AppColors.tertiaryBlack),
        ),
      ],
    );

    return Wrap(
      spacing: 16.spMin,
      runSpacing: 8.spMin,
      children: [
        item(AppColors.primaryWhite, 'Available', outline: true),
        item(brand.primary, 'Selected'),
        item(SeatGender.male.color, 'Booked (M)'),
        item(SeatGender.female.color, 'Booked (F)'),
      ],
    );
  }

  Widget _seatMap(
    BusProvider provider,
    List<BusSeat> seats,
    BrandColors brand,
  ) {
    final rows = <int, List<BusSeat>>{};
    for (final seat in seats) {
      final row = int.parse(
        seat.seatNumber.substring(0, seat.seatNumber.length - 1),
      );
      rows.putIfAbsent(row, () => []).add(seat);
    }
    return Container(
      padding: EdgeInsets.all(16.spMin),
      decoration: BoxDecoration(
        color: AppColors.screenBg,
        borderRadius: AppRoundBorder.circularXpx(pixel: 16),
      ),
      child: Column(
        spacing: 10.spMin,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Icon(
              Icons.airline_seat_recline_normal_rounded,
              color: AppColors.tertiaryBlack,
              size: 20.spMin,
            ),
          ),
          ...rows.entries.map(
            (entry) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 8.spMin,
                  children:
                      entry.value
                          .take(2)
                          .map((seat) => _seatBox(provider, seat, brand))
                          .toList(),
                ),
                SizedBox(width: 24.spMin),
                Row(
                  spacing: 8.spMin,
                  children:
                      entry.value
                          .skip(2)
                          .map((seat) => _seatBox(provider, seat, brand))
                          .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _seatBox(BusProvider provider, BusSeat seat, BrandColors brand) {
    Color bgColor = AppColors.primaryWhite;
    Color borderColor = AppColors.mediumStroke;
    Color textColor = AppColors.secondaryBlack;

    if (seat.status == SeatStatus.selected) {
      bgColor = brand.primary;
      borderColor = brand.primary;
      textColor = AppColors.primaryWhite;
    } else if (seat.status == SeatStatus.booked && seat.gender != null) {
      bgColor = seat.gender!.color;
      borderColor = seat.gender!.color;
      textColor = AppColors.primaryWhite;
    }

    return GestureDetector(
      onTap:
          seat.status == SeatStatus.booked
              ? null
              : () => provider.toggleSeat(bus, seat),
      child: Container(
        height: 36.spMin,
        width: 36.spMin,
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(color: borderColor),
          borderRadius: AppRoundBorder.circularXpx(pixel: 8),
        ),
        child: Center(
          child: Text(
            seat.seatNumber,
            style: AppTextStyle.interW600(10, fontColor: textColor),
          ),
        ),
      ),
    );
  }

  Widget _bottomBar(BuildContext context, BusSeat? selectedSeat) {
    return Container(
      padding: AppSpacing.pageSpacingSmall,
      decoration: BoxDecoration(
        color: AppColors.primaryWhite,
        border: Border(top: BorderSide(color: AppColors.mediumStroke)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          spacing: 12.spMin,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selectedSeat == null
                        ? 'No seat selected'
                        : 'Seat ${selectedSeat.seatNumber}',
                    style: AppTextStyle.poppinsW600(14),
                  ),
                  Text(
                    bus.price.currency,
                    style: AppTextStyle.interW400(
                      12,
                      fontColor: AppColors.tertiaryBlack,
                    ),
                  ),
                ],
              ),
            ),
            RoundActionButton(
              text: 'Continue',
              haveLowestWidth: true,
              height: 46,
              bgColor:
                  selectedSeat == null
                      ? AppColors.disabledColor
                      : context.brand.primary,
              action:
                  selectedSeat == null
                      ? null
                      : () => Navigator.pushNamed(
                        context,
                        Routes.busBookingReview,
                        arguments: bus,
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
