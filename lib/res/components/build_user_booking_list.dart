import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/custom_cancelled_card.dart';
import 'package:Fate/res/components/custom_completed_card.dart';
import 'package:Fate/res/components/ongoing_custom_card.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_user_booking_place_holder.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_user_cancelorcomplete_booking_place_holder.dart';
import 'package:Fate/view/UserFolder/Dashboard/ongoing_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget buildUserBookingList(
    List<dynamic> booking, bool isLoading, int tabIndex, bookcontroller) {
  if (isLoading) {
    return tabIndex == 0
        ? buildShimmerPlaceholder()
        : buildShimmerForCancelOrCompletePlaceholder();
  } else if (booking.isNotEmpty) {
    if (tabIndex == 0) {
      return SizedBox(
        // height: 1.sh,
        width: 0.99.sw,
        child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runAlignment: WrapAlignment.start,
            runSpacing: -5,
            spacing: -8,
            children: List.generate(booking.length, (index) {
              return SizedBox(
                width: 0.5.sw,
                // height: 265.dm,
                child: GestureDetector(
                    onTap: () {
                      Get.to(() => OnGoingDetailScreen(
                            data: booking[index],
                            bookingController: bookcontroller,
                            index: index,
                          ));
                    },
                    child: OnGoingCustomCard(
                      isheartwhite: true,
                      bookingData: booking[index],
                    )),
              );
            })),
      );
    } else if (tabIndex == 1) {
      return SizedBox(
        // height: 1.sh,
        width: 0.99.sw,
        child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runAlignment: WrapAlignment.start,
            runSpacing: -5,
            spacing: -8,
            children: List.generate(booking.length, (index) {
              return SizedBox(
                width: 0.5.sw,
                // height: 320.dm,
                child: GestureDetector(
                    onTap: () {},
                    child: CancelledCustomCard(
                      data: booking[index],
                      bookingController: bookcontroller,
                    )),
              );
            })),
      );
    } else {
      return Container(
        alignment: Alignment.topLeft,
        // height: 1.sh,
        width: 0.99.sw,
        child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runAlignment: WrapAlignment.start,
            runSpacing: -5,
            spacing: -8,
            children: List.generate(booking.length, (index) {
              return SizedBox(
                width: 0.5.sw,
                // height: 320.dm,
                child: GestureDetector(
                    onTap: () {},
                    child: CompletedBookingCard(
                      completeddata: booking[index],
                      bookingcontroller: bookcontroller,
                    )),
              );
            })),
      );
    }
  } else {
    return SizedBox(
      height: 0.68.sh,
      child: const Center(
          child: Text(
        "No Booking Found",
        style: TextStyle(color: AppColors.whiteColor),
      )),
    );
  }
}

Widget buildShimmerPlaceholder() {
  return SizedBox(
    height: 1.sh,
    child: GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.80,
        crossAxisSpacing: 0,
        mainAxisSpacing: 0,
      ),
      itemBuilder: (context, index) {
        return const ShimmerUserBookingPlaceHolder();
      },
    ),
  );
}

Widget buildShimmerForCancelOrCompletePlaceholder() {
  return SizedBox(
    height: 1.sh,
    width: 0.99.sw,
    child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        runAlignment: WrapAlignment.start,
        runSpacing: -5,
        spacing: -8,
        children: List.generate(4, (index) {
          return SizedBox(
            width: 0.5.sw,
            height: 275.dm,
            child: const ShimmerUserCancelOrCompletedBookingPlaceHolder(),
          );
        })),
  );
}
