import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/session/session_tab_button_widget.dart';
import 'package:Fate/view/UserFolder/sessionModule/build_session_list.dart';
import 'package:Fate/view/UserFolder/sessionModule/join_a_session_screen.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SessionScreen extends StatefulWidget {
  const SessionScreen({super.key});

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  final sessionController = Get.put(SessionController());

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      sessionController.getAllMySession();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.transparentcolor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: SessionTabButtonWidget(
                  sessionController: sessionController,
                ),
              ),
              Obx(() {
                switch (sessionController.startindex.value) {
                  case 0:
                    return buildMySessions(sessionController);
                  case 1:
                    return const JoinaSessionScreen();
                  default:
                    return buildJoinedSessions(sessionController);
                }
              }),
              70.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
