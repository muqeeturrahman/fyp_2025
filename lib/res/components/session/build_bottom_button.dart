import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/view/UserFolder/sessionModule/start_session_screen.dart';
import 'package:Fate/view/UserFolder/sessionModule/chat_screen.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget buildVerticalSpacing(String page) {
  return page == AppKeys.mySessionPage ? 15.verticalSpace : 30.verticalSpace;
}

Widget buildChatButton(String page, SessionController sessionController) {
  return AppButton(
    fontsize: 18,
    text: 'Chat with Fate Friend',
    backgroundColor:
        page == AppKeys.mySessionPage ? AppColors.blackColor : Colors.amber,
    textColor: page == AppKeys.mySessionPage
        ? AppColors.whiteColor
        : AppColors.blackColor,
    borderColor: page == AppKeys.mySessionPage
        ? AppColors.whiteColor
        : Colors.transparent,
    onPress: () => Get.to(() => ChatScreen(
          sessionController: sessionController,
        )),
  );
}

Widget buildSessionButton(String page, SessionController sessionController) {
  return page == AppKeys.mySessionPage
      ? Obx(() => buildStartSessionButton(sessionController))
      : Obx(() => buildGetSessionServicesButton(sessionController));
}

Widget buildStartSessionButton(SessionController sessionController) {
  final sessionStatus = sessionController.sessionStatus.value;
  return AppButton(
    fontsize: 16,
    text: sessionStatus == "completed"
        ? 'Get Session\'s Services'
        : 'Start Session',
    backgroundColor: Colors.amber,
    textColor: AppColors.blackColor,
    onPress: () {
      if (sessionStatus != "started" || sessionStatus != "completed") {
        sessionController.startSession();
      } else {
        Get.to(() => StartSessionScreen(sessionController: sessionController));
      }
    },
    buttonLoader: sessionController.startSessionLoading.value,
  );
}

Widget buildGetSessionServicesButton(SessionController sessionController) {
  return !sessionController.detailLoading.value &&
          (sessionController.sessionStatus.value == "started" ||
              sessionController.sessionStatus.value == "completed")
      ? AppButton(
          fontsize: 18,
          text: "Get Session's Services",
          backgroundColor: AppColors.blackColor,
          textColor: AppColors.whiteColor,
          borderColor: AppColors.whiteColor,
          onPress: () {
            Get.to(
                () => StartSessionScreen(sessionController: sessionController));
          },
        )
      : Container();
}
