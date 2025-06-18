import 'package:Fate/models/login/vendor_model.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/cancel_booking_dialog.dart';
import 'package:Fate/res/components/custom_location.dart';
import 'package:Fate/res/components/description_custom_card.dart';
import 'package:Fate/res/components/image_viewer_dialog.dart';
import 'package:Fate/res/components/review_screen.dart';
import 'package:Fate/res/components/vendor_service_image_view.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/VendorFolder/ServicesModuleOfVendor/edit_service_vendor_screen.dart';
import 'package:Fate/viewModels/controller/getreviewcontroller/review_controller.dart';
import 'package:Fate/viewModels/controller/vendor_controller/service/service_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class ServicesDetailVendorScreen extends StatefulWidget {
  final dynamic data;
  final Vendor vendor;
  final ServicesController serviceController;
  final int index;
  const ServicesDetailVendorScreen({
    super.key,
    required this.data,
    required this.vendor,
    required this.serviceController,
    required this.index,
  });

  @override
  State<ServicesDetailVendorScreen> createState() =>
      _ServicesDetailVendorScreenState();
}

class _ServicesDetailVendorScreenState
    extends State<ServicesDetailVendorScreen> {
  final reviewcontroller = Get.put(ReviewController());

  @override
  void dispose() {
    widget.serviceController.angle.value = 3.14 / 2; // close edit dropdown
    super.dispose();
  }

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
            actions: [
              Row(
                children: [
                  Obx(() {
                    return AnimatedRotation(
                      turns: widget.serviceController.angle / (2 * 3.14),
                      duration: const Duration(milliseconds: 300),
                      child: GestureDetector(
                        onTap: () {
                          widget.serviceController.rotateImage();
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 15),
                          width: 25,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.amber,
                          ),
                          child: Image.asset(
                            'assets/threedotsicon.png',
                            scale: 1.5,
                          ),
                        ),
                      ),
                    );
                  })
                ],
              ),
            ],
          ),
          body: Stack(
            clipBehavior: Clip.none,
            children: [
              SingleChildScrollView(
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
                                  widget.vendor.profileId?.profileImage?.file ==
                                              "null" ||
                                          widget.vendor.profileId?.profileImage
                                                  ?.file ==
                                              ""
                                      ? const CircleAvatar(
                                          radius: 20,
                                          backgroundImage:
                                              AssetImage('assets/user1.png'),
                                        )
                                      : Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                showDialog(
                                                  context: context,
                                                  barrierDismissible: true,
                                                  barrierColor: Colors.black87,
                                                  useSafeArea: true,
                                                  builder:
                                                      (BuildContext context) {
                                                    return ImageViewerDialog(
                                                      imageUrl:
                                                          '${AppUrl.imageUrl}${widget.vendor.profileId?.profileImage?.file}',
                                                    );
                                                  },
                                                );
                                              },
                                              child: CircleAvatar(
                                                radius: 20,
                                                backgroundImage: NetworkImage(
                                                    '${AppUrl.imageUrl}${widget.vendor.profileId?.profileImage?.file}'),
                                              ),
                                            ),
                                            if (widget.vendor.isSubscribed ??
                                                false)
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
                                      widget.vendor.profileId?.bussinessName ??
                                          "",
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
                                        color: widget.data["status"] == "opened"
                                            ? Colors.green
                                            : const Color(0xffF14336),
                                      ),
                                    ),
                                    5.horizontalSpace,
                                    Text(
                                      widget.data["status"] == "opened"
                                          ? "open"
                                          : widget.data["status"],
                                      style: urbanistFont(
                                          fontsize: 12,
                                          fontweight: FontWeight.w500),
                                    ),

                                    // Container(
                                    //   height: 8.h,
                                    //   width: 8.h,
                                    //   decoration: BoxDecoration(
                                    //     shape: BoxShape.circle,
                                    //     color: widget.data["status"] == "opened"
                                    //         ? const Color(0xffF14336)
                                    //         : Colors.green,
                                    //   ),
                                    // ),
                                    // 9.horizontalSpace,
                                    // Text(
                                    //   'Close',
                                    //   style: urbanistFont(
                                    //       fontsize: 12,
                                    //       fontweight: FontWeight.w500),
                                    // ),
                                    // 15.horizontalSpace,
                                    // Container(
                                    //   height: 8.h,
                                    //   width: 8.h,
                                    //   decoration: BoxDecoration(
                                    //     shape: BoxShape.circle,
                                    //     color: widget.data["status"] == "opened"
                                    //         ? Colors.green
                                    //         : const Color(0xffF14336),
                                    //   ),
                                    // ),
                                    // 9.horizontalSpace,
                                    // Text(
                                    //   'Open',
                                    //   style: urbanistFont(
                                    //       fontsize: 12,
                                    //       fontweight: FontWeight.w500),
                                    // ),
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
                            media: widget.data["media"],
                          ),
                        ),
                        20.verticalSpace,
                      ],
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          Text(
                            '${widget.data["activity_type"].toString().capitalizeFirst!} - ${widget.data["title"].toString().capitalize}',
                            style: urbanistFont(
                                fontsize: 18, fontweight: FontWeight.w600),
                          ),
                        ],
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
                                      fontsize: 12,
                                      fontweight: FontWeight.w500),
                                ),
                                Text(
                                  widget.data["clicksCount"].toString(),
                                  // widget.data["impressionCount"].toString(),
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
                                      fontsize: 12,
                                      fontweight: FontWeight.w500),
                                ),
                                Text(
                                  widget.data["clicksCount"].toString(),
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
                        children: [
                          SizedBox(
                            width: 0.54.sw,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextField(
                                  controller: TextEditingController(
                                    text:
                                        "From ${widget.serviceController.convertUtcDateIntoTimetoString(widget.data["startingDate"])} to ${widget.serviceController.convertUtcDateIntoTimetoString(widget.data["endingDate"])}",
                                  ),
                                  readOnly: true,
                                  style: urbanistFont(
                                      color: const Color(0xFFBDBDBD),
                                      fontweight: FontWeight.w400),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: const Color(0xFF161616),
                                    labelStyle: urbanistFont(
                                        color: const Color(0xFFBDBDBD),
                                        fontweight: FontWeight.w400),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        25.r,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        25.r,
                                      ),
                                    ),
                                    hintText: ' ',
                                    hintStyle: urbanistFont(
                                        color: const Color(0xFFBDBDBD),
                                        fontweight: FontWeight.w400),
                                    prefixIcon: const Icon(
                                      FontAwesomeIcons.clock,
                                      color: Colors.white,
                                    ),
                                    border: const OutlineInputBorder(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          10.horizontalSpace,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextField(
                                  controller: TextEditingController(
                                      text: widget.data["createdAt"]
                                          .toString()
                                          .substring(0, 10)),
                                  readOnly: true,
                                  style: urbanistFont(
                                      color: const Color(0xFFBDBDBD),
                                      fontweight: FontWeight.w400),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: const Color(0xFF161616),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        25.r,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        25.r,
                                      ),
                                    ),
                                    hintText: '',
                                    hintStyle: urbanistFont(
                                        color: const Color(0xFFBDBDBD),
                                        fontweight: FontWeight.w400),
                                    prefixIcon: const Icon(
                                      FontAwesomeIcons.calendar,
                                      color: Colors.white,
                                    ),
                                    border: const OutlineInputBorder(),
                                  ),
                                ),
                                10.horizontalSpace,
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    21.verticalSpace,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Obx(() {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppButton(
                              onPress: () {
                                widget.serviceController.startindex.value = 0;
                              },
                              text: 'Description',
                              textColor:
                                  widget.serviceController.startindex.value == 0
                                      ? Colors.black
                                      : Colors.white,
                              backgroundColor:
                                  widget.serviceController.startindex.value == 0
                                      ? Colors.amber
                                      : const Color(0xFF161616),
                              minWidth: 110,
                              horizontalMargin: 0,
                              verticalMargin: 15,
                            ),
                            AppButton(
                              onPress: () {
                                widget.serviceController.startindex.value = 1;
                                reviewcontroller.getReview(
                                    reviewId: widget.data["_id"]);
                              },
                              text: 'Reviews',
                              textColor:
                                  widget.serviceController.startindex.value == 1
                                      ? Colors.black
                                      : Colors.white,
                              backgroundColor:
                                  widget.serviceController.startindex.value == 1
                                      ? Colors.amber
                                      : const Color(0xFF161616),
                              minWidth: 110,
                              horizontalMargin: 0,
                              verticalMargin: 15,
                            ),
                            AppButton(
                              onPress: () {
                                widget.serviceController.startindex.value = 2;
                              },
                              text: 'Location',
                              textColor:
                                  widget.serviceController.startindex.value == 2
                                      ? Colors.black
                                      : Colors.white,
                              backgroundColor:
                                  widget.serviceController.startindex.value == 2
                                      ? Colors.amber
                                      : const Color(0xFF161616),
                              minWidth: 110,
                              horizontalMargin: 0,
                              verticalMargin: 15,
                            ),
                          ],
                        );
                      }),
                    ),
                    20.verticalSpace,
                    Obx(() {
                      return widget.serviceController.startindex.value == 0
                          ? DescriptionWidget(
                              description: widget.data["description"],
                            )
                          : widget.serviceController.startindex.value == 1
                              ? !reviewcontroller.loading.value
                                  ? reviewcontroller.reviewData.isEmpty
                                      ? SizedBox(
                                          height: 200.h,
                                          width: 1.sw,
                                          child: const Center(
                                              child: Text(
                                            "No Reviews",
                                            style:
                                                TextStyle(color: Colors.white),
                                          )),
                                        )
                                      : ReviewsSection(
                                          reviewCount: reviewcontroller
                                              .reviewData.length,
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
                              : CustomLocation(data: widget.data);
                    }),
                    // 10.verticalSpace,
                  ],
                ),
              ),
              Obx(() {
                return Positioned(
                  right: 10,
                  top: -10,
                  child: SizedBox(
                    child: Column(
                      children: [
                        if (widget.serviceController.angle.value == 0.0)
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            width: 130.w,
                            decoration: BoxDecoration(
                              color: AppColors.backgroundColor.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(() => EditServicesScreen(
                                            data: widget.data,
                                            index: widget.index,
                                          ));
                                    },
                                    child: Row(
                                      children: [
                                        Image.asset('assets/edit.png'),
                                        5.horizontalSpace,
                                        Text(
                                          'Edit',
                                          style: urbanistFont(
                                            fontsize: 14,
                                            fontweight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Divider(
                                    color: Colors.white,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      showDialog(
                                          barrierColor: Colors.black,
                                          context: context,
                                          builder: (BuildContext context) {
                                            return Obx(() {
                                              return CancelBookingDialog(
                                                text1: 'Delete Service',
                                                text2:
                                                    'Are you sure you want to delete this service?',
                                                ontap1: () {
                                                  widget.serviceController
                                                      .deleteService(
                                                          widget.data["_id"]);
                                                },
                                                ontap2: () {
                                                  Get.back();
                                                },
                                                isLoading: widget
                                                    .serviceController
                                                    .deleteLoading
                                                    .value,
                                              );
                                            });
                                          });
                                    },
                                    child: Row(
                                      children: [
                                        Image.asset('assets/trash.png'),
                                        5.horizontalSpace,
                                        Text(
                                          'Delete',
                                          style: urbanistFont(
                                            fontsize: 14,
                                            fontweight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Divider(
                                    color: Colors.white,
                                  ),
                                  Row(
                                    children: [
                                      Image.asset('assets/trash.png'),
                                      5.horizontalSpace,
                                      Text(
                                        'Analytics',
                                        style: urbanistFont(
                                          fontsize: 14,
                                          fontweight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          )
                      ],
                    ),
                  ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}
