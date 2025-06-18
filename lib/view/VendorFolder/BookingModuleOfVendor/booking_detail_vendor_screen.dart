import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/cancel_booking_dialog.dart';
import 'package:Fate/res/components/image_viewer_dialog.dart';
import 'package:Fate/res/components/vendor_image_slider_with_title_view.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/BookingModule/cancel_booking_reason.dart';
import 'package:Fate/view/VendorFolder/BookingModuleOfVendor/booking_view_service_detail_screen.dart';
import 'package:Fate/viewModels/controller/vendor_controller/booking/vendor_booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class BookingDetailVendorScreen extends StatefulWidget {
  final bool isCancelled;
  final bool isCompleted;
  final bool viewservices;
  final dynamic bookingData;
  final VendorBookingController vendorBookingController;

  const BookingDetailVendorScreen({
    super.key,
    this.isCancelled = false,
    this.isCompleted = false,
    this.viewservices = false,
    required this.bookingData,
    required this.vendorBookingController,
  });

  @override
  State<BookingDetailVendorScreen> createState() =>
      _BookingDetailVendorScreenState();
}

class _BookingDetailVendorScreenState extends State<BookingDetailVendorScreen> {
  @override
  Widget build(BuildContext context) {
    widget.bookingData;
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
                child: Image.asset(AssetsImages.backbutton)),
            title: Text(
              'Booking Details',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: Container(
            margin: const EdgeInsetsDirectional.symmetric(horizontal: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Customer Name',
                      style: urbanistFont(
                          fontsize: 16, fontweight: FontWeight.w600),
                    ),
                    if (widget.isCancelled)
                      Container(
                        height: 32.h,
                        width: 91.w,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xffF14336).withOpacity(0.3),
                          ),
                          borderRadius: BorderRadius.circular(21),
                          color: const Color(0xffF14336).withOpacity(0.2),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Cancelled',
                              textAlign: TextAlign.center,
                              style: urbanistFont(
                                  fontsize: 12, fontweight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    if (widget.isCompleted)
                      Container(
                        height: 32.h,
                        width: 91.w,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xff28B446).withOpacity(0.4),
                          ),
                          borderRadius: BorderRadius.circular(21),
                          color: const Color(0xff28B446).withOpacity(0.2),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'completed',
                              textAlign: TextAlign.center,
                              style: urbanistFont(
                                  fontsize: 12, fontweight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                16.verticalSpace,
                Row(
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
                                  widget.bookingData['bookings']['user']
                                      ['profile']['profileImage']['file'],
                            );
                          },
                        );
                      },
                      child: Container(
                        width: 60.r,
                        height: 60.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: AppColors.kPrimary, width: 1),
                          boxShadow: const [
                            BoxShadow(
                                color: AppColors.kPrimaryShadowColor,
                                blurRadius: 5,
                                spreadRadius: 1)
                          ],
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(AppUrl.imageUrl +
                                widget.bookingData['bookings']['user']
                                    ['profile']['profileImage']['file']),
                          ),
                        ),
                      ),
                    ),
                    15.horizontalSpace,
                    SizedBox(
                      width: 140.w,
                      child: Text(
                        widget.bookingData['bookings']['user']['profile']
                                ['firstName'] +
                            " " +
                            widget.bookingData['bookings']['user']['profile']
                                ['lastName'],
                        style: urbanistFont(
                          fontsize: 16,
                          fontweight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                32.verticalSpace,
                Text(
                  'Time & Date',
                  style:
                      urbanistFont(fontsize: 16, fontweight: FontWeight.w600),
                ),
                16.verticalSpace,
                Row(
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
                            'From ${widget.vendorBookingController.convertUtcDateIntoTime(widget.bookingData["bookings"]["startTime"])} to ${widget.vendorBookingController.convertUtcDateIntoTime(widget.bookingData["bookings"]["endTime"])}',
                            style: urbanistFont(
                                fontsize: 12, fontweight: FontWeight.w400),
                          ),
                        ],
                      ),
                    ),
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
                            widget.bookingData["bookings"]["date"]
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
                32.verticalSpace,
                Text(
                  'Activity Detail',
                  style:
                      urbanistFont(fontsize: 16, fontweight: FontWeight.w600),
                ),
                SizedBox(
                  height: 230,
                  width: 1.sw,
                  child: VendorImageSliderWithTitleView(
                    media: widget.bookingData["media"],
                    imageWidth: 0.82,
                    title:
                        '${widget.bookingData["activity_type"]} - ${widget.bookingData["title"]}',
                  ),
                ),
                if (widget.viewservices)
                  Column(
                    children: [
                      32.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: AppButton(
                              text: 'View Service',
                              textColor: AppColors.blackColor,
                              backgroundColor: Colors.amber,
                              onPress: () {
                                Get.to(
                                  () => BookingViewServiceVendorScreen(
                                    vendorBookingController:
                                        widget.vendorBookingController,
                                    serviceData: widget.bookingData,
                                    isCancelled: true,
                                  ),
                                );
                              },
                              // minWidth: 150,
                              verticalMargin: 15,
                              horizontalMargin: 0,
                            ),
                          ),
                          10.horizontalSpace,
                          Expanded(
                            child: AppButton(
                              text: 'Cancel Booking',
                              textColor: AppColors.whiteColor,
                              backgroundColor: Colors.black,
                              onPress: () {
                                showDialog(
                                    barrierColor: Colors.black,
                                    context: context,
                                    builder: (BuildContext context) {
                                      return CancelBookingDialog(
                                        ontap1: () {
                                          Get.close(1);
                                          Get.to(
                                            ReasonCancelBooking(
                                              bookingController: widget
                                                  .vendorBookingController,
                                              cancelBookingData: widget
                                                  .bookingData["bookings"],
                                              isFromUser: false,
                                            ),
                                          );
                                        },
                                        ontap2: () {
                                          Get.close(1);
                                        },
                                        text1: 'Cancel Booking',
                                        text2:
                                            'Are you sure you want to \n       cancel booking ?',
                                      );
                                    });
                              },
                              // minWidth: 150,
                              verticalMargin: 15,
                              horizontalMargin: 0,
                              borderColor: AppColors.whiteColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                30.verticalSpace,
                if (widget.isCancelled)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text(
                          'Reason to cancel',
                          style: urbanistFont(
                              fontsize: 16, fontweight: FontWeight.w600),
                        ),
                      ),
                      12.verticalSpace,
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text(
                          widget.bookingData["bookings"]["cancellation_reason"]
                              .toString(),
                          style: urbanistFont(
                            fontsize: 12,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text(
                          widget.bookingData["bookings"]
                                  ["cancellation_decription"]
                              .toString(),
                          style: urbanistFont(
                            fontsize: 12,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
