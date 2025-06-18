import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SessionTabButtonWidget extends StatelessWidget {
  final SessionController sessionController;

  const SessionTabButtonWidget({super.key, required this.sessionController});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Row(
        children: [
          10.horizontalSpace,
          Expanded(
            child: _SessionButton(
              text: 'My Sessions',
              isSelected: sessionController.startindex.value == 0,
              onPress: () {
                sessionController.startindex.value = 0;
                sessionController.getAllMySession();
              },
            ),
          ),
          5.horizontalSpace,
          Expanded(
            child: _SessionButton(
              text: 'Join a Session',
              isSelected: sessionController.startindex.value == 1,
              onPress: () {
                sessionController.startindex.value = 1;
              },
            ),
          ),
          5.horizontalSpace,
          Expanded(
            child: _SessionButton(
              text: 'Joined Sessions',
              isSelected: sessionController.startindex.value == 2,
              onPress: () {
                sessionController.startindex.value = 2;
                sessionController.getAllMyJoinedSession();
              },
            ),
          ),
          10.horizontalSpace,
        ],
      );
    });
  }
}

class _SessionButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onPress;

  const _SessionButton({
    required this.text,
    required this.isSelected,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return AppButton(
      onPress: onPress,
      text: text,
      backgroundColor: isSelected ? Colors.amber : AppColors.backgroundColor,
      textColor: isSelected ? AppColors.blackColor : AppColors.whiteColor,
      verticalMargin: 8,
      horizontalMargin: 0,
    );
  }
}
