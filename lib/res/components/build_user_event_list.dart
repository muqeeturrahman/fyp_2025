import 'package:Fate/res/components/session/empty_session_widget.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_event_place_holder.dart';
import 'package:Fate/res/components/user_events_custom_card.dart';
import 'package:Fate/view/UserFolder/eventsmodule/all_event_detail_screen.dart';
import 'package:Fate/viewModels/controller/vendor_controller/event/event_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget buildUserEventList(
  List<dynamic> events,
  bool isLoading,
  String page,
  EventController eventController,
) {
  if (isLoading) {
    return buildShimmerPlaceholder();
  } else if (events.isNotEmpty) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: events.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Get.to(() => EventDetailScreen(
                  page: page,
                  eventData: events[index],
                  eventController: eventController,
                ));
          },
          child: UserEventsCustomCard(
            iscompleted: events[index]["completion_status"] == "completed"
                ? true
                : false,
            data: events[index],
          ),
        );
      },
    );
  } else {
    return EmptySessionWidget(
      title: "Empty Events",
      description:
          "It looks like you don't have any Events right now. We'll let you know when there's something new.",
      onTap: () {
        eventController.getEvents(tapStatus: page, isLoading: true);
      },
    );
  }
}

Widget buildShimmerPlaceholder() {
  return ListView.builder(
    physics: const NeverScrollableScrollPhysics(),
    shrinkWrap: true,
    itemCount: 2,
    itemBuilder: (context, index) {
      return const ShimmerEventPlaceHolder();
    },
  );
}
