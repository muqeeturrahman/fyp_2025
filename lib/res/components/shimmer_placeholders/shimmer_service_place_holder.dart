import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ShimmerServicePlaceHolder extends StatelessWidget {
  final bool isShowRecommendedTag;
  const ShimmerServicePlaceHolder(
      {super.key, this.isShowRecommendedTag = true});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(21),
        child: Shimmer(
          duration: const Duration(seconds: 2),
          interval: const Duration(seconds: 1),
          color: Colors.white,
          colorOpacity: 0.3,
          enabled: true,
          direction: const ShimmerDirection.fromLTRB(),
          child: Container(
            width: 200.w,
            decoration: BoxDecoration(
              color: const Color(0xFF161616),
              borderRadius: BorderRadius.circular(21),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12.0),
                    topRight: Radius.circular(12.0),
                  ),
                  child: Container(
                    height: 90,
                    color: const Color(0xFF161616),
                    child: Container(
                      margin: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade800,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20.r,
                        backgroundColor: Colors.grey.shade800,
                      ),
                      5.horizontalSpace,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: isShowRecommendedTag ? 50.w : 90.w,
                              height: 10.h,
                              color: Colors.grey.shade800,
                            ),
                            3.verticalSpace,
                            Container(
                              width: 35.w,
                              height: 10.h,
                              color: Colors.grey.shade800,
                            ),
                          ],
                        ),
                      ),
                      isShowRecommendedTag
                          ? Container(
                              width: 50.w,
                              height: 20.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: Colors.grey.shade800,
                              ),
                            )
                          : const SizedBox.shrink(),
                    ],
                  ),
                ),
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
                5.verticalSpace,
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 60.w,
                        height: 15.h,
                        color: Colors.grey.shade800,
                      ),
                      const Spacer(),
                      Container(
                        width: 70.w,
                        height: 15.h,
                        color: Colors.grey.shade800,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
