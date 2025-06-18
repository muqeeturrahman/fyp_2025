import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/error_info.dart';
import 'package:Fate/res/components/join_session_dialog.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/error_screens_svg.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/authScreens/choose_your_group_screen.dart';
import 'package:Fate/viewModels/controller/Notification_controller/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final notifcationController = Get.put(NotificationController());
  @override
  void initState() {
    notifcationController.getNotification();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: Colors.transparent,
            leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset('assets/backbutton.png'),
            ),
            title: Text(
              'Notifications',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: Obx(
            () {
              return notifcationController.notificationLoader.value
                  ? Skeletonizer(
                      enabled: notifcationController.notificationLoader.value,
                      effect: ShimmerEffect(
                        highlightColor: Colors.white,
                        baseColor: Colors.grey.shade700,
                      ),
                      child: ListView.builder(
                        itemCount: 7,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(220, 22, 22, 22),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: ListTile(
                                  title: Text(
                                    "Lorem ipsum dolor sit amet",
                                    style: urbanistFont(
                                      fontsize: 16,
                                      fontweight: FontWeight.w600,
                                    ),
                                  ),
                                  trailing: Container(
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(200),
                                        image: const DecorationImage(
                                            image: AssetImage(
                                                'assets/close-circle.png'))),
                                  )),
                            ),
                          );
                        },
                      ),
                    )
                  : notifcationController.notificationList.isEmpty
                      ? Container(
                          padding: const EdgeInsets.all(10),
                          height: 1.sh,
                          alignment: Alignment.center,
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.string(
                                  height: 0.55.sh,
                                  ErrorAssetsSvg.noNotificationIllistration,
                                ),
                                ErrorInfo(
                                  title: "Empty Notifications",
                                  description:
                                      "It looks like you don't have any notifications right now. We'll let you know when there's something new.",
                                  // button: you can pass your custom button,
                                  btnText: "Check again",
                                  press: () {
                                    notifcationController.getNotification();
                                  },
                                ),
                              ]),
                        )
                      : ListView.builder(
                          itemCount:
                              notifcationController.notificationList.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                if (notifcationController
                                        .notificationList[index]["type"] ==
                                    "sessionRequest") {
                                  notifcationController.extractCode(
                                      notifcationController
                                          .notificationList[index]["body"]);
                                  showDialog(
                                      barrierColor: Colors.black,
                                      context: context,
                                      builder: (BuildContext context) {
                                        return JoinSessionDialog(
                                          title: 'Session Invitation',
                                          sunTitle:
                                              'Please enter your session code you recieved',
                                          buttonTitle: "Continue",
                                          onSubmit: () {
                                            Get.close(1);
                                            Get.to(() =>
                                                const ChooseYourGroupScreen(
                                                  from: AppKeys.joinSessionKey,
                                                ));
                                          },
                                          controller: notifcationController
                                              .sessionCodeController,
                                        );
                                      });
                                }
                              },
                              child: Container(
                                margin: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                    color:
                                        const Color.fromARGB(220, 22, 22, 22),
                                    borderRadius: BorderRadius.circular(20)),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: ListTile(
                                    title: Text(
                                      notifcationController
                                                  .notificationList[index]
                                              ["title"] ??
                                          "",
                                      style: urbanistFont(
                                        color: Colors.white,
                                        fontsize: 16.sp,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                    subtitle: Text(
                                      notifcationController
                                                  .notificationList[index]
                                              ["body"] ??
                                          "",
                                      style: urbanistFont(
                                        fontsize: 13.sp,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                    trailing: GestureDetector(
                                      onTap: () {
                                        // notifcationController
                                        //     .removeNotificationIndex(index);
                                      },
                                      child: Image.asset(
                                          'assets/close-circle.png'),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
            },
          ),
        ),
      ),
    );
  }
}
