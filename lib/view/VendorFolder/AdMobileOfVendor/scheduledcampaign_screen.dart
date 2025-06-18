import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/VendorFolder/AdMobileOfVendor/ads_running_screen.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/your_booking_cancelled_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class ScheduledCampaignScreen extends StatelessWidget {
  const ScheduledCampaignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BgWidget2(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            backgroundColor: AppColors.transparentcolor,
            centerTitle: true,
            leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset(AssetsImages.backbutton),
            ),
            title: Text(
              'Schedule Campaign',
              style: urbanistFont(
                fontsize: 24,
                fontweight: FontWeight.w600,
              ),
            ),
          ),
          body: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 25),
                child: SfDateRangePicker(
                  // controller: controller.scheduleController,
                  view: DateRangePickerView.month,
                  selectionColor: Colors.amber,
                  todayHighlightColor: Colors.amber,
                  backgroundColor: AppColors.backgroundColor,
                  headerStyle: const DateRangePickerHeaderStyle(
                    textAlign: TextAlign.center,
                    textStyle: TextStyle(color: Colors.white, fontSize: 20),
                    backgroundColor: Colors.black,
                  ),
                  navigationDirection:
                      DateRangePickerNavigationDirection.horizontal,
                  showNavigationArrow: true,
                  navigationMode: DateRangePickerNavigationMode.snap,
                  monthViewSettings: DateRangePickerMonthViewSettings(
                    viewHeaderStyle: const DateRangePickerViewHeaderStyle(
                      textStyle: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    dayFormat: 'E',
                    specialDates: [
                      DateTime(2020, 8, 10),
                      DateTime(2020, 8, 15),
                      DateTime(2020, 8, 16),
                      DateTime(2020, 8, 23),
                    ],
                    weekendDays: const [6, 7],
                    weekNumberStyle: const DateRangePickerWeekNumberStyle(
                      textStyle: TextStyle(color: Colors.white),
                    ),
                  ),
                  monthCellStyle: DateRangePickerMonthCellStyle(
                    textStyle: const TextStyle(color: Colors.white),
                    todayTextStyle: const TextStyle(color: Colors.white),
                    todayCellDecoration: BoxDecoration(
                      color: Colors.transparent,
                      border: Border.all(color: Colors.pink, width: 2),
                      shape: BoxShape.circle,
                    ),
                  ),
                  selectionShape: DateRangePickerSelectionShape.circle,
                  // onSelectionChanged: controller.onSelectionChanged,
                ),
              ),
              40.verticalSpace,
              AppButton(
                text: 'Continue',
                backgroundColor: Colors.amber,
                textColor: AppColors.blackColor,
                onPress: () {
                  showDialog(
                      barrierColor: Colors.black,
                      context: context,
                      builder: (BuildContext context) {
                        return YourBookingCancelled(
                          text1: 'Ad Campaign Approval',
                          text2:
                              'Your Ad Campaign has been sent to \n admin for approval',
                          textbutton: 'Continue',
                          onpress: () {
                            Get.close(3);
                          },
                        );
                      });
                },
                verticalMargin: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
