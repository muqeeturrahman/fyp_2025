import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/vendor_controller/booking/vendor_booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BookingVendorCustomCard extends StatelessWidget {
  final bool isverified;
  final bool iscancelled;
  final bool iscompleted;
  final VendorBookingController vendorBookingController;
  final dynamic bookingData;
  const BookingVendorCustomCard({
    super.key,
    this.isverified = false,
    this.iscancelled = false,
    this.iscompleted = false,
    required this.vendorBookingController,
    required this.bookingData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 5),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF161616),
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: const Color(0xFF382D00), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 150.h,
                width: 1.sw,
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(12),
                  ),
                  // image: DecorationImage(
                  //   image: NetworkImage(AppUrl.imageUrl +
                  //       bookingData["media"][0]["file"].toString()),
                  //   fit: BoxFit.cover,
                  // ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: bookingData["media"].isEmpty
                      ? Container()
                      : Image.network(
                          AppUrl.imageUrl +
                              bookingData["media"][0]["file"].toString(),
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return NetworkImageProgressIndicator(
                              loadingProgress: loadingProgress,
                            );
                          },
                          errorBuilder: (context, exception, stackTrace) {
                            return const NetworkImageExceptionWidget(
                              showRetryText: false,
                            );
                          },
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              if (bookingData["bookings"]["status"] == "cancelled")
                Positioned(
                  top: 15,
                  left: 15,
                  child: Row(
                    children: [
                      Container(
                        height: 24.h,
                        width: 86.w,
                        decoration: BoxDecoration(
                          color: const Color(0xffF14336).withOpacity(0.4),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 8.h,
                              width: 8.h,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xffF14336),
                              ),
                            ),
                            5.horizontalSpace,
                            Text(
                              'Cancelled',
                              style: urbanistFont(
                                  fontsize: 12, fontweight: FontWeight.w400),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              if (bookingData["bookings"]["status"] == "completed")
                Positioned(
                  top: 15,
                  left: 15,
                  child: Row(
                    children: [
                      Container(
                        height: 24.h,
                        width: 86.w,
                        decoration: BoxDecoration(
                          color: const Color(0xff28B446).withOpacity(0.4),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 8.h,
                              width: 8.h,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xff28B446),
                              ),
                            ),
                            5.horizontalSpace,
                            Text(
                              'Completed',
                              style: urbanistFont(
                                  fontsize: 12, fontweight: FontWeight.w400),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              if (isverified)
                Positioned(
                  bottom: 15,
                  left: 15,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF004CFF),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: const Text(
                      'Verified',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Container(
            width: 1.sw,
            height: 50.h,
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            child: Text(
              '${bookingData["activity_type"].toString().capitalize} - ${bookingData["title"].toString().capitalize}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
              overflow: TextOverflow.fade,
            ),
          ),
          5.verticalSpace,
        ],
      ),
    );
  }
}
