import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ShimmerVendorBookingPlaceHolder extends StatelessWidget {
  const ShimmerVendorBookingPlaceHolder({
    super.key,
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(21),
        child: Shimmer(
          duration: const Duration(seconds: 2),
          interval: const Duration(seconds: 1),
          color: Colors.white,
          colorOpacity: 0.3,
          enabled: true,
          direction: const ShimmerDirection.fromLTRB(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    height: 150.h,
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade800,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
              8.verticalSpace,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 150.w,
                      height: 10.h,
                      color: Colors.grey.shade800,
                    ),
                    4.verticalSpace,
                    Container(
                      width: 100.w,
                      height: 10.h,
                      color: Colors.grey.shade800,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    // Container(
    //   padding: const EdgeInsets.only(bottom: 5),
    //   margin: const EdgeInsets.all(10),
    //   decoration: BoxDecoration(
    //     color: const Color(0xFF161616),
    //     borderRadius: BorderRadius.circular(21),
    //     border: Border.all(color: const Color(0xFF382D00), width: 1),
    //   ),
    //   child: ClipRRect(
    //     borderRadius: BorderRadius.circular(21),
    //     child: Shimmer(
    //       duration: const Duration(seconds: 2),
    //       interval: const Duration(seconds: 1),
    //       color: Colors.white,
    //       colorOpacity: 0.3,
    //       enabled: true,
    //       direction: const ShimmerDirection.fromLTRB(),
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Stack(
    //             children: [
    //               Container(
    //                 height: 100,
    //                 margin: const EdgeInsets.all(10),
    //                 decoration: BoxDecoration(
    //                   color: Colors.grey.shade800,
    //                   borderRadius: const BorderRadius.all(
    //                     Radius.circular(12),
    //                   ),
    //                 ),
    //               ),
    //               Positioned(
    //                 top: 15,
    //                 right: 15,
    //                 child: Row(
    //                   children: [
    //                     Container(
    //                       color: Colors.grey.shade800,
    //                     )
    //                   ],
    //                 ),
    //               ),
    //             ],
    //           ),
    //           Padding(
    //             padding: const EdgeInsets.all(8.0),
    //             child: Row(
    //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //               children: [
    //                 Row(
    //                   children: [
    //                     Container(
    //                       width: 30.r,
    //                       height: 30.r,
    //                       decoration: BoxDecoration(
    //                         color: Colors.grey.shade800,
    //                         shape: BoxShape.circle,
    //                       ),
    //                     ),
    //                     10.horizontalSpace,
    //                     Column(
    //                       crossAxisAlignment: CrossAxisAlignment.start,
    //                       children: [
    //                         Container(
    //                           width: 80.w,
    //                           height: 10.h,
    //                           color: Colors.grey.shade800,
    //                         ),
    //                         3.verticalSpace,
    //                         Container(
    //                           width: 35.w,
    //                           height: 10.h,
    //                           color: Colors.grey.shade800,
    //                         ),
    //                       ],
    //                     ),
    //                   ],
    //                 ),
    //                 Container(
    //                   width: 30.w,
    //                   height: 20.h,
    //                   decoration: BoxDecoration(
    //                     borderRadius: BorderRadius.circular(100),
    //                     color: Colors.grey.shade800,
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //           8.verticalSpace,
    //           Padding(
    //             padding: const EdgeInsets.symmetric(horizontal: 8),
    //             child: Column(
    //               crossAxisAlignment: CrossAxisAlignment.start,
    //               children: [
    //                 Container(
    //                   width: 150.w,
    //                   height: 10.h,
    //                   color: Colors.grey.shade800,
    //                 ),
    //                 4.verticalSpace,
    //                 Container(
    //                   width: 100.w,
    //                   height: 10.h,
    //                   color: Colors.grey.shade800,
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }
}
