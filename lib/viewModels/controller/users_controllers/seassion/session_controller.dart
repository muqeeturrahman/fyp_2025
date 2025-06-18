import 'package:Fate/data/repository/session_repository/session_repository.dart';
import 'package:Fate/models/session/my_session_module.dart';
import 'package:Fate/models/session/session_details_module.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/UserFolder/sessionModule/start_session_screen.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/viewModels/controller/nav/nav_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SessionController extends GetxController {
  final _sessionRepo = SessionRepository();
  var sessionNameController = TextEditingController().obs;
  UserPreferences userPreferences = UserPreferences();
  final navController = Get.put(NavController());
  final userController = Get.put(UserController());
  Rx<MySession> mySession = MySession(sessions: []).obs;
  Rx<MySession> myJoinedSession = MySession(sessions: []).obs;
  Rx<SessionDetailsModule> mySessionDetails =
      SessionDetailsModule(updates: [], users: []).obs;
  RxList services = [].obs;
  RxList<String> pollServiceIds = RxList<String>();
  RxBool loading = true.obs;
  RxBool detailLoading = true.obs;
  RxBool joinedSessionLoading = true.obs;
  RxBool leaveSessionLoading = false.obs;
  RxBool startSessionLoading = false.obs;
  RxBool sessionRecommendationLoading = true.obs;
  RxBool endSessionLoading = false.obs;
  RxInt startindex = 0.obs;
  RxInt participantTapIndex = 0.obs;
  RxDouble angle = 0.0.obs;
  RxString selectedSessionID = "".obs;
  RxString sessionStatus = "pending".obs;

  void setSessionId(String sID) {
    selectedSessionID.value = sID;
  }

  void setSessionStatus(String sStatus) {
    sessionStatus.value = sStatus;
  }

  void rotateImage() {
    angle.value = (angle.value == 0) ? 3.14 / 2 : 0;
  }

  void addSessionData(MySession data) {
    mySession.value = MySession(sessions: []);
    mySession.value = data;
  }

  void addJoinedSessionData(MySession data) {
    myJoinedSession.value = MySession(sessions: []);
    myJoinedSession.value = data;
  }

  void addSessionDetailData(SessionDetailsModule data) {
    mySessionDetails.value = SessionDetailsModule(updates: [], users: []);
    mySessionDetails.value = data;
  }

  updateFavState(int index) {
    services[index]["isFavourite"] = !services[index]["isFavourite"];
    update();
  }

  String convertUtcDateIntoTime(String date) {
    DateTime localDateTime = DateTime.parse(date).toLocal();
    String formattedTime = DateFormat('hh:mm a').format(localDateTime);
    return formattedTime;
  }

  addServiceIdInPoll(String serviceId) {
    if (pollServiceIds.contains(serviceId)) {
      pollServiceIds.remove(serviceId);
    } else {
      pollServiceIds.add(serviceId);
    }
  }

  bool isAddedToPoll(String serviceId) {
    return pollServiceIds.contains(serviceId);
  }

  void getAllMySession() {
    loading.value = true;

    userPreferences.getUserToken().then((token) {
      _sessionRepo.getMySessions(token.toString()).then((value) {
        if (value["status"] == true) {
          addSessionData(MySession.fromJson(value["data"]));
          loading.value = false;
        } else {
          // Utils.snackBar("Session", value["message"]);
          mySession.value = MySession(sessions: []);
          loading.value = false;
        }
      }).onError((error, stackTrace) {
        loading.value = false;

        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void getAllMyJoinedSession() {
    joinedSessionLoading.value = true;

    userPreferences.getUserToken().then((token) {
      _sessionRepo.getMyJoinedSessions(token.toString()).then((value) {
        if (value["status"] == true) {
          addJoinedSessionData(MySession.fromJson(value["data"]));
          joinedSessionLoading.value = false;
        } else {
          // Utils.snackBar("Session", value["message"]);
          myJoinedSession.value = MySession(sessions: []);
          joinedSessionLoading.value = false;
        }
      }).onError((error, stackTrace) {
        joinedSessionLoading.value = false;

        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      joinedSessionLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void getMySessionDetailsByID() {
    detailLoading.value = true;
    Map data = {"sessionid": selectedSessionID.value.toString()};
    userPreferences.getUserToken().then((token) {
      _sessionRepo.getMySessionsById(token.toString(), data).then((value) {
        if (value["status"] == true &&
            value["data"]["foundSession"]["sessionStatus"] == "completed") {
          // Get.close(1);
          setSessionStatus(value["data"]["foundSession"]["sessionStatus"]);
          addSessionDetailData(SessionDetailsModule.fromJson(value["data"]));

          detailLoading.value = false;
          Utils.snackBar("Session", "Session Completed");
        } else if (value["status"] == true &&
            value["data"]["foundSession"]["sessionStatus"] == "pending") {
          Utils.snackBar("Session", value["message"].toString());
          setSessionStatus(value["data"]["foundSession"]["sessionStatus"]);
          addSessionDetailData(SessionDetailsModule.fromJson(value["data"]));
          // Logger.logInfo(value["data"].toString());
          detailLoading.value = false;
        } else if (value["status"] == true &&
            value["data"]["foundSession"]["sessionStatus"] == "started") {
          Utils.snackBar("Session", "Session Started");
          setSessionStatus(value["data"]["foundSession"]["sessionStatus"]);
          addSessionDetailData(SessionDetailsModule.fromJson(value["data"]));
          // bool isHost = data["users"].any((element) =>
          //     (element["role"] == "host") &&
          //     (element["_id"] == userController.user.value.user?.sId));
          // if (!isHost) {
          // Logger.logInfo(value["data"].toString());
          // SessionController sessionController = Get.find<SessionController>();
          // Get.to(
          //     () => StartSessionScreen(sessionController: sessionController));
          detailLoading.value = false;
          // }
        } else {
          Utils.snackBar("Session", value["message"].toString());
          detailLoading.value = false;
        }
      }).onError((error, stackTrace) {
        detailLoading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      detailLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void leaveSession() {
    leaveSessionLoading.value = true;
    Map data = {"sessionid": selectedSessionID.value.toString()};
    userPreferences.getUserToken().then((token) {
      _sessionRepo.leaveSession(data, token.toString()).then((value) {
        if (value["status"] == true) {
          leaveSessionLoading.value = false;
          startindex.value = 0;
          navController.onItemTaapped(4);
          Get.offUntil(
            GetPageRoute(
              page: () {
                return const Nav();
              },
            ),
            (route) => route.settings.name == "/Nav",
          );
          Utils.snackBar("Session", value["message"].toString());
          // addSessionDetailData(SessionDetailsModule.fromJson(value["data"]));
        } else {
          Utils.snackBar("Session", value["message"].toString());
          leaveSessionLoading.value = false;
        }
      }).onError((error, stackTrace) {
        leaveSessionLoading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      leaveSessionLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void startSession() {
    startSessionLoading.value = true;
    Map data = {"sessionid": selectedSessionID.value.toString()};
    userPreferences.getUserToken().then((token) {
      _sessionRepo.startSession(data, token.toString()).then((value) {
        if (value["status"] == true) {
          startSessionLoading.value = false;
          startindex.value = 0;
          SessionController sessionController = Get.find<SessionController>();
          Get.to(
              () => StartSessionScreen(sessionController: sessionController));
          Utils.snackBar("Session", value["message"].toString());
          // addSessionDetailData(SessionDetailsModule.fromJson(value["data"]));
        } else {
          Utils.snackBar("Session", value["message"].toString());
          startSessionLoading.value = false;
        }
      }).onError((error, stackTrace) {
        startSessionLoading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      startSessionLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void getSessionReCommendationBySessionId() {
    userPreferences.getUserToken().then((token) {
      sessionRecommendationLoading.value = true;
      _sessionRepo
          .getMySessionsRecommendationsBySessionId(
              selectedSessionID.value.toString(), token.toString())
          .then((value) {
        if (value["status"] == true) {
          sessionRecommendationLoading.value = false;

          services.clear();
          services.addAll(value["data"]);
        } else {
          Utils.snackBar("Session", value["message"].toString());
          sessionRecommendationLoading.value = false;
        }
      }).onError((error, stackTrace) {
        sessionRecommendationLoading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      sessionRecommendationLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  bool shouldShowActionButton(String userRole, Users user) {
    // Check if the current user is a host
    if (userRole == 'host') {
      // Return false if the other user's role is 'host' or if the session status is 'completed'
      return user.role == 'host' || sessionStatus.value == "completed";
    }
    // For non-host roles, always show the action button
    return true;
  }

  void removeUserFromSession(String userId, int index) {
    mySessionDetails.value.users![index].isLoading.value = true;

    Map data = {
      "sessionid": selectedSessionID.value.toString(),
      "userId": userId
    };
    userPreferences.getUserToken().then((token) {
      _sessionRepo.removeUserFromSession(data, token.toString()).then((value) {
        if (value["status"] == true) {
          Utils.snackBar("Session", value["message"].toString());
          mySessionDetails.value.users![index].isLoading.value = false;
        } else {
          Utils.snackBar("Session", value["message"].toString());
          mySessionDetails.value.users![index].isLoading.value = false;
        }
      }).onError((error, stackTrace) {
        mySessionDetails.value.users![index].isLoading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      mySessionDetails.value.users![index].isLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void endSession() {
    endSessionLoading.value = true;
    Map data = {"sessionid": selectedSessionID.value.toString()};
    userPreferences.getUserToken().then((token) {
      _sessionRepo.endSession(data, token.toString()).then((value) {
        if (value["status"] == true) {
          endSessionLoading.value = false;
          Utils.snackBar("Session", value["message"].toString());

          startindex.value = 0;
          Get.offUntil(
            GetPageRoute(
              page: () {
                navController.onItemTaapped(4);

                return const Nav();
              },
            ),
            (route) => route.settings.name == "/Nav",
          );
        } else {
          Utils.snackBar("Session", value["message"].toString());

          endSessionLoading.value = false;
        }
      }).onError((error, stackTrace) {
        endSessionLoading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      endSessionLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }
}
