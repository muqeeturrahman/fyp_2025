import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/build_vendor_booking_list.dart';
import 'package:Fate/viewModels/controller/vendor_controller/booking/vendor_booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BookingScreenVendor extends StatefulWidget {
  const BookingScreenVendor({super.key});

  @override
  State<BookingScreenVendor> createState() => _BookingScreenVendorState();
}

class _BookingScreenVendorState extends State<BookingScreenVendor> {
  final vendorBookingController = Get.put(VendorBookingController());

  @override
  void initState() {
    vendorBookingController.getbookingServices(tapStatus: "ongoing");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.only(top: 20),
            width: 1.sw,
            child: Obx(() {
              return Column(
                children: [
                  Container(
                    width: 1.sw,
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppButton(
                          onPress: () {
                            vendorBookingController.vendorStartindex.value = 0;
                            vendorBookingController.getbookingServices(
                                tapStatus: "ongoing");
                          },
                          text: 'On Going',
                          textColor:
                              vendorBookingController.vendorStartindex.value ==
                                      0
                                  ? Colors.black
                                  : Colors.white,
                          backgroundColor:
                              vendorBookingController.vendorStartindex.value ==
                                      0
                                  ? Colors.amber
                                  : const Color(0xFF161616),
                          minWidth: 110,
                          horizontalMargin: 0,
                          verticalMargin: 15,
                        ),
                        AppButton(
                          onPress: () {
                            vendorBookingController.vendorStartindex.value = 1;
                            vendorBookingController.getbookingServices(
                                tapStatus: "cancelled");
                          },
                          text: 'Cancelled',
                          textColor:
                              vendorBookingController.vendorStartindex.value ==
                                      1
                                  ? Colors.black
                                  : Colors.white,
                          backgroundColor:
                              vendorBookingController.vendorStartindex.value ==
                                      1
                                  ? Colors.amber
                                  : const Color(0xFF161616),
                          minWidth: 110,
                          horizontalMargin: 0,
                          verticalMargin: 15,
                        ),
                        AppButton(
                          onPress: () {
                            vendorBookingController.vendorStartindex.value = 2;
                            vendorBookingController.getbookingServices(
                                tapStatus: "completed");
                          },
                          text: 'Completed',
                          textColor:
                              vendorBookingController.vendorStartindex.value ==
                                      2
                                  ? Colors.black
                                  : Colors.white,
                          backgroundColor:
                              vendorBookingController.vendorStartindex.value ==
                                      2
                                  ? Colors.amber
                                  : const Color(0xFF161616),
                          minWidth: 110,
                          horizontalMargin: 0,
                          verticalMargin: 15,
                        ),
                      ],
                    ),
                  ),
                  Obx(() {
                    switch (vendorBookingController.vendorStartindex.value) {
                      case 0:
                        return buildVendorBookingList(
                          vendorBookingController.ongoingBooking,
                          vendorBookingController.ongoingLoader.value,
                          0,
                          vendorBookingController,
                        );
                      case 1:
                        return buildVendorBookingList(
                          vendorBookingController.cancelledBooking,
                          vendorBookingController.cancelledBookingLoader.value,
                          1,
                          vendorBookingController,
                        );
                      case 2:
                        return buildVendorBookingList(
                          vendorBookingController.completedBooking,
                          vendorBookingController.completedBookingLoader.value,
                          2,
                          vendorBookingController,
                        );
                      default:
                        return Container();
                    }
                  }),
                  50.verticalSpace,
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
