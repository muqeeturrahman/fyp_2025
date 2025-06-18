import 'package:Fate/res/components/booking_vendor_custom_card.dart';
import 'package:Fate/res/components/session/empty_session_widget.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_vendor_booking_place_holder.dart';
import 'package:Fate/view/VendorFolder/BookingModuleOfVendor/booking_detail_vendor_screen.dart';
import 'package:Fate/viewModels/controller/vendor_controller/booking/vendor_booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget buildVendorBookingList(
  List<dynamic> booking,
  bool isLoading,
  int tabIndex,
  VendorBookingController vendorBookingController,
) {
  if (isLoading) {
    return buildShimmerPlaceholder();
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
          children: List.generate(
            booking.length,
            (index) {
              return SizedBox(
                width: 0.5.sw,
                child: GestureDetector(
                  onTap: () {
                    Get.to(
                      BookingDetailVendorScreen(
                        viewservices: true,
                        bookingData: booking[index],
                        vendorBookingController: vendorBookingController,
                      ),
                    );
                  },
                  child: BookingVendorCustomCard(
                    vendorBookingController: vendorBookingController,
                    bookingData: booking[index],
                  ),
                ),
              );
            },
          ),
        ),
      );
    } else if (tabIndex == 1) {
      return SizedBox(
        // height: 1.sh,
        width: 0.99.sw,
        child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runAlignment: WrapAlignment.start,
            runSpacing: -5,
            spacing: -5,
            children: List.generate(booking.length, (index) {
              return SizedBox(
                width: 0.5.sw,
                child: GestureDetector(
                    onTap: () {
                      Get.to(
                        BookingDetailVendorScreen(
                          viewservices: false,
                          isCancelled: booking[index]["bookings"]["status"] ==
                                  "cancelled"
                              ? true
                              : false,
                          bookingData: booking[index],
                          vendorBookingController: vendorBookingController,
                        ),
                      );
                    },
                    child: BookingVendorCustomCard(
                      iscancelled:
                          booking[index]["bookings"]["status"] == "cancelled"
                              ? true
                              : false,
                      vendorBookingController: vendorBookingController,
                      bookingData: booking[index],
                    )),
              );
            })),
      );
    } else {
      return SizedBox(
        // height: 1.sh,
        width: 1.sw,
        child: Wrap(
            alignment: WrapAlignment.start,
            runSpacing: -5,
            spacing: -5,
            children: List.generate(booking.length, (index) {
              return SizedBox(
                width: 0.5.sw,
                child: GestureDetector(
                    onTap: () {
                      Get.to(
                        BookingDetailVendorScreen(
                          viewservices: false,
                          isCompleted: booking[index]["bookings"]["status"] ==
                                  "completed"
                              ? true
                              : false,
                          bookingData: booking[index],
                          vendorBookingController: vendorBookingController,
                        ),
                      );
                    },
                    child: BookingVendorCustomCard(
                      iscompleted:
                          booking[index]["bookings"]["status"] == "completed"
                              ? true
                              : false,
                      vendorBookingController: vendorBookingController,
                      bookingData: booking[index],
                    )),
              );
            })),
      );
    }
  } else {
    return EmptySessionWidget(
      title: "Empty Bookings",
      description:
          "It looks like you don't have any Bookings right now. We'll let you know when there's something new.",
      onTap: () {
        vendorBookingController.getbookingServices(
          tapStatus: vendorBookingController.getPageNameFromTabIndex(tabIndex),
          isLoading: true,
        );
      },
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
        childAspectRatio: 0.8,
        crossAxisSpacing: 0,
        mainAxisSpacing: 0,
      ),
      itemBuilder: (context, index) {
        return const ShimmerVendorBookingPlaceHolder();
      },
    ),
  );
}
