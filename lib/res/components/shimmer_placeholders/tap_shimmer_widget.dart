import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class TapShimmerWidget extends StatelessWidget {
  final double height;
  final int count;

  const TapShimmerWidget({
    super.key,
    this.count = 5,
    this.height = 35,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ShimmerTapList(count: count),
    );
  }
}

class ShimmerTapList extends StatelessWidget {
  const ShimmerTapList({
    super.key,
    required this.count,
  });

  final int count;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: count,
      shrinkWrap: true,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        return Container(
          width: 70,
          margin: EdgeInsets.symmetric(horizontal: 5.w),
          decoration: BoxDecoration(
              color: Colors.transparent,
              border:
                  Border.all(color: const Color.fromARGB(255, 143, 123, 34)),
              borderRadius: BorderRadius.circular(100)),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Shimmer(
                duration: const Duration(milliseconds: 600),
                interval: const Duration(milliseconds: 600),
                color: Colors.amber,
                colorOpacity: 1,
                enabled: true,
                direction: const ShimmerDirection.fromLTRB(),
                child: const Text("")),
          ),
        );
      },
    );
  }
}
