import 'package:Fate/data/repository/search_user_repository/search_user_repository.dart';
import 'package:Fate/models/search_user/search_user.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchUserController extends GetxController {
  final _searchRepo = SearchUserRepository();
  final searchUserTexEditing = TextEditingController().obs;
  UserPreferences userPreferences = UserPreferences();

  Rx<SearchUser> searchUser = SearchUser(auth: []).obs;

  RxList invitedUsersId = [].obs;
  RxBool loading = false.obs;
  RxBool inviteLoading = false.obs;

  setUser(SearchUser data) {
    List<Auth> updatedAuthList = data.auth?.map((e) {
          if (invitedUsersId.contains(e.sId)) {
            e.isInvited = true;
          }
          return e; // Return the modified or unmodified Auth object
        }).toList() ??
        [];

    searchUser.value = SearchUser(auth: updatedAuthList);
  }

  void addOrRemoveUserIdToInvite(String userId, index) {
    bool isExists = invitedUsersId.any((element) => element == userId);
    if (isExists) {
      invitedUsersId.remove(userId);
      searchUser.value.auth![index].isInvited = false;
    } else {
      invitedUsersId.add(userId);
      searchUser.value.auth![index].isInvited = true;
    }
    update();
  }

  void searchUserByUserName() {
    loading.value = true;
    Map data = {"username": searchUserTexEditing.value.text};

    userPreferences.getUserToken().then((token) {
      _searchRepo.getUserByName(data, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          searchUser.value = SearchUser(auth: []);
          setUser(SearchUser.fromJson(value["data"]));
        }
        // Utils.snackBar('Mood', value["message"].toString());
      }).onError((error, stackTrace) {
        if (kDebugMode) {
          Logger.logInfo(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void inviteUserInSession(String sessionId) {
    inviteLoading.value = true;

    Map data = {"userId": [], "sessionid": sessionId};

    for (var ele in invitedUsersId) {
      data["userId"].add(ele);
    }

    userPreferences.getUserToken().then((token) {
      _searchRepo.inviteParticipant(data, token.toString()).then((value) {
        if (value["status"] == true) {
          Get.close(2);
        }
        inviteLoading.value = false;
        Utils.snackBar('Invitation', value["message"].toString());
      }).onError((error, stackTrace) {
        inviteLoading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      inviteLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
    update();
  }
}
