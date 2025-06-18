import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/build_user_event_list.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/viewModels/controller/vendor_controller/event/event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({
    super.key,
  });

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  final eventController = Get.put(EventController());

  @override
  void initState() {
    eventController.getEvents(tapStatus: "allEvents");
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
                  children: [
                    10.horizontalSpace,
                    Expanded(
                      child: AppButton(
                        onPress: () {
                          eventController.userStartindex.value = 0;
                          eventController.getEvents(tapStatus: "allEvents");
                        },
                        text: 'All Events',
                        textColor: eventController.userStartindex.value == 0
                            ? Colors.black
                            : Colors.white,
                        backgroundColor:
                            eventController.userStartindex.value == 0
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
                          eventController.userStartindex.value = 1;
                          eventController.getEvents(tapStatus: "myEvents");
                        },
                        text: 'My Events',
                        textColor: eventController.userStartindex.value == 1
                            ? Colors.black
                            : Colors.white,
                        backgroundColor:
                            eventController.userStartindex.value == 1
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
                          eventController.userStartindex.value = 2;
                          eventController.getEvents(tapStatus: "completed");
                        },
                        text: 'Completed',
                        textColor: eventController.userStartindex.value == 2
                            ? Colors.black
                            : Colors.white,
                        backgroundColor:
                            eventController.userStartindex.value == 2
                                ? Colors.amber
                                : const Color(0xFF161616),
                        // minWidth: 110,
                        horizontalMargin: 0,
                        verticalMargin: 15,
                      ),
                    ),
                    10.horizontalSpace,
                  ],
                ),
                10.verticalSpace,
                Obx(() {
                  switch (eventController.userStartindex.value) {
                    case 0:
                      return buildUserEventList(
                        eventController.allEvents,
                        eventController.allEventLoading.value,
                        AppKeys.allEventsPage,
                        eventController,
                      );
                    case 1:
                      return buildUserEventList(
                        eventController.myEvents,
                        eventController.myEventLoading.value,
                        AppKeys.myEventPage,
                        eventController,
                      );
                    case 2:
                      return buildUserEventList(
                        eventController.completed,
                        eventController.completedEventLoading.value,
                        AppKeys.completedEventPage,
                        eventController,
                      );
                    default:
                      return Container();
                  }
                }),
              ],
            );
          }),
        ),
      ),
    );
  }
}
