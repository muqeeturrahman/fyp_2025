import 'package:Fate/data/repository/chat_repository/chat_repository.dart';
import 'package:Fate/models/chat/chat_model.dart';
import 'package:Fate/models/login/user_model.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/UserFolder/sessionModule/view_poll_votes_screen.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/session_chat_controller/session_chat_socket_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/session_socket_controller/session_socket_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SessionMessageController extends GetxController {
  final ChatRepository _chatRepo = ChatRepository();
  final UserPreferences userPreferences = UserPreferences();
  final SessionController sessionController = Get.put(SessionController());
  final UserController userController = Get.put(UserController());
  final TextEditingController messageEditingController =
      TextEditingController();
  ScrollController messageScrollController = ScrollController();
  final RxString currentUserId = "".obs;
  ChatModel messageList = ChatModel();
  Result voteDetail = Result();
  RxBool loader = false.obs;
  RxBool showScrollToBottomButton = false.obs;
  RxBool createPollLoading = false.obs;
  RxBool viewVotesLoading = true.obs;
  RxBool endPollingLoading = false.obs;
  RxString sessionID = "".obs;
  RxString messageID = "".obs;

  static const pageSize = 20;
  PagingController<int, Result> pagingController =
      PagingController(firstPageKey: 1);

  changeLoader(bool value) {
    loader.value = value;
    update();
  }

  void scrollToBottom() {
    messageScrollController.animateTo(
      messageScrollController.position.minScrollExtent,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeOut,
    );
    Future.delayed(Duration(milliseconds: 500), () {
      showScrollToBottomButton.value = false;
    });
  }

  addOneMessage(var data) {}

  removeOneMessage(int index) {}

  addAllMessages(var data) {}

  setVoteDetailData(Result data) {
    voteDetail = data;
    update();
  }

  void viewPoll(String sessionId, String messageId, String sessionStatus) {
    sessionID.value = sessionId;
    messageID.value = messageId;
    Get.to(() => ViewPollVotesScreen(
          sessionStatus: sessionStatus,
        ));
  }

  addVoteMessage(Result result) {
    addOneChatData(result);
    update();
  }

  updateVoteMessageById(Result result) async {
    await Future.delayed(Duration.zero, () {
      int messageIndex = pagingController.itemList
              ?.indexWhere((element) => result.sId == element.sId) ??
          -1;
      if (messageIndex.isGreaterThan(-1)) {
        pagingController.itemList![messageIndex] = result;
        Logger.logError(messageIndex.toString(), name: "Result");
      }
      update();
      return true;
    });
  }

  double countVoteAverage(Poll poll, int index) {
    // Check if the current service has votes
    int totalVotes = poll.services![index].votes?.length ?? 0;
    double progressValue = totalVotes > 0
        ? totalVotes /
            (poll.services!.fold(
                0,
                (sum, service) =>
                    sum + (service.votes?.length ?? 0))) // Calculate percentage
        : 0;
    return progressValue;
  }

  String convertDateInToTimeAgo(int index) {
    final dateTime =
        DateTime.parse(pagingController.itemList![index].createdAt!)
            .toLocal(); // Parse and convert to local time
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return '${difference.inSeconds} seconds ago';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()} weeks ago';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()} months ago';
    } else {
      return '${(difference.inDays / 365).floor()} years ago';
    }
  }

  addAllChatData(ChatModel data) {
    messageList = ChatModel();
    messageList = data;
    update();
  }

  addOneChatData(Result data) {
    // messageList.result?.removeWhere((element) => element.sId == "");
    // messageList.result?.insert(0, data);

    pagingController.itemList?.insert(0, data);
    update();
  }

  getAllMessageBySessionId(int pageKey) async {
    currentUserId.value = await userPreferences.getUserId();
    // changeLoader(true);
    userPreferences.getUserToken().then((token) {
      _chatRepo
          .getAllMessageBySessionId(sessionController.selectedSessionID.value,
              token, pageKey, pageSize)
          .then((value) {
        if (value["status"] == true) {
          final newItems = value["data"];
          final isLastPage = newItems['pagination']['hasNextPage'] == false;
          if (isLastPage) {
            // addAllChatData(ChatModel.fromJson(value["data"]));
            ChatModel data = ChatModel.fromJson(value["data"]);
            pagingController.appendLastPage(data.result ?? []);
          } else {
            final nextPageKey = pageKey + 1;
            // addAllChatData(ChatModel.fromJson(value["data"]));
            ChatModel data = ChatModel.fromJson(value["data"]);
            pagingController.appendPage(data.result ?? [], nextPageKey);
          }
        } else {
          Utils.snackBar("Services", value["message"].toString());
        }

        // Logger.logInfo(value.toString());
        // changeLoader(false);
      }).onError((error, stackTrace) {
        // changeLoader(false);

        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      // changeLoader(false);

      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  getPollDetails() async {
    viewVotesLoading.value = true;
    Map data = {"sessionId": sessionID.value, "messageId": messageID.value};
    userPreferences.getUserToken().then((token) {
      _chatRepo.getPollDetails(data, token).then((value) {
        if (value["status"] == true) {
          setVoteDetailData(Result.fromJson(value["data"]));
          viewVotesLoading.value = false;
        } else {
          viewVotesLoading.value = false;
          Utils.snackBar("Services", value["message"].toString());
        }
      }).onError((error, stackTrace) {
        viewVotesLoading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      viewVotesLoading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  sendMessage() async {
    var message = {
      "_id": "",
      "sender": {
        "_id": userController.user.value.user?.sId.toString(),
        "email": userController.user.value.user?.email.toString(),
        "role": "user",
        "isActive": false,
        "isVerified": true,
        "isCompleted": true,
        "isSubscribed": false,
        "deviceToken": null,
        "online": true,
        "isNotification": true,
        "isDeleted": false,
        "profileId": {
          "_id": "",
          "firstName":
              userController.user.value.user?.profileId?.firstName.toString(),
          "lastName":
              userController.user.value.user?.profileId?.lastName.toString(),
          "profileImage": {
            "file": userController
                .user.value.user?.profileId?.profileImage?.file
                .toString(),
            "fileType": "Image",
          },
        },
      },
      "sessionId": "",
      "text": messageEditingController.text.toString(),
      "isRead": false,
      "type": "message",
      "createdAt": DateTime.now().toUtc().toString(),
      "status": "pending",
      "poll": null
    };
    addOneChatData(Result.fromJson(message));
    Map data = {
      "sessionId": sessionController.selectedSessionID.value.toString(),
      "type": "message",
      "text": messageEditingController.text,
    };

    for (var i = 0;
        i < sessionController.mySessionDetails.value.users!.length;
        i++) {
      data["receiver[$i]"] =
          sessionController.mySessionDetails.value.users![i].sId;
    }

    messageEditingController.clear();
    userPreferences.getUserToken().then((token) {
      _chatRepo
          .sendMessage(data, XFile(""), token)
          .then((value) {})
          .onError((error, stackTrace) {
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      // changeLoader(false);

      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  votePollEmit(int messageIndex, int pollIndex, User user) async {
    var services = pagingController.itemList?[messageIndex].poll?.services;
    bool existed = pagingController
            .itemList?[messageIndex].poll?.services?[pollIndex].votes
            ?.any((element) => element.user?.sId == user.sId) ??
        false;
    if (existed) {
      // Remove the user's vote from all services in the poll
      if (services != null) {
        for (var service in services) {
          service.votes?.removeWhere(
              (vote) => vote.user?.sId.toString() == user.sId.toString());
        }

        vote(
          pagingController
              .itemList![messageIndex].poll!.services![pollIndex].sId
              .toString(),
          pagingController.itemList![messageIndex].poll!.sId.toString(),
          pagingController.itemList![messageIndex].sId.toString(),
        );
        update();
      }
    } else {
      if (services != null) {
        for (var service in services) {
          service.votes?.removeWhere(
              (vote) => vote.user?.sId.toString() == user.sId.toString());
        }
        var voteData = {
          "_id": "",
          "poll": "",
          "serviceId": "",
          "user": {
            "_id": user.sId.toString(),
            "email": user.email.toString(),
            "profileId": {
              "_id": "",
              "firstName": user.profileId?.firstName.toString(),
              "lastName": user.profileId?.lastName.toString(),
              "age": user.profileId?.age,
              "gender": user.profileId?.gender.toString(),
              "authId": "",
              "profileImage": {
                "_id": "",
                "file": user.profileId?.profileImage?.file.toString(),
                "fileType": user.profileId?.profileImage?.fileType.toString(),
                "userId": "",
              },
              "address": "usa",
            },
          },
          "createdAt": DateTime.now().toUtc().toString(),
        };

        pagingController
            .itemList?[messageIndex].poll?.services?[pollIndex].votes
            ?.add(Votes.fromJson(voteData));
        SessionChatSocketController sessionChatSocketController =
            Get.find<SessionChatSocketController>();
        sessionChatSocketController.votePollEmit(messageIndex, pollIndex);
        update();
      }
    }
  }

  votePoll(int messageIndex, int pollIndex, User user) {
    var services = pagingController.itemList?[messageIndex].poll?.services;
    bool existed = pagingController
            .itemList?[messageIndex].poll?.services?[pollIndex].votes
            ?.any((element) => element.user?.sId == user.sId) ??
        false;
    if (existed) {
      // Remove the user's vote from all services in the poll
      if (services != null) {
        for (var service in services) {
          service.votes?.removeWhere(
              (vote) => vote.user?.sId.toString() == user.sId.toString());
        }

        vote(
          pagingController
              .itemList![messageIndex].poll!.services![pollIndex].sId
              .toString(),
          pagingController.itemList![messageIndex].poll!.sId.toString(),
          pagingController.itemList![messageIndex].sId.toString(),
        );
        update();
      }
    } else {
      if (services != null) {
        for (var service in services) {
          service.votes?.removeWhere(
              (vote) => vote.user?.sId.toString() == user.sId.toString());
        }
        var voteData = {
          "_id": "",
          "poll": "",
          "serviceId": "",
          "user": {
            "_id": user.sId.toString(),
            "email": user.email.toString(),
            "profileId": {
              "_id": "",
              "firstName": user.profileId?.firstName.toString(),
              "lastName": user.profileId?.lastName.toString(),
              "age": user.profileId?.age,
              "gender": user.profileId?.gender.toString(),
              "authId": "",
              "profileImage": {
                "_id": "",
                "file": user.profileId?.profileImage?.file.toString(),
                "fileType": user.profileId?.profileImage?.fileType.toString(),
                "userId": "",
              },
              "address": "usa",
            },
          },
          "createdAt": DateTime.now().toUtc().toString(),
        };

        pagingController
            .itemList?[messageIndex].poll?.services?[pollIndex].votes
            ?.add(Votes.fromJson(voteData));

        vote(
          pagingController
              .itemList![messageIndex].poll!.services![pollIndex].sId
              .toString(),
          pagingController.itemList![messageIndex].poll!.sId.toString(),
          pagingController.itemList![messageIndex].sId.toString(),
        );
        update();
      }
    }
  }

  vote(String serviceID, String pollId, String messageId) async {
    Map data = {
      "serviceId": serviceID,
      "poll": pollId,
      "sessionId": sessionController.selectedSessionID.value,
      "messageId": messageId
    };

    userPreferences.getUserToken().then((token) {
      _chatRepo.votePoll(data, token).then((value) {
        Logger.logSuccess(value.toString());
      }).onError((error, stackTrace) {
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  endPoll(String pollId, String messageId) async {
    endPollingLoading.value = true;
    Map data = {
      "pollId": pollId,
      "messageId": messageId,
      "sessionId": sessionController.selectedSessionID.value
    };

    userPreferences.getUserToken().then((token) {
      _chatRepo.updatePollResult(data, token).then((value) {
        endPollingLoading.value = false;

        Logger.logSuccess(value.toString());
        Get.close(1);
      }).onError((error, stackTrace) {
        endPollingLoading.value = false;

        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      endPollingLoading.value = false;

      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  createPollMessage(List<String> services) async {
    createPollLoading.value = true;
    Map data = {
      "sessionId": sessionController.selectedSessionID.value.toString(),
      "type": "poll",
      "text": messageEditingController.text,
    };

    for (var i = 0;
        i < sessionController.mySessionDetails.value.users!.length;
        i++) {
      data["receiver[$i]"] =
          sessionController.mySessionDetails.value.users![i].sId;
    }

    for (var j = 0; j < services.length; j++) {
      data["serviceId[$j]"] = services[j];
    }

    userPreferences.getUserToken().then((token) {
      _chatRepo.sendMessage(data, XFile(""), token).then((value) {
        messageEditingController.clear();
        createPollLoading.value = false;
        Get.close(1);
      }).onError((error, stackTrace) {
        createPollLoading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      createPollLoading.value = false;

      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }
}
