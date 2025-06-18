// Helper function for building "Joined Sessions" section
import 'package:Fate/res/components/session/empty_session_widget.dart';
import 'package:Fate/res/components/session/session_data_widget.dart';
import 'package:Fate/res/components/session/session_skeleton_widget.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/UserFolder/sessionModule/friends_get_together_screen.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Helper function for building "My Sessions" section
Widget buildMySessions(SessionController sessionController) {
  if (sessionController.loading.value) {
    return SessionSkeleton(skeletonEnable: sessionController.loading.value);
  } else if (sessionController.mySession.value.sessions!.isEmpty) {
    return EmptySessionWidget(
      title: "Empty Session",
      description:
          "It looks like you don't have any Session right now. We'll let you know when there's something new.",
      onTap: () {
        sessionController.getAllMySession();
      },
    );
  } else {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: sessionController.mySession.value.sessions?.length,
      itemBuilder: (context, index) {
        return buildSessionCard(index, sessionController,
            isJoinedSession: false);
      },
    );
  }
}

Widget buildJoinedSessions(SessionController sessionController) {
  if (sessionController.joinedSessionLoading.value) {
    return SessionSkeleton(
        skeletonEnable: sessionController.joinedSessionLoading.value);
  } else if (sessionController.myJoinedSession.value.sessions!.isEmpty) {
    return EmptySessionWidget(
      title: "Empty Session",
      description:
          "It looks like you don't have any Joined Session right now. We'll let you know when there's something new.",
      onTap: () {
        sessionController.getAllMyJoinedSession();
      },
    );
  } else {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: sessionController.myJoinedSession.value.sessions?.length,
      itemBuilder: (context, index) {
        return buildSessionCard(
            index, isJoinedSession: true, sessionController);
      },
    );
  }
}

// Helper function for building each session card
Widget buildSessionCard(int index, SessionController sessionController,
    {required bool isJoinedSession}) {
  final session = isJoinedSession
      ? sessionController.myJoinedSession.value.sessions![index]
      : sessionController.mySession.value.sessions![index];

  return GestureDetector(
    onTap: () {
      sessionController.setSessionId(session.sId!);
      Get.to(() => FriendsGetTogetherScreen(
            page: isJoinedSession
                ? AppKeys.joinSessionPage
                : AppKeys.mySessionPage,
            sessionController: sessionController,
          ));
    },
    child: SessionDataWidget(
      tipColor: const Color.fromARGB(255, 138, 110, 1),
      sessionName: session.sessionName.toString(),
      date: Utils.dateFormateDMMMMYYYY(session.createdAt.toString()),
      memberCount: session.totalMembers.toString(),
    ),
  );
}
