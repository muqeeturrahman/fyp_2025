import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/image_viewer_dialog.dart';
import 'package:Fate/res/components/user_event_components/user_event_appbar_action_options.dart';
import 'package:Fate/res/components/user_event_components/user_event_appbar_action.dart';
import 'package:Fate/res/components/vendor_service_image_view.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/vendor_controller/event/event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class EventDetailScreen extends StatefulWidget {
  final dynamic page;
  final VoidCallback? onPress;
  final dynamic eventData;
  final EventController eventController;
  const EventDetailScreen({
    super.key,
    this.page,
    this.onPress,
    required this.eventData,
    required this.eventController,
  });

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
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
                  navigator!.pop(context);
                },
                child: Image.asset(AssetsImages.backbutton)),
            title: Text(
              'Details',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
            actions: [
              UserEventAppBarActionOptions(
                page: widget.page,
                eventController: widget.eventController,
              ),
            ],
          ),
          body: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      20.verticalSpace,
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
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
                                              widget.eventData["user"]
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
                                            image: NetworkImage(AppUrl
                                                    .imageUrl +
                                                widget.eventData["user"]
                                                        ["profileId"]
                                                    ["profileImage"]["file"]))),
                                  ),
                                ),
                                8.horizontalSpace,
                                Text(
                                  widget.eventData["user"]["role"] == "user"
                                      ? widget.eventData["user"]["profileId"]
                                              ["firstName"]
                                          .toString()
                                      : widget.eventData["user"]["profileId"]
                                              ["bussinessName"]
                                          .toString(),
                                  style: urbanistFont(
                                      fontsize: 16,
                                      fontweight: FontWeight.w600),
                                ),
                              ],
                            ),
                            (widget.page == AppKeys.myEventPage ||
                                        widget.page == AppKeys.allEventsPage) &&
                                    (widget.eventData["status"])
                                ? Container(
                                    height: 45.h,
                                    width: 120.w,
                                    decoration: BoxDecoration(
                                      color: Colors.blueAccent.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                          color: Colors.blue, width: 2),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          Icons.verified,
                                          size: 18,
                                          color:
                                              Color.fromARGB(255, 0, 128, 255),
                                        ),
                                        2.horizontalSpace,
                                        Text(
                                          'Availability',
                                          style: urbanistFont(
                                              fontsize: 16,
                                              fontweight: FontWeight.w700),
                                        )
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
                        child: VendorImageSliderView(
                          media: widget.eventData["media"],
                        ),
                      ),
                    ],
                  ),
                  20.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          widget.eventData["title"].toString(),
                          style: urbanistFont(
                              fontsize: 18, fontweight: FontWeight.w600),
                        ),
                      ),
                      widget.eventData["ticket_url"] != ""
                          ? AppButton(
                              onPress: () {
                                widget.eventController
                                    .launch(widget.eventData["ticket_url"]);
                              },
                              text: 'Website',
                              backgroundColor: Colors.amber,
                              textColor: Colors.black,
                              minWidth: 0,
                              verticalMargin: 10,
                            )
                          : SizedBox.shrink(),
                    ],
                  ),
                  5.verticalSpace,
                  Container(
                    width: 1.sw,
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: Wrap(
                      children: [
                        Text(
                          'URL/Contact Number: ',
                          style: urbanistFont(
                              fontsize: 16, fontweight: FontWeight.w600),
                        ),
                        Text(
                          widget.eventData["ticket_url"].toString(),
                          style: urbanistFont(
                              fontsize: 13, fontweight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                  15.verticalSpace,
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        widget.page == AppKeys.myEventPage ||
                                widget.page == AppKeys.completedEventPage
                            ? Container(
                                height: 47.h,
                                // width: 137.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: AppColors.backgroundColor,
                                ),
                                child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 20.w),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/eye.png',
                                        scale: 0.99,
                                      ),
                                      10.horizontalSpace,
                                      Text(
                                        widget.eventData["view_count"]
                                                    .toString() ==
                                                "null"
                                            ? "0"
                                            : widget.eventData["view_count"]
                                                .toString(),
                                        style: urbanistFont(
                                            fontsize: 14,
                                            fontweight: FontWeight.w400),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : Container(),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          height: 47.h,
                          width: 137.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppColors.backgroundColor,
                          ),
                          child: TextFormField(
                            readOnly: true,
                            enabled: false,
                            style: urbanistFont(
                                fontsize: 15, color: AppColors.whiteColor),
                            controller: TextEditingController(
                                text: widget.eventData["date"].toString()),
                            decoration: InputDecoration(
                              hintText: '2024-20-6',
                              hintStyle: urbanistFont(
                                  fontsize: 15, color: AppColors.whiteColor),
                              prefixIcon: Image.asset(
                                'assets/datetime.png',
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: AppColors.transparentcolor),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  5.verticalSpace,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Text(
                      'Description',
                      style: urbanistFont(
                          fontsize: 18, fontweight: FontWeight.w600),
                    ),
                  ),
                  Container(
                    width: 1.sw,
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 10.h,
                    ),
                    child: Text(
                      widget.eventData["description"].toString(),
                      style: urbanistFont(
                          fontsize: 12, fontweight: FontWeight.w400),
                    ),
                  ),
                ],
              ),
              UserEventAppBarAction(
                page: widget.page,
                eventController: widget.eventController,
                eventData: widget.eventData,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
