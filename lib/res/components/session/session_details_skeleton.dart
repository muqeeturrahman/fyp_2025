import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SessionDetailsSkeleton extends StatelessWidget {
  final bool enabled;
  final int itemCount;
  final double verticalPadding;
  final Color highlightColor;
  final Color baseColor;

  const SessionDetailsSkeleton({
    super.key,
    required this.enabled,
    this.itemCount = 4,
    this.verticalPadding = 5.0,
    this.highlightColor = Colors.white,
    this.baseColor = const Color(0xFF707070),
  });

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: enabled,
      effect: ShimmerEffect(
        highlightColor: highlightColor,
        baseColor: baseColor,
      ),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: verticalPadding.h),
            child: Row(
              children: [
                Text(
                  '--',
                  style: urbanistFont(fontweight: FontWeight.w500),
                ),
                15.horizontalSpace,
                Expanded(
                  child: Text(
                    "Lorem ipsum dolor sit amet",
                    style: urbanistFont(
                      fontsize: 15,
                      fontweight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
