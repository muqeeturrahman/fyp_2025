import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/custom_location.dart';
import 'package:Fate/res/components/description_custom_card.dart';
import 'package:Fate/res/components/image_viewer_dialog.dart';
import 'package:Fate/res/components/review_screen.dart';
import 'package:Fate/res/components/vendor_service_image_view.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/favouritesmodule/booking_time_pick_for_booking.dart';
import 'package:Fate/viewModels/controller/getreviewcontroller/review_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/home/user_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class GetServiceDetailScreen extends StatefulWidget {
  final String serviceId;

  const GetServiceDetailScreen({
    super.key,
    required this.serviceId,
  });

  @override
  State<GetServiceDetailScreen> createState() => _GetServiceDetailScreenState();
}

class _GetServiceDetailScreenState extends State<GetServiceDetailScreen> {
  RxInt startindex = 0.obs;
  final reviewcontroller = Get.put(ReviewController());
  final UserHomeController controller = Get.put(UserHomeController());

  @override
  void initState() {
    controller.getServiceDetailById(widget.serviceId);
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
              child: Image.asset(AssetsImages.backbutton),
            ),
          ),
          body: SingleChildScrollView(
            child: Obx(() {
              return controller.serviceDetailLoading.value
                  ? Skeletonizer(
                      effect: ShimmerEffect(
                        highlightColor: Colors.white,
                        baseColor: Colors.grey.shade700,
                      ),
                      child: Column(
                        children: [
                          20.verticalSpace,
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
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
                                          image:
                                              AssetImage(AssetsImages.authBG),
                                        ),
                                      ),
                                    ),
                                    15.horizontalSpace,
                                    SizedBox(
                                      width: 140.w,
                                      child: Text(
                                        "vendor name",
                                        style: urbanistFont(
                                          fontsize: 16,
                                          fontweight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(100),
                                    border: Border.all(
                                      color: Colors.grey.withOpacity(0.4),
                                      width: 1,
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(5),
                                  child: const Text(
                                    'Dummy text here',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          10.verticalSpace,
                          SizedBox(
                              height: 200,
                              width: 1.sw,
                              child: Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  color: AppColors.backgroundColor,
                                  borderRadius: BorderRadius.circular(21),
                                  border: Border.all(
                                      color: const Color(0xFF382D00), width: 1),
                                ),
                                child: ClipRect(
                                  child: Container(
                                    margin: EdgeInsets.all(10),
                                    width: 0.9.sw,
                                    decoration: BoxDecoration(
                                        color: Colors.grey.shade900,
                                        borderRadius:
                                            BorderRadius.circular(20.r),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            AssetsImages.authBG,
                                          ),
                                          fit: BoxFit.cover,
                                        )),
                                  ),
                                ),
                              )),
                          20.verticalSpace,
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "category - activity name",
                              style: urbanistFont(
                                  fontsize: 18, fontweight: FontWeight.w600),
                            ),
                          ),
                          10.verticalSpace,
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
                                      10.horizontalSpace,
                                      Text(
                                        'From 10:OO AM to 6:OOPM',
                                        style: urbanistFont(
                                            fontsize: 12,
                                            fontweight: FontWeight.w400),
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
                                      const Icon(
                                        FontAwesomeIcons.clock,
                                        color: AppColors.whiteColor,
                                      ),
                                      10.horizontalSpace,
                                      Text(
                                        "2024-11-01",
                                        style: urbanistFont(
                                            fontsize: 12,
                                            fontweight: FontWeight.w400),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          10.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              15.horizontalSpace,
                              Expanded(
                                child: AppButton(
                                  onPress: () {
                                    startindex.value = 0;
                                  },
                                  text: 'Description',
                                  horizontalMargin: 0,
                                  verticalMargin: 10,
                                ),
                              ),
                              10.horizontalSpace,
                              Expanded(
                                child: AppButton(
                                  onPress: () {
                                    startindex.value = 1;

                                    reviewcontroller.getReview(
                                        reviewId:
                                            controller.serviceDetail.sId!);
                                  },
                                  text: 'Reviews',
                                  horizontalMargin: 0,
                                  verticalMargin: 10,
                                ),
                              ),
                              10.horizontalSpace,
                              Expanded(
                                child: AppButton(
                                  onPress: () {
                                    startindex.value = 2;
                                  },
                                  text: 'Location',
                                  horizontalMargin: 0,
                                  verticalMargin: 10,
                                ),
                              ),
                              15.horizontalSpace,
                            ],
                          ),
                          20.verticalSpace,
                          DescriptionWidget(
                            description:
                                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque quam nisl, consectetur et porttitor a, consequat at magna. Suspendisse sodales lacinia dui, ut eleifend dolor ornare euismod. Nulla porttitor erat vel felis malesuada, eget cursus sapien porttitor. Proin egestas feugiat justo eu euismod. Morbi vel velit sed nibh dignissim elementum. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos.",
                          )
                        ],
                      ),
                    )
                  : Column(
                      children: [
                        20.verticalSpace,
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
                                                    controller
                                                        .serviceDetail
                                                        .user!
                                                        .profileId!
                                                        .profileImage!
                                                        .file!,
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
                                                  color: AppColors
                                                      .kPrimaryShadowColor,
                                                  blurRadius: 5,
                                                  spreadRadius: 1)
                                            ],
                                            image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: NetworkImage(
                                                AppUrl.imageUrl +
                                                    controller
                                                        .serviceDetail
                                                        .user!
                                                        .profileId!
                                                        .profileImage!
                                                        .file!,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      if (controller.serviceDetail.user!
                                              .isSubscribed ??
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
                                  15.horizontalSpace,
                                  SizedBox(
                                    width: 140.w,
                                    child: Text(
                                      controller.serviceDetail.user!.profileId!
                                          .bussinessName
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
                                decoration: BoxDecoration(
                                  color: Colors.grey.withOpacity(0.4),
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                    color: Colors.grey.withOpacity(0.4),
                                    width: 1,
                                  ),
                                ),
                                padding: const EdgeInsets.all(5),
                                child: Row(
                                  children: [
                                    const Text(
                                      'Availability',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10),
                                    ),
                                    10.horizontalSpace,
                                    CircleAvatar(
                                      radius: 5,
                                      backgroundColor:
                                          controller.serviceDetail.status ==
                                                  "opened"
                                              ? Colors.amber
                                              : Colors.red,
                                    ),
                                    5.horizontalSpace,
                                    Text(
                                      controller.serviceDetail.status ==
                                              "opened"
                                          ? 'Open'
                                          : 'Closed',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 10),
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
                            media: List.generate(
                              controller.serviceDetail.media?.length ?? 0,
                              (index) => controller.serviceDetail.media?[index]
                                  .toJson(),
                            ),
                          ),
                        ),
                        20.verticalSpace,
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${controller.serviceDetail.activityType.toString().capitalize} - ${controller.serviceDetail.title.toString().capitalize}',
                                style: urbanistFont(
                                    fontsize: 18, fontweight: FontWeight.w600),
                              ),
                              // GetBuilder<UserHomeController>(
                              //   builder: (controller) {
                              //     return GestureDetector(
                              //       onTap: () {
                              //         reviewcontroller.makeFavoriteToggle(
                              //             widget.serviceData["_id"]);
                              //         controller.updateFavState(widget.index);
                              //       },
                              //       child: widget.serviceData["isFavourite"] ?? false
                              //           ? Image.asset(AssetsImages.redheart)
                              //           : Image.asset(AssetsImages.whiteheart),
                              //     );
                              //   },
                              // ),
                            ],
                          ),
                        ),
                        10.verticalSpace,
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
                                    10.horizontalSpace,
                                    Text(
                                      '${controller.convertUtcDateIntoTime(controller.serviceDetail.startingDate!)} to ${controller.convertUtcDateIntoTime(controller.serviceDetail.endingDate!)}',
                                      // 'From 10:OO AM to 6:OOPM',
                                      style: urbanistFont(
                                          fontsize: 12,
                                          fontweight: FontWeight.w400),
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
                                      controller.serviceDetail.createdAt
                                          .toString()
                                          .split("T")[0],
                                      style: urbanistFont(
                                          fontsize: 12,
                                          fontweight: FontWeight.w400),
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
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              15.horizontalSpace,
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
                                        reviewId:
                                            controller.serviceDetail.sId!);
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
                              15.horizontalSpace,
                            ],
                          );
                        }),
                        20.verticalSpace,
                        Obx(
                          () => startindex.value == 0
                              ? DescriptionWidget(
                                  description:
                                      controller.serviceDetail.description,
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
                                                style: TextStyle(
                                                    color: Colors.white),
                                              )),
                                            )
                                          : ReviewsSection(
                                              reviewCount: reviewcontroller
                                                  .reviewData.length,
                                              reviews:
                                                  reviewcontroller.reviewData,
                                              averagerating: reviewcontroller
                                                  .average.value,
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
                                  : CustomLocation(
                                      data: controller.serviceDetail.toJson()),
                        ),
                      ],
                    );
            }),
          ),
          bottomNavigationBar: BottomAppBar(
            child: Obx(() {
              return controller.serviceDetailLoading.value
                  ? Skeletonizer(
                      effect: ShimmerEffect(
                        highlightColor: Colors.white,
                        baseColor: Colors.grey.shade700,
                      ),
                      child: Container(
                        color: Colors.black,
                        height: 80,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 25, vertical: 14),
                              child: Column(
                                children: [
                                  Text(
                                    'Total price',
                                    style: urbanistFont(
                                        fontsize: 14,
                                        fontweight: FontWeight.w400),
                                  ),
                                  Text(
                                    'txt',
                                    style: urbanistFont(
                                        fontsize: 22,
                                        fontweight: FontWeight.w700,
                                        color: Colors.amber),
                                  ),
                                ],
                              ),
                            ),
                            AppButton(
                              onPress: () {},
                              text: 'Book Now',
                              backgroundColor: Colors.amber,
                              minWidth: 200,
                              textColor: Colors.black,
                              verticalMargin: 15,
                            )
                          ],
                        ),
                      ),
                    )
                  : Container(
                      color: Colors.black,
                      height: 80,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 25, vertical: 14),
                            child: Column(
                              children: [
                                Text(
                                  'Total price',
                                  style: urbanistFont(
                                      fontsize: 14,
                                      fontweight: FontWeight.w400),
                                ),
                                Text(
                                  '\$${controller.serviceDetail.budget}',
                                  style: urbanistFont(
                                      fontsize: 22,
                                      fontweight: FontWeight.w700,
                                      color: Colors.amber),
                                ),
                              ],
                            ),
                          ),
                          AppButton(
                            onPress: () {
                              Get.to(() => BookingTimeScheduled(
                                    eventId:
                                        controller.serviceDetail.sId.toString(),
                                    eventStartingDate: controller
                                        .serviceDetail.startingDate
                                        .toString(),
                                    eventEndingDate: controller
                                        .serviceDetail.endingDate
                                        .toString(),
                                  ));
                            },
                            text: 'Book Now',
                            backgroundColor: Colors.amber,
                            minWidth: 200,
                            textColor: Colors.black,
                            verticalMargin: 15,
                          )
                        ],
                      ),
                    );
            }),
          ),
        ),
      ),
    );
  }
}
