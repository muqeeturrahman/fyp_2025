import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class VibesShimmerWidget extends StatelessWidget {
  final int chipCount;
  const VibesShimmerWidget({
    super.key,
    this.chipCount = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 15,
      children: List.generate(
        chipCount,
        (index) {
          return Container(
            width: 70.0 + index * 7,
            height: 30,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
                color: Colors.transparent,
                border:
                    Border.all(color: const Color.fromARGB(255, 143, 123, 34)),
                borderRadius: BorderRadius.circular(100)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Shimmer(
                  duration: const Duration(milliseconds: 500),
                  interval: const Duration(milliseconds: 500),
                  color: Colors.amber,
                  colorOpacity: 1,
                  enabled: true,
                  direction: const ShimmerDirection.fromLTRB(),
                  child: const Text("")),
            ),
          );
        },
      ),
    );
  }
}
