import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/viewModels/controller/Notification_controller/notification_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketController extends GetxController {
  final UserController? userController;
  final VendorController? vendorController;
  UserPreferences userPreferences = UserPreferences();
  SocketController({this.userController, this.vendorController});
  final notificationController = Get.put(NotificationController());

  @override
  void onInit() {
    super.onInit();
    initSocket();
    userPreferences.saveUserId(userController!.user.value.user?.sId);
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
    socket1
        .onConnect((data) => Logger.logSuccess("Connection Established $data"));
    socket1.onReconnect((data) {
      Logger.logInfo("Reconnection $data");
    });
    socket1.onConnectError((data) => Logger.logError("Connection Error $data"));
    socket1.onDisconnect((data) {
      Logger.logInfo("Connection Disconnected $data");
    });
    notificationCount();
  }

  notificationCount() {
    if (userController != null) {
      socket1
          .connect()
          .on('notification-count-${userController!.user.value.user!.sId}',
              (data) async {
        if (int.tryParse(data.toString()) != null) {
          notificationController.changeValue(data);
        }
      });
    } else {
      socket1
          .connect()
          .on('notification-count-${vendorController!.vendor.value.user!.sId}',
              (data) async {
        if (int.tryParse(data.toString()) != null) {
          notificationController.changeValue(data);
        }
      });
    }
  }
}
