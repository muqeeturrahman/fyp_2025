import 'package:Fate/models/session/session_details_module.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/UserFolder/sessionModule/start_session_screen.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/viewModels/controller/nav/nav_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SessionSocketController extends GetxController {
  final SessionController sessionController;
  final navController = Get.put(NavController());
  final userController = Get.put(UserController());
  SessionSocketController({required this.sessionController});

  @override
  void onInit() {
    super.onInit();
    initSocket();
    debugPrint('Socket Initialize');
  }

  late io.Socket socket1;
  initSocket() {
    socket1 = io.io(
      AppUrl.baseUrl,
      io.OptionBuilder()
          .setTransports(["websocket"])
          .enableAutoConnect()
          .enableForceNew()
          .build(),
    );
    socket1.onConnect((data) =>
        Logger.logInfo("Session Connection Established", name: "Session"));
    socket1.onReconnect((data) {
      Logger.logInfo("Reconnection $data", name: "Session");
    });
    socket1.onConnectError(
        (data) => Logger.logInfo("Connection Error $data", name: "Session"));
    socket1.onDisconnect((data) {
      Logger.logInfo("Connection Disconnected $data", name: "Session");
    });
    sessionEmitter();
  }

  sessionEmitter() {
    socket1.connect().on(
        'session-updates-${userController.user.value.user?.sId}-${sessionController.selectedSessionID}',
        (data) async {
      // ['pending', 'started', 'completed']
      Logger.logSuccess("Session Data $data", name: "Session");
      sessionController
          .addSessionDetailData(SessionDetailsModule.fromJson(data));
      Logger.logSuccess(data["foundSession"]["sessionStatus"],
          name: "Session Data");
      if (data["foundSession"]["sessionStatus"] == "completed") {
        Utils.snackBar("Session", "Session Ended");
        Get.offUntil(
          GetPageRoute(
            page: () {
              navController.onItemTaapped(4);
              return const Nav();
            },
          ),
          (route) => route.settings.name == "/Nav",
        );
      } else if (data["foundSession"]["sessionStatus"] == "started") {
        bool isHost = data["users"].any((element) =>
            (element["role"] == "host") &&
            (element["_id"] == userController.user.value.user?.sId));

        if (!isHost) {
          bool isExists = sessionController.mySessionDetails.value.users!.any(
              (element) => element.sId == userController.user.value.user?.sId);
          Logger.logError(isExists.toString(), name: "isExists");
          if (isExists) {
            // Check if SessionController is already registered, if not, create it
            SessionController sessionController;
            if (Get.isRegistered<SessionController>()) {
              sessionController = Get.find<SessionController>();
            } else {
              sessionController = Get.put(SessionController());
            }
            // Pass sessionController to StartSessionScreen
            Get.to(() => StartSessionScreen(
                  sessionController: sessionController,
                ));
          } else {
            Utils.snackBar("Session", "Host remove you from session");
            Get.offUntil(
              GetPageRoute(
                page: () {
                  navController.onItemTaapped(4);
                  return const Nav();
                },
              ),
              (route) => route.settings.name == "/Nav",
            );
          }
        }
      } else {
        bool isExists = sessionController.mySessionDetails.value.users!.any(
            (element) => element.sId == userController.user.value.user?.sId);
        if (!isExists) {
          Utils.snackBar("Session", "Host remove you from session");
          Get.offUntil(
            GetPageRoute(
              page: () {
                navController.onItemTaapped(4);
                return const Nav();
              },
            ),
            (route) => route.settings.name == "/Nav",
          );
        }
      }
    });
  }

  void diposeSocket() {
    socket1.disconnect();
    socket1.dispose();
  }
}
