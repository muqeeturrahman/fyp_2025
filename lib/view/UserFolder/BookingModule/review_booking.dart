import 'package:Fate/viewModels/controller/users_controllers/booking/booking_controller.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RatingScreen extends StatefulWidget {
  final BookingController bookingController;
  final dynamic reviewdata;
  const RatingScreen({
    super.key,
    required this.bookingController,
    this.reviewdata,
  });

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
          child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Image.asset('assets/backbutton.png'),
          ),
          title: Text(
            'Review Bookings',
            style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
          ),
        ),
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Rating',
                        style: urbanistFont(
                          fontsize: 14,
                          fontweight: FontWeight.w600,
                        ),
                      ),
                      50.horizontalSpace,
                      Opacity(
                        opacity: 0.9,
                        child: Container(
                          width: 200.w,
                          height: 61.h,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: const Color(0xFF947700),
                            ),
                          ),
                          child: RatingBar(
                            filledIcon: Icons.star,
                            emptyIcon: Icons.star_border,
                            size: 35,
                            alignment: Alignment.center,
                            onRatingChanged: (value) => widget.bookingController
                                .setRating(value.toInt()),
                            initialRating: widget.bookingController.rating.value
                                .toDouble(),
                            maxRating: 5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  24.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Ambiance',
                        style: urbanistFont(
                          fontsize: 14,
                          fontweight: FontWeight.w600,
                        ),
                      ),
                      Opacity(
                        opacity: 0.9,
                        child: Container(
                          width: 200.w,
                          height: 61.h,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: const Color(0xFF947700),
                            ),
                          ),
                          child: RatingBar(
                            filledIcon: Icons.star,
                            emptyIcon: Icons.star_border,
                            alignment: Alignment.center,
                            size: 35,
                            onRatingChanged: (value) => widget.bookingController
                                .setAmbiance(value.toInt()),
                            initialRating:
                                widget.bookingController.ambiance.toDouble(),
                            maxRating: 5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  30.verticalSpace,
                  AppInput(
                    controller: widget.bookingController.reviewController,
                    placeHolder: 'Write description',
                    label: 'Review',
                    maxLines: 5,
                    horizontalMargin: 0,
                  ),
                  20.verticalSpace,
                  Obx(() {
                    return AppButton(
                      buttonLoader:
                          widget.bookingController.reviewLoading.value,
                      onPress: () {
                        widget.bookingController.ratingCompletedServices(
                            context,
                            id: widget.reviewdata["service"]["_id"]);
                      },
                      text: 'Continue',
                      backgroundColor: Colors.amber,
                      textColor: Colors.black,
                      horizontalMargin: 0,
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      )),
    );
  }
}
