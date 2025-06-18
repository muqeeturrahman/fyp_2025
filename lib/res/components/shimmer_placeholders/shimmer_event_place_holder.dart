import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ShimmerEventPlaceHolder extends StatelessWidget {
  const ShimmerEventPlaceHolder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: const Color(0xFF161616),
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
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top image
                Container(
                  width: double.infinity,
                  height: 149.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade800,
                    borderRadius: BorderRadius.circular(21),
                  ),
                  child: const SizedBox.shrink(),
                ),
                8.verticalSpace,
                // Avatar
                Row(
                  children: [
                    CircleAvatar(
                      radius: 25.r,
                      backgroundColor: Colors.grey.shade800,
                    ),
                    10.horizontalSpace,
                    // Title
                    Container(
                      width: 150.0,
                      height: 15.0,
                      color: Colors.grey.shade800,
                    ),
                  ],
                ),
                10.verticalSpace,
                // Subtitle
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Container(
                    width: 200.0,
                    height: 15.0,
                    color: Colors.grey.shade800,
                  ),
                ),
                10.verticalSpace,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Container(
                    width: 100.0,
                    height: 15.0,
                    color: Colors.grey.shade800,
                  ),
                ),
                10.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
