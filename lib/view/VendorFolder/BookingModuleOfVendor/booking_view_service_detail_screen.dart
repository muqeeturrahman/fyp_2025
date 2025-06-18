import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/custom_location.dart';
import 'package:Fate/res/components/description_custom_card.dart';
import 'package:Fate/res/components/image_viewer_dialog.dart';
import 'package:Fate/res/components/review_screen.dart';
import 'package:Fate/res/components/vendor_service_image_view.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/getreviewcontroller/review_controller.dart';
import 'package:Fate/viewModels/controller/vendor_controller/booking/vendor_booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class BookingViewServiceVendorScreen extends StatefulWidget {
  final dynamic serviceData;
  final bool isCancelled;
  final VendorBookingController vendorBookingController;
  const BookingViewServiceVendorScreen(
      {super.key,
      required this.serviceData,
      this.isCancelled = false,
      required this.vendorBookingController});

  @override
  State<BookingViewServiceVendorScreen> createState() =>
      _ServicesDetailVendorScreenState();
}

class _ServicesDetailVendorScreenState
    extends State<BookingViewServiceVendorScreen> {
  RxInt startindex = 0.obs;
  final reviewcontroller = Get.put(ReviewController());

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
                child: Image.asset('assets/backbutton.png')),
            title: Text(
              'Details',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Stack(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        barrierDismissible: true,
                                        barrierColor: Colors.black87,
                                        useSafeArea: true,
                                        builder: (BuildContext context) {
                                          return ImageViewerDialog(
                                            imageUrl: AppUrl.imageUrl +
                                                widget.serviceData["vendor"]
                                                        ["profileId"]
                                                    ["profileImage"]["file"],
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      width: 40.r,
                                      height: 40.r,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: AppColors.kPrimary,
                                            width: 1),
                                        boxShadow: const [
                                          BoxShadow(
                                              color:
                                                  AppColors.kPrimaryShadowColor,
                                              blurRadius: 5,
                                              spreadRadius: 1)
                                        ],
                                        image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: NetworkImage(
                                            AppUrl.imageUrl +
                                                widget.serviceData["vendor"]
                                                        ["profileId"]
                                                    ["profileImage"]["file"],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (widget.serviceData["vendor"]
                                      ["isSubscribed"])
                                    Positioned(
                                      right: 0,
                                      child: Image.asset(
                                        'assets/tickicon.png',
                                        scale: 0.8,
                                      ),
                                    ),
                                ],
                              ),
                              5.horizontalSpace,
                              SizedBox(
                                width: 120.w,
                                child: Text(
                                  widget.serviceData["vendor"]["profileId"]
                                          ["bussinessName"]
                                      .toString(),
                                  style: urbanistFont(
                                    fontsize: 16,
                                    fontweight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            height: 31.h,
                            width: 150.w,
                            margin: EdgeInsets.only(right: 10.w),
                            padding: EdgeInsets.symmetric(horizontal: 9.w),
                            decoration: BoxDecoration(
                              color: AppColors.transparentcolor,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: const Color(0xffFFCE00), width: 2),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'Availability',
                                  style: urbanistFont(
                                      fontsize: 12,
                                      fontweight: FontWeight.w500),
                                ),
                                15.horizontalSpace,
                                Container(
                                  height: 8.h,
                                  width: 10.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color:
                                        widget.serviceData["status"] == "opened"
                                            ? Colors.green
                                            : const Color(0xffF14336),
                                  ),
                                ),
                                5.horizontalSpace,
                                Text(
                                  widget.serviceData["status"] == "opened"
                                      ? "open"
                                      : widget.serviceData["status"],
                                  style: urbanistFont(
                                      fontsize: 12,
                                      fontweight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    10.verticalSpace,
                    SizedBox(
                      height: 200,
                      width: 1.sw,
                      child: VendorImageSliderView(
                        media:  widget.serviceData["media"],
                   
                      ),
                    ),
                    20.verticalSpace,
                  ],
                ),
                Container(
                  width: 1.sw,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Text(
                    '${widget.serviceData["activity_type"].toString().capitalizeFirst} - ${widget.serviceData["title"]}',
                    style:
                        urbanistFont(fontsize: 18, fontweight: FontWeight.w600),
                  ),
                ),
                32.verticalSpace,
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 13),
                  child: Row(
                    children: [
                      Container(
                        height: 97.h,
                        width: 174.w,
                        decoration: BoxDecoration(
                          color: AppColors.backgroundColor,
                          borderRadius: BorderRadius.circular(21),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Total Impression',
                              style: urbanistFont(
                                  fontsize: 12, fontweight: FontWeight.w500),
                            ),
                            Text(
                              widget.serviceData["clicksCount"].toString(),
                              style: urbanistFont(
                                  fontsize: 28,
                                  fontweight: FontWeight.w700,
                                  color: Colors.amber),
                            ),
                          ],
                        ),
                      ),
                      16.horizontalSpace,
                      Container(
                        height: 97.h,
                        width: 174.w,
                        decoration: BoxDecoration(
                          color: AppColors.backgroundColor,
                          borderRadius: BorderRadius.circular(21),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Total Clicks',
                              style: urbanistFont(
                                  fontsize: 12, fontweight: FontWeight.w500),
                            ),
                            Text(
                              widget.serviceData["clicksCount"].toString(),
                              style: urbanistFont(
                                  fontsize: 28,
                                  fontweight: FontWeight.w700,
                                  color: Colors.amber),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                20.verticalSpace,
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 47.h,
                        width: 214.w,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(21),
                            color: AppColors.backgroundColor),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              FontAwesomeIcons.clock,
                              color: AppColors.whiteColor,
                            ),
                            8.horizontalSpace,
                            Text(
                              'From ${widget.vendorBookingController.convertUtcDateIntoTime(widget.serviceData["startingDate"])} to ${widget.vendorBookingController.convertUtcDateIntoTime(widget.serviceData["endingDate"])}',
                              style: urbanistFont(
                                fontsize: 12,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // 7.horizontalSpace,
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
                            SvgPicture.asset(AssetsIcons.calenderSvg),
                            10.horizontalSpace,
                            Text(
                              widget.serviceData["createdAt"]
                                  .toString()
                                  .split("T")[0],
                              style: urbanistFont(
                                  fontsize: 12, fontweight: FontWeight.w400),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                21.verticalSpace,
                Obx(() {
                  return Row(
                    children: [
                      10.horizontalSpace,
                      Expanded(
                        child: AppButton(
                          onPress: () {
                            startindex.value = 0;
                          },
                          text: 'Description',
                          textColor: startindex.value == 0
                              ? Colors.black
                              : Colors.white,
                          backgroundColor: startindex.value == 0
                              ? Colors.amber
                              : const Color(0xFF161616),
                          // minWidth: 110,
                          horizontalMargin: 0,
                          verticalMargin: 15,
                        ),
                      ),
                      10.horizontalSpace,
                      Expanded(
                        child: AppButton(
                          onPress: () {
                            startindex.value = 1;
                            reviewcontroller.getReview(
                                reviewId: widget.serviceData["_id"]);
                          },
                          text: 'Reviews',
                          textColor: startindex.value == 1
                              ? Colors.black
                              : Colors.white,
                          backgroundColor: startindex.value == 1
                              ? Colors.amber
                              : const Color(0xFF161616),
                          // minWidth: 110,
                          horizontalMargin: 0,
                          verticalMargin: 15,
                        ),
                      ),
                      10.horizontalSpace,
                      Expanded(
                        child: AppButton(
                          onPress: () {
                            startindex.value = 2;
                          },
                          text: 'Location',
                          textColor: startindex.value == 2
                              ? Colors.black
                              : Colors.white,
                          backgroundColor: startindex.value == 2
                              ? Colors.amber
                              : const Color(0xFF161616),
                          // minWidth: 110,
                          horizontalMargin: 0,
                          verticalMargin: 15,
                        ),
                      ),
                      10.horizontalSpace,
                    ],
                  );
                }),
                20.verticalSpace,
                Obx(() {
                  return startindex.value == 0
                      ? DescriptionWidget(
                          description: widget.serviceData["description"],
                        )
                      : startindex.value == 1
                          ? !reviewcontroller.loading.value
                              ? reviewcontroller.reviewData.isEmpty
                                  ? SizedBox(
                                      height: 200.h,
                                      width: 1.sw,
                                      child: const Center(
                                          child: Text(
                                        "No Reviews",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                    )
                                  : ReviewsSection(
                                      reviewCount:
                                          reviewcontroller.reviewData.length,
                                      reviews: reviewcontroller.reviewData,
                                      averagerating:
                                          reviewcontroller.average.value,
                                    )
                              : SizedBox(
                                  height: 200.h,
                                  width: 1.sw,
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.kPrimary,
                                    ),
                                  ),
                                )
                          : CustomLocation(data: widget.serviceData);
                }),
                10.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
