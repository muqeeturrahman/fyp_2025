import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/assets/assets_images.dart';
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
import 'package:Fate/view/UserFolder/BookingModule/cancel_booking_reason.dart';
import 'package:Fate/viewModels/controller/getreviewcontroller/review_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/booking/booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class OnGoingDetailScreen extends StatefulWidget {
  final dynamic data;
  final BookingController bookingController;
  final int index;
  const OnGoingDetailScreen(
      {super.key,
      this.data,
      required this.bookingController,
      required this.index});

  @override
  State<OnGoingDetailScreen> createState() => _OnGoingDetailScreenState();
}

class _OnGoingDetailScreenState extends State<OnGoingDetailScreen> {
  final reviewcontroller = Get.put(ReviewController());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Image.asset('assets/backbutton.png')),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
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
                                            widget.data['user']['profileId']
                                                ['profileImage']['file'],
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
                                        color: AppColors.kPrimary, width: 1),
                                    boxShadow: const [
                                      BoxShadow(
                                          color: AppColors.kPrimaryShadowColor,
                                          blurRadius: 5,
                                          spreadRadius: 1)
                                    ],
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: NetworkImage(AppUrl.imageUrl +
                                          widget.data['user']['profileId']
                                              ['profileImage']['file']),
                                    ),
                                  ),
                                ),
                              ),
                              if (widget.data["user"]["isSubscribed"])
                                Positioned(
                                  right: 0,
                                  child: Image.asset(
                                    'assets/tickicon.png',
                                    scale: 0.8,
                                  ),
                                ),
                            ],
                          ),
                          15.horizontalSpace,
                          SizedBox(
                            width: 140.w,
                            child: Text(
                              widget.data['user']['profileId']['bussinessName'],
                              style: urbanistFont(
                                fontsize: 16,
                                fontweight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      AppButton(
                        onPress: () {
                          showDialog(
                              barrierColor: Colors.black,
                              context: context,
                              builder: (BuildContext context) {
                                return CancelBookingDialog(
                                  ontap1: () {
                                    Get.to(() => ReasonCancelBooking(
                                          bookingController:
                                              widget.bookingController,
                                          cancelBookingData: widget.data,
                                        ));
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
                        text: 'Cancel Booking',
                        textColor: Colors.black,
                        backgroundColor: Colors.amber,
                        horizontalMargin: 10,
                        minWidth: 0,
                        verticalMargin: 10,
                      )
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
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${widget.data['activity_type']} - ${widget.data['title']}",
                        style: urbanistFont(
                            fontsize: 18, fontweight: FontWeight.w600),
                      ),
                      GetBuilder<BookingController>(builder: (controller) {
                        return GestureDetector(
                          onTap: () {
                            reviewcontroller
                                .makeFavoriteToggle(widget.data["_id"]);
                            controller.updateFavState(widget.index);
                          },
                          child: widget.data['isFavourite']
                              ? Image.asset(AssetsImages.redheart)
                              : Image.asset(AssetsImages.whiteheart),
                        );
                      })
                    ],
                  ),
                ),
                10.verticalSpace,
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15.w),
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
                              "From ${widget.bookingController.convertUtcDateIntoTime(widget.data['startingDate'].toString())} to ${widget.bookingController.convertUtcDateIntoTime(widget.data['endingDate'].toString())}",
                              style: urbanistFont(
                                  fontsize: 12.sp, fontweight: FontWeight.w400),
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
                              widget.bookingController
                                  .formatDate(widget.data['date']),
                              style: urbanistFont(
                                  fontsize: 12, fontweight: FontWeight.w400),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                10.verticalSpace,
                Obx(() {
                  return Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          onPress: () {
                            widget.bookingController.userStartindex.value = 0;
                          },
                          text: 'Description',
                          textColor:
                              widget.bookingController.userStartindex.value == 0
                                  ? Colors.black
                                  : Colors.white,
                          backgroundColor:
                              widget.bookingController.userStartindex.value == 0
                                  ? Colors.amber
                                  : const Color(0xFF161616),
                          horizontalMargin: 10,
                        ),
                      ),
                      Expanded(
                        child: AppButton(
                          onPress: () {
                            widget.bookingController.userStartindex.value = 1;
                            reviewcontroller.getReview(
                                reviewId: widget.data["_id"]);
                          },
                          text: 'Reviews',
                          textColor:
                              widget.bookingController.userStartindex.value == 1
                                  ? Colors.black
                                  : Colors.white,
                          backgroundColor:
                              widget.bookingController.userStartindex.value == 1
                                  ? Colors.amber
                                  : const Color(0xFF161616),
                          horizontalMargin: 10,
                        ),
                      ),
                      Expanded(
                        child: AppButton(
                          onPress: () {
                            widget.bookingController.userStartindex.value = 2;
                          },
                          text: 'Location',
                          textColor:
                              widget.bookingController.userStartindex.value == 2
                                  ? Colors.black
                                  : Colors.white,
                          backgroundColor:
                              widget.bookingController.userStartindex.value == 2
                                  ? Colors.amber
                                  : const Color(0xFF161616),
                          horizontalMargin: 10,
                        ),
                      ),
                    ],
                  );
                }),
                20.verticalSpace,
                Obx(
                  () => widget.bookingController.userStartindex.value == 0
                      ? DescriptionWidget(
                          description: widget.data['description'],
                        )
                      : widget.bookingController.userStartindex.value == 1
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
                          : CustomLocation(data: widget.data),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
