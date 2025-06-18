// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';

import 'package:Fate/models/chat/chat_model.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_message/session_message_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:Fate/viewModels/services/task_queue.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SessionChatSocketController extends GetxController {
  final SessionController sessionController = Get.put(SessionController());
  final UserController userController = Get.put(UserController());
  final SessionMessageController sessionMessageController =
      Get.put(SessionMessageController());

  @override
  void onInit() {
    super.onInit();
    initSocket();
  }

  late io.Socket socket;
  initSocket() async {
    socket = io.io(
      AppUrl.baseUrl,
      io.OptionBuilder()
          .setTransports(["websocket"])
          .enableAutoConnect()
          .enableForceNew()
          .setExtraHeaders({
            "user_id": "${userController.user.value.user?.sId}",
            "session_id": sessionController.selectedSessionID,
          })
          .build(),
    );
    socket.onConnect((data) {
      Logger.logSuccess("Connection Established");
      connectAllListener();
    });
    socket.onReconnect((data) {
      Logger.logInfo("Reconnection $data");
      connectAllListener();
    });
    socket.onConnectError((data) {
      Logger.logError("Connection Error $data");
    });
    socket.onDisconnect((data) {
      Logger.logError("Connection Disconnected $data");
    });
  }

  void votePollEmit(int messageIndex, int pollIndex) {
    Map data = {
      "poll": sessionMessageController
          .pagingController.itemList![messageIndex].poll!.sId
          .toString(),
      "serviceId": sessionMessageController.pagingController
          .itemList![messageIndex].poll!.services![pollIndex].sId
          .toString(),
      "sessionId": sessionController.selectedSessionID.value,
      "messageId": sessionMessageController
          .pagingController.itemList![messageIndex].sId
          .toString(),
      "messageIndex": messageIndex.toString()
    };
    socket.emit(
      "vote-poll-${userController.user.value.user?.sId}-session-${sessionController.selectedSessionID}",
      data,
    );
  }

  disposeSoceket() {
    socket.disconnect();
    socket.dispose();
  }

  connectAllListener() {
    listenChat();
  }

// CHAT SOCKETS
// ============
  listenChat() {
    socket.on(
        'send-message-${userController.user.value.user!.sId}-session-${sessionController.selectedSessionID}',
        (data) async {
      if (data.isNotEmpty) {
        if (data["type"] == "poll") {
          if ((data["poll"]["State"] ?? "") == "Updated") {
            Logger.logInfo(data["poll"]["State"].toString(), name: "Status");
            // if (data["voter_Id"] != userController.user.value.user!.sId) {

            sessionMessageController.updateVoteMessageById(
              Result.fromJson(data),
            );
            // }
          } else {
            sessionMessageController.addVoteMessage(Result.fromJson(data));
          }
        } else {
          var deletedData =
              sessionMessageController.pagingController.itemList?.firstWhere(
            (element) => element.sId == "",
            orElse: () => Result(),
          );
          if ((deletedData?.sId ?? "") == "") {
            sessionMessageController.pagingController.itemList
                ?.remove(deletedData);
          }
          sessionMessageController.addOneChatData(Result.fromJson(data));
        }
      }
    });
  }
}
