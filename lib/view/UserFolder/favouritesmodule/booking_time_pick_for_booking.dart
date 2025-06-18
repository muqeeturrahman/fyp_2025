import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/users_controllers/booking/booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';
import 'package:get/get.dart';

class BookingTimeScheduled extends StatefulWidget {
  final String eventId;
  final String eventStartingDate;
  final String eventEndingDate;

  const BookingTimeScheduled(
      {super.key,
      required this.eventId,
      required this.eventStartingDate,
      required this.eventEndingDate});

  @override
  State<BookingTimeScheduled> createState() => _BookingTimeScheduledState();
}

class _BookingTimeScheduledState extends State<BookingTimeScheduled> {
  final bookingController = Get.put(BookingController());
  @override
  void initState() {
    super.initState();
    bookingController.setBookingID(
        widget.eventId, widget.eventStartingDate, widget.eventEndingDate);
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget2(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.transparentcolor,
            leading: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Image.asset(AssetsImages.backbutton)),
            title: Text(
              'Booking',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w700),
            ),
          ),
          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 25.w, vertical: 80),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Your Booking Will Be On',
                        style: urbanistFont(
                            fontsize: 14, fontweight: FontWeight.w400),
                      ),
                      // 30.horizontalSpace,
                      Container(
                        height: 47.h,
                        width: 142.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(21),
                          color: AppColors.backgroundColor,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            5.horizontalSpace,
                            GestureDetector(
                              onTap: () {
                                Utils.selectDate(context,
                                    bookingController.dateController.value);
                              },
                              child: SvgPicture.asset(AssetsIcons.calenderSvg),
                            ),
                            10.horizontalSpace,
                            Expanded(
                              child: TextFormField(
                                controller:
                                    bookingController.dateController.value,
                                decoration: InputDecoration(
                                    hintText: "2024-08-16",
                                    hintStyle: urbanistFont(
                                        color: const Color(0xFFBDBDBD),
                                        fontweight: FontWeight.w400),
                                    border: InputBorder.none),
                                validator: (value) {
                                  if (value == "") {
                                    return "* Required";
                                  } else {
                                    return null;
                                  }
                                },
                                readOnly: true,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                ),
                                onTap: () async {
                                  // bookingController.book();
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  23.verticalSpace,
                  Text(
                    'Select Your Time',
                    style:
                        urbanistFont(fontsize: 14, fontweight: FontWeight.w400),
                  ),
                  11.verticalSpace,
                  Container(
                    height: 272.h,
                    width: 345.w,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      color: AppColors.backgroundColor,
                    ),
                    child: TimePickerSpinner(
                      minutesInterval: 30,
                      isShowSeconds: false,
                      time: Utils.roundToNextHalfHour(DateTime.parse(
                              widget.eventStartingDate.toString()))
                          .toLocal(),

                      is24HourMode: false,
                      normalTextStyle: urbanistFont(
                        fontsize: 24.0,
                        fontweight: FontWeight.w700,
                        color: Colors.grey.withOpacity(0.5),
                      ),
                      highlightedTextStyle: urbanistFont(
                        fontsize: 24.0,
                        fontweight: FontWeight.w700,
                      ),
                      spacing: 30,
                      isForce2Digits: true,

                      // time:
                      onTimeChange: (time) {
                        String formattedTime =
                            bookingController.formatTime(time);
                        bookingController.isFrom.value
                            ? bookingController.selectYourTime(
                                formattedTime: formattedTime, isStartTime: true)
                            : bookingController.selectYourTime(
                                formattedTime: formattedTime,
                                isStartTime: false);
                      },
                    ),
                  ),
                  31.verticalSpace,
                  Obx(() {
                    return Container(
                      width: 1.sw,
                      // color: Colors.red,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 10.h,
                      ),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            5.horizontalSpace,
                            Text(
                              bookingController.startTimeController.value.text,
                              style: urbanistFont(
                                fontsize: 16,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              "-",
                              style: urbanistFont(
                                fontsize: 16,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              bookingController.endTimeController.value.text,
                              style: urbanistFont(
                                fontsize: 16,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                            5.horizontalSpace,
                          ]),
                    );
                  }),
                  Obx(() {
                    return Container(
                      padding: EdgeInsets.symmetric(vertical: 5.h),
                      decoration: BoxDecoration(
                        color: AppColors.backgroundColor,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                bookingController.isFrom.value = true;
                              },
                              child: Container(
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                margin: EdgeInsets.symmetric(horizontal: 5.w),
                                decoration: BoxDecoration(
                                  color: bookingController.isFrom.value
                                      ? Colors.amber
                                      : AppColors.backgroundColor,
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(25),
                                  ),
                                ),
                                child: Text(
                                  'From',
                                  style: bookingController.isFrom.value
                                      ? urbanistFont(
                                          fontsize: 16,
                                          fontweight: FontWeight.w700,
                                          color: AppColors.blackColor,
                                        )
                                      : urbanistFont(
                                          fontsize: 16,
                                          fontweight: FontWeight.w400,
                                        ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                bookingController.isFrom.value = false;
                                bookingController.endTimeController.value.text =
                                    bookingController
                                        .startTimeController.value.text;
                              },
                              child: Container(
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                margin: EdgeInsets.symmetric(horizontal: 5.w),
                                decoration: BoxDecoration(
                                  color: bookingController.isFrom.value
                                      ? AppColors.backgroundColor
                                      : Colors.amber,
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(25),
                                  ),
                                ),
                                child: Text(
                                  'To',
                                  style: bookingController.isFrom.value
                                      ? urbanistFont(
                                          fontsize: 16,
                                          fontweight: FontWeight.w400,
                                        )
                                      : urbanistFont(
                                          fontsize: 16,
                                          fontweight: FontWeight.w700,
                                          color: AppColors.blackColor,
                                        ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  39.verticalSpace,
                  Obx(() {
                    return AppButton(
                      text: 'Continue',
                      buttonLoader: bookingController.loading.value,
                      backgroundColor: Colors.amber,
                      onPress: () {
                        bookingController.onSubmit(widget.eventStartingDate,
                            widget.eventEndingDate, context);
                      },
                      textColor: AppColors.blackColor,
                      horizontalMargin: 0,
                      fontweight: FontWeight.w600,
                    );
                  })
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
