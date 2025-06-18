import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/four_square_components/four_square_custom_location.dart';
import 'package:Fate/res/components/four_square_components/four_square_detail_image_view.dart';
import 'package:Fate/res/components/four_square_components/four_square_review_screen.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/getreviewcontroller/review_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/home/user_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FourSquareDetailScreen extends StatefulWidget {
  final String venueID;
  final UserHomeController? controller;
  final dynamic serviceData;
  const FourSquareDetailScreen(
      {super.key,
      required this.venueID,
      required this.controller,
      this.serviceData});

  @override
  State<FourSquareDetailScreen> createState() => _FourSquareDetailScreenState();
}

class _FourSquareDetailScreenState extends State<FourSquareDetailScreen> {
  RxInt startindex = 0.obs;
  final reviewcontroller = Get.put(ReviewController());

  @override
  void initState() {
    widget.controller?.getFourSquareRecomDetail(widget.venueID);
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
              return widget.controller!.fourSquareDetailLoading.value
                  ? SizedBox(
                      width: 1.sw,
                      height: 1.sh,
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.kPrimary,
                        ),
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
                                  Container(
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
                                          spreadRadius: 1,
                                        )
                                      ],
                                      image: widget
                                              .controller!
                                              .fourSquareRecomDetail[
                                                  "categories"]
                                              .isEmpty
                                          ? null
                                          : DecorationImage(
                                              fit: BoxFit.cover,
                                              image: NetworkImage(
                                                "${widget.controller!.fourSquareRecomDetail["categories"][0]["icon"]["prefix"]}88${widget.controller!.fourSquareRecomDetail["categories"][0]["icon"]["suffix"]}",
                                              ),
                                            ),
                                    ),
                                  ),
                                  15.horizontalSpace,
                                  SizedBox(
                                    width: 140.w,
                                    child: Text(
                                      widget.controller!
                                          .fourSquareRecomDetail["name"]
                                          .toString(),
                                      style: urbanistFont(
                                        fontsize: 16,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              widget.controller!
                                          .fourSquareRecomDetail["hours"] !=
                                      null
                                  ? Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey.withOpacity(0.4),
                                        borderRadius:
                                            BorderRadius.circular(100),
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
                                            backgroundColor: widget.controller!
                                                        .fourSquareRecomDetail[
                                                    "hours"]["isOpen"]
                                                ? Colors.amber
                                                : Colors.red,
                                          ),
                                          5.horizontalSpace,
                                          Text(
                                            widget.controller!
                                                        .fourSquareRecomDetail[
                                                    "hours"]["isOpen"]
                                                ? 'Open'
                                                : 'Closed',
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 10),
                                          ),
                                        ],
                                      ),
                                    )
                                  : Container(),
                            ],
                          ),
                        ),
                        10.verticalSpace,
                        SizedBox(
                          height: 200,
                          width: 1.sw,
                          child: FourSquareImageSliderView(
                            media: widget
                                    .controller!
                                    .fourSquareRecomDetail["photos"]["groups"]
                                    .isEmpty
                                ? []
                                : widget.controller!
                                        .fourSquareRecomDetail["photos"]
                                    ["groups"][0]["items"],
                          ),
                        ),
                        20.verticalSpace,
                        Container(
                          margin: const EdgeInsets.only(left: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                widget.controller!.fourSquareRecomDetail["name"]
                                    .toString(),
                                style: urbanistFont(
                                  fontsize: 18,
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                              AppButton(
                                onPress: () {
                                  widget.controller!.launch(
                                    widget.controller!
                                        .fourSquareRecomDetail["canonicalUrl"],
                                  );
                                },
                                text: 'Website',
                                backgroundColor: Colors.amber,
                                textColor: Colors.black,
                                minWidth: 0,
                                verticalMargin: 10,
                              ),
                            ],
                          ),
                        ),
                        5.verticalSpace,
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Contact Number: ',
                                style: urbanistFont(
                                  fontsize: 16,
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                widget.controller!
                                            .fourSquareRecomDetail["contact"]
                                        ["formattedPhone"] ??
                                    "",
                                style: urbanistFont(
                                  fontsize: 16,
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        10.verticalSpace,
                        widget.controller!.fourSquareRecomDetail["hours"] !=
                                null
                            ? Container(
                                margin: EdgeInsets.symmetric(horizontal: 10.w),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(21),
                                    color: AppColors.backgroundColor),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(21),
                                  child: ExpansionTile(
                                    iconColor: Colors.white,
                                    collapsedIconColor: Colors.white,
                                    backgroundColor: AppColors.inputBgColor,
                                    title: Text(
                                      widget.controller!
                                              .fourSquareRecomDetail["hours"]
                                          ["status"],
                                      style: urbanistFont(
                                        fontsize: 15,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                    children: List.generate(
                                      widget
                                          .controller!
                                          .fourSquareRecomDetail["hours"]
                                              ["timeframes"]
                                          .length,
                                      (index) => ListTile(
                                        title: Text(
                                          widget.controller!
                                                      .fourSquareRecomDetail[
                                                  "hours"]["timeframes"][index]
                                              ["days"],
                                          style: urbanistFont(
                                            fontsize: 15,
                                            fontweight: FontWeight.w600,
                                          ),
                                        ),
                                        subtitle: Text(
                                          widget.controller!
                                                      .fourSquareRecomDetail[
                                                  "hours"]["timeframes"][index]
                                              ["open"][0]["renderedTime"],
                                          style: urbanistFont(
                                            fontsize: 15,
                                            fontweight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : Container(),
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
                                  text: 'Reviews',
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
                                  },
                                  text: 'Location',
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
                              15.horizontalSpace,
                            ],
                          );
                        }),
                        20.verticalSpace,
                        Obx(
                          () => startindex.value == 0
                              ? widget.controller!.fourSquareRecomDetail["tips"]
                                          ["count"] ==
                                      0
                                  ? SizedBox(
                                      height: 100.h,
                                      width: 1.sw,
                                      child: const Center(
                                          child: Text(
                                        "No Reviews",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                    )
                                  : FourSquareReviewsScreen(
                                      reviewCount: widget.controller!
                                              .fourSquareRecomDetail["tips"]
                                          ["count"],
                                      reviews: widget.controller!
                                              .fourSquareRecomDetail["tips"]
                                          ["groups"],
                                      averagerating: 0,
                                    )
                              : FourSquareCustomLocation(
                                  data: widget.controller!
                                      .fourSquareRecomDetail["location"],
                                ),
                        ),
                      ],
                    );
            }),
          ),
          // bottomNavigationBar: BottomAppBar(
          //   child: Container(
          //     color: Colors.black,
          //     height: 80,
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //       children: [
          //         Container(
          //           margin: const EdgeInsets.symmetric(
          //               horizontal: 25, vertical: 14),
          //           child: Column(
          //             children: [
          //               Text(
          //                 'Total price',
          //                 style: urbanistFont(
          //                     fontsize: 14, fontweight: FontWeight.w400),
          //               ),
          //               Text(
          //                 '\$${widget.serviceData["budget"]}',
          //                 style: urbanistFont(
          //                     fontsize: 22,
          //                     fontweight: FontWeight.w700,
          //                     color: Colors.amber),
          //               ),
          //             ],
          //           ),
          //         ),
          //         AppButton(
          //           onPress: () {
          //             Get.to(() => BookingTimeScheduled(
          //                   eventId: widget.serviceData['_id'],
          //                   eventStartingDate:
          //                       widget.serviceData['startingDate'],
          //                   eventEndingDate: widget.serviceData['endingDate'],
          //                 ));
          //           },
          //           text: 'Book Now',
          //           backgroundColor: Colors.amber,
          //           minWidth: 200,
          //           textColor: Colors.black,
          //           verticalMargin: 15,
          //         )
          //       ],
          //     ),
          //   ),
          // ),
        ),
      ),
    );
  }
}
