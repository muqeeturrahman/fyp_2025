import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/Notification_controller/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

PreferredSizeWidget navAppbar({
  String title = '',
  bool showNotificationIcon = false,
  bool centerTitle = false,
  VoidCallback? onDrawerTap,
  VoidCallback? onNotificationTap,
  VoidCallback? onOtherIconTap,
  String? showOtherIcon = '',
}) {
  final nc = Get.put(NotificationController());
  return AppBar(
    backgroundColor: AppColors.transparentcolor,
    elevation: 0,
    leading: GestureDetector(
      onTap: onDrawerTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 15),
        child: Transform.scale(
          scale: 0.7,
          child: SvgPicture.asset(
            AssetsIcons.humSvg,
          ),
        ),
      ),
    ),
    actions: [
      if (showOtherIcon != '' && showNotificationIcon)
        Row(
          children: [
            GestureDetector(
              onTap: onOtherIconTap,
              child: Padding(
                padding: const EdgeInsets.only(top: 0, right: 15),
                child: SvgPicture.asset(
                  showOtherIcon!,
                  height: 35,
                ),
              ),
            ),
            GestureDetector(
              onTap: onNotificationTap,
              child: Padding(
                padding: const EdgeInsets.only(top: 5, right: 15),
                child: Stack(
                  children: [
                    SvgPicture.asset(
                      AssetsIcons.notificationSvg,
                      height: 40,
                    ),
                    Obx(() {
                      return nc.notifcationCount.value != 0
                          ? Positioned(
                              right: 2,
                              child: Container(
                                height: 12.h,
                                width: 12.w,
                                decoration: BoxDecoration(
                                  color: AppColors.kPrimary,
                                  borderRadius: BorderRadius.circular(
                                    10,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    '${nc.notifcationCount.value}',
                                    style: urbanistFont(
                                        fontsize: 8,
                                        fontweight: FontWeight.w900,
                                        color: AppColors.blackColor),
                                  ),
                                ),
                              ),
                            )
                          : SizedBox.shrink();
                    })
                  ],
                ),
              ),
            ),
          ],
        )
      else if (showOtherIcon != '')
        GestureDetector(
          onTap: onOtherIconTap,
          child: Padding(
            padding: const EdgeInsets.only(top: 5, right: 15),
            child: SvgPicture.asset(
              showOtherIcon!,
              height: 35,
            ),
          ),
        )
      else
        GestureDetector(
          onTap: onNotificationTap,
          child: Padding(
            padding: const EdgeInsets.only(top: 5, right: 15),
            child: Stack(
              children: [
                SvgPicture.asset(
                  AssetsIcons.notificationSvg,
                  height: 40,
                ),
                Obx(() {
                  return nc.notifcationCount.value != 0
                      ? Positioned(
                          right: 2,
                          child: Container(
                            height: 12.h,
                            width: 12.w,
                            decoration: BoxDecoration(
                              color: AppColors.kPrimary,
                              borderRadius: BorderRadius.circular(
                                10,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '${nc.notifcationCount.value}',
                                style: urbanistFont(
                                    fontsize: 8,
                                    fontweight: FontWeight.w900,
                                    color: AppColors.blackColor),
                              ),
                            ),
                          ),
                        )
                      : SizedBox.shrink();
                })
              ],
            ),
          ),
        ),
    ],
    title: Text(
      title,
      style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
    ),
    centerTitle: centerTitle,
  );
}
