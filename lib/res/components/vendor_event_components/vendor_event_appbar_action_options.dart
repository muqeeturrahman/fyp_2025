import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/vendor_controller/event/event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VendorEventAppBarActionOptions extends StatelessWidget {
  final EventController eventController;
  final String page;

  const VendorEventAppBarActionOptions({
    super.key,
    required this.eventController,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return page == AppKeys.myEventPage || page == AppKeys.othersEventPage
        ? Row(
            children: [
              Obx(() {
                return AnimatedRotation(
                  turns: eventController.angle.value / (2 * 3.14),
                  duration: const Duration(milliseconds: 300),
                  child: GestureDetector(
                    onTap: () {
                      eventController.rotateImage();
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 15),
                      width: 25,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.amber,
                      ),
                      child: Image.asset(
                        'assets/threedotsicon.png',
                        scale: 1.5,
                      ),
                    ),
                  ),
                );
              })
            ],
          )
        : Container(
            width: 100.w,
            margin: EdgeInsets.only(
              top: 10.h,
              bottom: 10.h,
              right: 10.w,
            ),
            decoration: BoxDecoration(
              color: const Color(0xff48C857).withOpacity(0.3),
              borderRadius: BorderRadius.circular(100),
              border: Border.all(
                color: Colors.green.shade700,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Completed',
                  style: urbanistFont(
                    fontsize: 16,
                    fontweight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          );
  }
}
