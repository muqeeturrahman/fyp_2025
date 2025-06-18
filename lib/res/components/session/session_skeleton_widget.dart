import 'package:Fate/res/components/session/session_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SessionSkeleton extends StatelessWidget {
  final bool skeletonEnable;
  const SessionSkeleton({
    super.key,
    required this.skeletonEnable,
  });

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: skeletonEnable,
      effect: ShimmerEffect(
        highlightColor: Colors.white,
        baseColor: Colors.grey.shade700,
      ),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 4,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {},
            child: const SessionDataWidget(
              sessionName: "Friends Gettogether ",
              date: "2024-18-09 06:60:23",
              memberCount: "4",
              tipColor: Color.fromRGBO(33, 33, 33, 1),
            ),
          );
        },
      ),
    );
  }
}
