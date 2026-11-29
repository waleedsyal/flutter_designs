import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../common_widgets/app_card.dart';
import '../../common_widgets/custom_appbar.dart';
import '../../common_widgets/round_action_button.dart';
import '../../common_widgets/shimmer_container.dart';
import '../../constants/design_theme.dart';
import '../../constants/theme_constants.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../utils/extensions.dart';
import '../../utils/routes.dart';

class BusHomeScreen extends StatefulWidget {
  const BusHomeScreen({super.key});

  @override
  State<BusHomeScreen> createState() => _BusHomeScreenState();
}

class _BusHomeScreenState extends State<BusHomeScreen> {
  late BusProvider busProvider;
  late final List<DateTime> _dates;

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    _dates = List.generate(
      14,
      (index) => DateTime(today.year, today.month, today.day + index),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      busProvider.fetchBuses(_dates.first);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    busProvider = Provider.of<BusProvider>(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBg,
      appBar: const CustomAppbar(title: 'Bus Booking'),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: AppSpacing.pageSpacingSmall,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16.spMin,
            children: [
              AppCard(
                bgColor: context.brand.primary,
                child: Row(
                  spacing: 12.spMin,
                  children: [
                    Icon(
                      Icons.directions_bus_filled_rounded,
                      color: AppColors.primaryWhite,
                      size: 28.spMin,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 2.spMin,
                        children: [
                          Text(
                            'New York → Boston',
                            style: AppTextStyle.poppinsW600(
                              16,
                              fontColor: AppColors.primaryWhite,
                            ),
                          ),
                          Text(
                            'Pick a date to see available buses',
                            style: AppTextStyle.interW400(
                              12,
                              fontColor: AppColors.primaryWhite.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 68.spMin,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _dates.length,
                  separatorBuilder: (context, index) => SizedBox(width: 10.spMin),
                  itemBuilder: (context, index) => _dateTile(_dates[index]),
                ),
              ),
              Expanded(
                child:
                    busProvider.isLoading
                        ? ListView.separated(
                          itemCount: 4,
                          separatorBuilder:
                              (context, index) =>
                                  AppSpacing.verticalXSpacing(space: 12),
                          itemBuilder:
                              (context, index) => ShimmerContainer(
                                width: double.infinity,
                                height: 150,
                                borderRadius: AppRoundBorder.circularXpx(
                                  pixel: 16,
                                ),
                              ),
                        )
                        : ListView.separated(
                          itemCount: busProvider.buses.length,
                          separatorBuilder:
                              (context, index) =>
                                  AppSpacing.verticalXSpacing(space: 12),
                          itemBuilder:
                              (context, index) =>
                                  _busTile(busProvider.buses[index]),
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dateTile(DateTime date) {
    final isSelected = _isSameDay(date, busProvider.selectedDate);
    return GestureDetector(
      onTap: () => busProvider.selectDate(date),
      child: Container(
        width: 56.spMin,
        decoration: BoxDecoration(
          color: isSelected ? context.brand.primary : AppColors.primaryWhite,
          borderRadius: AppRoundBorder.circularXpx(pixel: 14),
          border: Border.all(
            color:
                isSelected ? context.brand.primary : AppColors.mediumStroke,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 2.spMin,
          children: [
            Text(
              date.format(format: 'E'),
              style: AppTextStyle.interW400(
                11,
                fontColor:
                    isSelected
                        ? AppColors.primaryWhite.withValues(alpha: 0.8)
                        : AppColors.tertiaryBlack,
              ),
            ),
            Text(
              '${date.day}',
              style: AppTextStyle.poppinsW600(
                16,
                fontColor:
                    isSelected ? AppColors.primaryWhite : AppColors.primaryBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Widget _busTile(Bus bus) {
    return AppCard(
      border: Border.all(color: AppColors.mediumStroke),
      action:
          () => Navigator.pushNamed(
            context,
            Routes.busSeatSelection,
            arguments: bus,
          ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12.spMin,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  bus.operatorName,
                  style: AppTextStyle.poppinsW600(14),
                ),
              ),
              Row(
                spacing: 4.spMin,
                children: [
                  Icon(
                    Icons.star_rounded,
                    color: AppColors.warningChip,
                    size: 15.spMin,
                  ),
                  Text(
                    bus.rating.toStringAsFixed(1),
                    style: AppTextStyle.interW600(12),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 8.spMin,
              vertical: 3.spMin,
            ),
            decoration: BoxDecoration(
              color: context.brand.quaternary,
              borderRadius: AppRoundBorder.circularXpx(pixel: 8),
            ),
            child: Text(
              bus.busType,
              style: AppTextStyle.interW600(
                11,
                fontColor: context.brand.primary,
              ),
            ),
          ),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(bus.departureTime, style: AppTextStyle.poppinsW600(15)),
                  Text(
                    bus.from,
                    style: AppTextStyle.interW400(
                      11,
                      fontColor: AppColors.tertiaryBlack,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  children: [
                    Icon(
                      Icons.arrow_right_alt_rounded,
                      color: AppColors.tertiaryBlack,
                    ),
                    Text(
                      bus.duration,
                      style: AppTextStyle.interW400(
                        11,
                        fontColor: AppColors.tertiaryBlack,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(bus.arrivalTime, style: AppTextStyle.poppinsW600(15)),
                  Text(
                    bus.to,
                    style: AppTextStyle.interW400(
                      11,
                      fontColor: AppColors.tertiaryBlack,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Divider(height: 1, color: AppColors.mediumStroke),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${bus.price.currency} / seat',
                style: AppTextStyle.poppinsW600(
                  15,
                  fontColor: context.brand.primary,
                ),
              ),
              RoundActionButton(
                text: 'Select Seat',
                height: 38,
                haveLowestWidth: true,
                action:
                    () => Navigator.pushNamed(
                      context,
                      Routes.busSeatSelection,
                      arguments: bus,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
