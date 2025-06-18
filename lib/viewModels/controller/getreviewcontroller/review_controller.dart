import 'package:Fate/data/repository/getreview_repository/getreview_repository.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class ReviewController extends GetxController {
  final reviewRepo = ReviewRepository();
  UserPreferences userPreferences = UserPreferences();
  RxList reviewData = [].obs;
  RxDouble average = 0.0.obs;
  RxBool loading = true.obs;

  getReview({required String reviewId}) async {
    loading.value = true;
    Map data = {
      "serviceId": reviewId,
    };
    await userPreferences.getUserToken().then((token) async {
      await reviewRepo.getReviews(token.toString(), data).then((value) {
        if (value["status"] == true) {
          // Utils.snackBar("Event", value["message"].toString());
          reviewData.clear();
          average.value = 0.0;
          reviewData.addAll(value["data"]["reviews"]);
          average.value =
              double.parse(value["data"]["averageRating"].toString());
        } else {
          reviewData.clear();
          average.value = 0.0;
          // Utils.snackBar("Event", value["message"].toString());
        }
        loading.value = false;
      }).onError((error, stackTrace) {
        loading.value = false;

        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      loading.value = false;

      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  makeFavoriteToggle(String serviceId) async {
    // loading.value = true;
    Map data = {
      "serviceId": serviceId,
    };
    await userPreferences.getUserToken().then((token) async {
      await reviewRepo
          .makeFavoriteService(token.toString(), data)
          .then((value) {
        if (value["status"] == true) {
          Utils.snackBar("Event", value["message"].toString());
        } else {
          Utils.snackBar("Event", value["message"].toString());
        }
        // loading.value = false;
      }).onError((error, stackTrace) {
        // loading.value = false;

        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      // loading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }
}
