import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EventAvailableWidget extends StatelessWidget {
  final String page;
  final bool eventStatus;

  const EventAvailableWidget({
    super.key,
    required this.page,
    required this.eventStatus,
  });

  @override
  Widget build(BuildContext context) {
    if (page == AppKeys.othersEventPage) {
      return _buildAvailabilityContainer();
    } else if (page == AppKeys.myEventPage) {
      return eventStatus ? _buildAvailabilityContainer() : Container();
    } else {
      return Container();
    }
  }

  Widget _buildAvailabilityContainer() {
    return Container(
      height: 45.h,
      width: 120.w,
      decoration: BoxDecoration(
        color: Colors.blueAccent.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.verified,
            size: 18,
            color: Color.fromARGB(255, 0, 128, 255),
          ),
          2.horizontalSpace,
          Text(
            'Availability',
            style: urbanistFont(
              fontsize: 16,
              fontweight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
