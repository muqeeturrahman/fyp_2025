import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_event_place_holder.dart';
import 'package:Fate/res/components/vendor_events_custom_card.dart';
import 'package:Fate/view/VendorFolder/EventModuleOfVendor/event_detail_vendor_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget buildVendorEventList(
    List<dynamic> events, bool isLoading, String page, eventController) {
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
            Get.to(() => EventDetailScreenVendor(
                  page: page,
                  eventData: events[index],
                  eventController: eventController,
                ));
          },
          child: VendorEventsCustomCard(
            iscompleted: events[index]["completion_status"] == "completed"
                ? true
                : false,
            data: events[index],
          ),
        );
      },
    );
  } else {
    return SizedBox(
      height: 0.68.sh,
      child: const Center(
        child: Text(
          "No Events Found",
          style: TextStyle(color: AppColors.whiteColor),
        ),
      ),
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
