import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/authScreens/choose_your_group_screen.dart';
import 'package:Fate/viewModels/services/session_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class JoinaSessionScreen extends StatefulWidget {
  const JoinaSessionScreen({super.key});

  @override
  State<JoinaSessionScreen> createState() => _JoinaSessionScreenState();
}

class _JoinaSessionScreenState extends State<JoinaSessionScreen> {
  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 0.6.sh,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Session Invitation',
            style: urbanistFont(fontsize: 18, fontweight: FontWeight.w700),
          ),
          16.verticalSpace,
          Text(
            'Please enter session code was recieved',
            textAlign: TextAlign.center,
            style: urbanistFont(fontsize: 18, fontweight: FontWeight.w400),
          ),
          20.verticalSpace,
          AppInput(
            placeHolder: 'Enter Session Code',
            label: 'Session Code',
            controller: _controller,
          ),
          32.verticalSpace,
          AppButton(
            onPress: () {
              SessionService.setSessionCode(_controller.text);
              Get.to(() => const ChooseYourGroupScreen(
                    from: AppKeys.joinSessionKey,
                  ));
            },
            text: 'Continue',
            backgroundColor: Colors.amber,
            textColor: AppColors.blackColor,
          )
        ],
      ),
    );
  }
}
