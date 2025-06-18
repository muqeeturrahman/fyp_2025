import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/cancel_booking_dialog.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/eventsmodule/edit_event.dart';
import 'package:Fate/view/UserFolder/eventsmodule/report_event.dart';
import 'package:Fate/viewModels/controller/vendor_controller/event/event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class UserEventAppBarAction extends StatelessWidget {
  final String page;
  final EventController eventController;
  final Map<String, dynamic> eventData;

  const UserEventAppBarAction({
    super.key,
    required this.page,
    required this.eventController,
    required this.eventData,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (eventController.angle.value == 0.0 && page == AppKeys.myEventPage) {
        return _buildEditDeleteActions(context);
      } else if (page == AppKeys.allEventsPage &&
          eventController.angle.value == 0.0) {
        return _buildReportAction();
      } else {
        return Container();
      }
    });
  }

  Widget _buildEditDeleteActions(BuildContext context) {
    return Positioned(
      right: 20,
      child: Container(
        height: 90.h,
        width: 120.w,
        decoration: BoxDecoration(
          color: AppColors.backgroundColor.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  Get.to(() => EditEventScreen(eventData: eventData));
                },
                child: _buildActionRow(
                  iconPath: 'assets/edit.png',
                  label: 'Edit',
                ),
              ),
              const Divider(color: Colors.white),
              GestureDetector(
                onTap: () {
                  _showDeleteDialog(context);
                },
                child: _buildActionRow(
                  iconPath: 'assets/trash.png',
                  label: 'Delete',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReportAction() {
    return Positioned(
      right: 15,
      child: GestureDetector(
        onTap: () {
          Get.to(() => ReportEventScreen(
                eventController: eventController,
                eventId: eventData["_id"],
              ));
        },
        child: Container(
          height: 51.h,
          width: 130,
          decoration: BoxDecoration(
            color: AppColors.backgroundColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/exclimation.png', scale: 1),
              5.horizontalSpace,
              Text(
                'Report',
                style: urbanistFont(
                  fontsize: 14,
                  fontweight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionRow({required String iconPath, required String label}) {
    return Row(
      children: [
        Image.asset(iconPath),
        5.horizontalSpace,
        Text(
          label,
          style: urbanistFont(
            fontsize: 14,
            fontweight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      barrierColor: Colors.black,
      context: context,
      builder: (BuildContext context) {
        return Obx(() {
          return CancelBookingDialog(
            text1: 'Delete Event',
            text2: 'Are you sure you want to delete this Event?',
            ontap1: () {
              eventController.deleteEvent(eventData["_id"]);
            },
            ontap2: () {
              Get.back();
            },
            isLoading: eventController.deleteLoading.value,
          );
        });
      },
    );
  }
}
