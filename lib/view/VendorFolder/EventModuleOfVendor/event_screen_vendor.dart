import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/build_vendor_event_list.dart';
import 'package:Fate/utils/app_keys.dart';

import 'package:Fate/viewModels/controller/vendor_controller/event/event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class EventsScreenVendor extends StatefulWidget {
  const EventsScreenVendor({
    super.key,
  });

  @override
  State<EventsScreenVendor> createState() => _EventsScreenVendorState();
}

class _EventsScreenVendorState extends State<EventsScreenVendor> {
  final eventController = Get.put(EventController());

  @override
  void initState() {
    eventController.getEvents(tapStatus: "myEvents");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.transparentcolor,
        body: SingleChildScrollView(
          child: Obx(() {
            return Column(
              children: [
                10.verticalSpace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    AppButton(
                      onPress: () {
                        eventController.vendorStartindex.value = 0;
                        eventController.getEvents(tapStatus: "myEvents");
                      },
                      text: 'My Events',
                      textColor: eventController.vendorStartindex.value == 0
                          ? Colors.black
                          : Colors.white,
                      backgroundColor:
                          eventController.vendorStartindex.value == 0
                              ? Colors.amber
                              : const Color(0xFF161616),
                      minWidth: 120,
                      horizontalMargin: 0,
                      verticalMargin: 15,
                    ),
                    AppButton(
                      onPress: () {
                        eventController.vendorStartindex.value = 1;
                        eventController.getEvents(tapStatus: "othersEvents");
                      },
                      text: 'Other Events',
                      textColor: eventController.vendorStartindex.value == 1
                          ? Colors.black
                          : Colors.white,
                      backgroundColor:
                          eventController.vendorStartindex.value == 1
                              ? Colors.amber
                              : const Color(0xFF161616),
                      minWidth: 120,
                      horizontalMargin: 0,
                      verticalMargin: 15,
                    ),
                    AppButton(
                      onPress: () {
                        eventController.vendorStartindex.value = 2;
                        eventController.getEvents(tapStatus: "completed");
                      },
                      text: 'Completed',
                      textColor: eventController.vendorStartindex.value == 2
                          ? Colors.black
                          : Colors.white,
                      backgroundColor:
                          eventController.vendorStartindex.value == 2
                              ? Colors.amber
                              : const Color(0xFF161616),
                      minWidth: 120,
                      horizontalMargin: 0,
                      verticalMargin: 15,
                    ),
                  ],
                ),
                10.verticalSpace,
                Obx(() {
                  switch (eventController.vendorStartindex.value) {
                    case 0:
                      return buildVendorEventList(
                        eventController.myEvents,
                        eventController.myEventLoading.value,

                        // "myEvents",
                        AppKeys.myEventPage,
                        eventController,
                      );
                    case 1:
                      return buildVendorEventList(
                        eventController.allEvents,
                        eventController.allEventLoading.value,
                        // "othersEvents", //AllEvents
                        AppKeys.othersEventPage,
                        eventController,
                      );
                    case 2:
                      return buildVendorEventList(
                        eventController.completed,
                        eventController.completedEventLoading.value,
                        // "completed",
                        AppKeys.completedEventPage,
                        eventController,
                      );
                    default:
                      return Container();
                  }
                }),
                30.verticalSpace,
              ],
            );
          }),
        ),
      ),
    );
  }
}
