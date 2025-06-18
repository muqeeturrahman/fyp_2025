import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/data/repository/getreview_repository/getreview_repository.dart';
import 'package:Fate/data/repository/service_repository/service_repository.dart';
import 'package:Fate/models/chat/chat_model.dart';
import 'package:Fate/models/login/user_model.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class UserHomeController extends GetxController {
  final authRepo = AuthRepository();
  final serviceRepo = ServiceRepository();
  final reviewRepo = ReviewRepository();

  UserPreferences userPreferences = UserPreferences();
  final serachEditingController = TextEditingController().obs;

  final categoryController = TextEditingController().obs;
  final addressController = TextEditingController().obs;
  final ratingController = TextEditingController().obs;
  final startTimeController = TextEditingController().obs;
  final endTimeController = TextEditingController().obs;

  RxString statusController = "opened".obs;

  final RxList chooseCategory = [].obs;
  RxList searchedServices = [].obs;
  RxList services = [].obs;
  RecommendedService serviceDetail = RecommendedService();
  RxList fourSquareRecommendation = [].obs;
  RxMap fourSquareRecomDetail = {}.obs;
  RxList favServices = [].obs;

  RxString selectCategory = 'All'.obs;
  RxBool categoryLoading = true.obs;
  RxBool recommendationLoading = false.obs;
  RxBool fourSquareLoading = false.obs;
  RxBool fourSquareDetailLoading = true.obs;

  RxBool searchLoading = true.obs;
  RxBool loading = true.obs;
  RxBool serviceDetailLoading = true.obs;
  RxBool favLoading = true.obs;

  List<int> ratings = [1, 2, 3, 4, 5];

  static const pageSize = 6;

  PagingController<int, dynamic> pagingController =
      PagingController(firstPageKey: 1);

  Future<void> fetchFavoritePaginateData(int pageKey) async {
    try {
      userPreferences.getUserToken().then((token) {
        serviceRepo
            .getMyFavoriteSessions(token.toString(), pageKey, pageSize)
            .then((value) {
          if (value["status"] == true) {
            final newItems = value["data"];
            final isLastPage = newItems['pagination']['hasNextPage'] == false;
            if (isLastPage) {
              pagingController.appendLastPage(newItems['result']);
            } else {
              final nextPageKey = pageKey + 1;
              pagingController.appendPage(newItems['result'], nextPageKey);
            }
          } else {
            Utils.snackBar("Services", value["message"].toString());
          }
        }).onError((error, stackTrace) {
          if (kDebugMode) {
            Logger.logError(error.toString());
          }
        });
      }).onError((error, stackTrace) {
        Utils.snackBar("Error", error.toString());
      });
    } catch (error) {
      pagingController.error = error;
    }
  }

  updateFavState(int index) {
    services[index]["isFavourite"] = !services[index]["isFavourite"];
    update();
  }

  removeFav(int index, String id) {
    makeFavoriteToggle(id);
    pagingController.itemList?.removeAt(index);
    update();
  }

  void selectCategoryAndGetServices(category) {
    selectCategory.value = category;
    getServicesByCategory();
  }

  void changeStatus(String status) {
    statusController.value = status;
  }

  Future<void> launch(url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  makeFavoriteToggle(String serviceId) async {
    Map data = {
      "serviceId": serviceId,
    };
    await userPreferences.getUserToken().then((token) async {
      await reviewRepo
          .makeFavoriteService(token.toString(), data)
          .then((value) {
        if (value["status"] == true) {
          // Utils.snackBar("Event", value["message"].toString());
        } else {
          Utils.snackBar("Event", value["message"].toString());
        }
      }).onError((error, stackTrace) {
        Utils.snackBar("Error", error.toString());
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

  void getFourSquareRecomDetail(venueID) {
    fourSquareDetailLoading.value = true;
    DateTime date = DateTime.now();
    String version =
        "${date.year}${date.month.toString().padLeft(2, '0')}${date.day.toString().padLeft(2, '0')}";

    serviceRepo.getFourSquareRecomDetail(version, venueID).then((value) {
      if (value["response"]["venue"] != null) {
        fourSquareRecomDetail.value = value["response"]["venue"];
      } else {
        Logger.logInfo(value["meta"]["errorDetail"].toString());
        Utils.snackBar(
            value["meta"]["errorType"], value["meta"]["errorDetail"]);
      }
      fourSquareDetailLoading.value = false;
    }).onError((error, stackTrace) {
      fourSquareDetailLoading.value = false;

      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }
  // 50acfd31e4b09483058dc453/?v=%2024081403&oauth_token=3HZGKSLQKW1LDF2K1SHAJADRPUGVWMY3AMAIRT0N42MRD4AR

  void getFourSquareRecommendation(
      double lat, double long, List<MoodVibes> vibes) async {
    DateTime date = DateTime.now();
    List<String> listVibes = [];

    listVibes = List.generate(
        vibes.length, (index) => vibes[index].vibesName.toString());

    serviceRepo
        .getFourSquareRecom(
      "${date.year}${date.month.toString().padLeft(2, '0')}${date.day.toString().padLeft(2, '0')}",
      "$lat $long",
      listVibes,
      "500",
    )
        .then((value) {
      Logger.logInfo(value["response"]["group"].toString(),
          name: "getFourSquare");
      if (value["response"]["group"]["totalResults"] > 0) {
        fourSquareRecommendation.clear();
        fourSquareRecommendation.addAll(value["response"]["group"]["results"]);
      } else {
        Logger.logInfo(value.toString(), name: "getFourSquare");
      }
      fourSquareLoading.value = false;
    }).onError((error, stackTrace) {
      fourSquareLoading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString(), name: "getFourSquare");
      }
    });
  }

  void clearFields() {
    addressController.value.clear();
    categoryController.value.clear();
    ratingController.value.clear();
    startTimeController.value.clear();
    endTimeController.value.clear();
  }

  void getVibes() {
    categoryLoading.value = true;

    userPreferences.getUserToken().then((token) {
      authRepo.getVibes(token.toString()).then((value) {
        categoryLoading.value = false;
        chooseCategory.clear();
        chooseCategory.addAll(value["data"]);
        chooseCategory.insert(0, {'vibesName': 'All'});
      }).onError((error, stackTrace) {
        categoryLoading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      categoryLoading.value = false;

      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void getMoreRecommendations() {
    recommendationLoading.value = true;

    userPreferences.getUserToken().then((token) {
      authRepo.getRecommendation(token.toString()).then((value) {
        recommendationLoading.value = false;
        if (value["status"]) {
          Utils.snackBar("Recommendations", value["message"]);
          Logger.logInfo(value.toString());
        } else {
          Utils.snackBar("Recommendations", value["message"]);
        }
      }).onError((error, stackTrace) {
        recommendationLoading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      recommendationLoading.value = false;

      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void searchServices() {
    searchLoading.value = true;
    Map data = {"q": serachEditingController.value.text};
    userPreferences.getUserToken().then((token) {
      serviceRepo.serachServices(token.toString(), data).then((value) {
        searchLoading.value = false;
        value;
        if (value["status"] == true) {
          searchedServices.clear();
          searchedServices.addAll(value["data"]["result"]);
        } else {
          Utils.snackBar("Services", value["message"].toString());
        }
      }).onError((error, stackTrace) {
        searchLoading.value = false;
        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      searchLoading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void getServicesByCategory() {
    loading.value = true;
    Map data = {
      "status": selectCategory.value == "All"
          ? ""
          : selectCategory.value.toLowerCase()
    };
    userPreferences.getUserToken().then((token) {
      serviceRepo.getServicesByCategory(token.toString(), data).then((value) {
        loading.value = false;
        value;
        if (value["status"] == true) {
          services.clear();
          services.addAll(value["data"]);
          Logger.logInfo(services.toString(), name: "========>");
        } else {
          Utils.snackBar("Services", value["message"].toString());
        }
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

  void getServiceDetailById(String serviceId) {
    serviceDetailLoading.value = true;
    Map data = {"serviceId": serviceId};
    userPreferences.getUserToken().then((token) {
      serviceRepo
          .getServiceDetailsByServiceId(token.toString(), data)
          .then((value) {
        if (value["status"] == true) {
          // services.clear();
          // services.addAll(value["data"]);
          serviceDetail = RecommendedService.fromJson(value["data"]);
          Logger.logInfo(serviceDetail.toString(), name: "========>");
        } else {
          Utils.snackBar("Services", value["message"].toString());
        }
        serviceDetailLoading.value = false;
      }).onError((error, stackTrace) {
        serviceDetailLoading.value = false;
        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      serviceDetailLoading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void getFilteredServices() {
    searchLoading.value = true;
    Map data = {
      "activity_type": categoryController.value.text,
      "status": statusController.value,
      "address": addressController.value.text,
    };
    if (ratingController.value.text != "") {
      data["rating"] = int.tryParse(ratingController.value.text.toString());
    }
    userPreferences.getUserToken().then((token) {
      serviceRepo.getFilteredServices(token.toString(), data).then((value) {
        searchLoading.value = false;
        if (value["status"] == true) {
          Get.close(1);
          searchedServices.clear();
          searchedServices.addAll(value["data"]);
          Logger.logInfo(searchedServices.toString(), name: "========>");
        } else {
          Utils.snackBar("Services", value["message"].toString());
        }
      }).onError((error, stackTrace) {
        searchLoading.value = false;
        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      searchLoading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void getCategoryAndServicesByCategory() {
    // categoryLoading.value = true;
    Map data = {
      "status": selectCategory.value == "All"
          ? ""
          : selectCategory.value.toLowerCase()
    };
    userPreferences.getUserToken().then((token) {
      // Making both API calls in parallel
      Future.wait([
        authRepo.getCategories(token.toString()),
        serviceRepo.getServicesByCategory(token.toString(), data)
      ]).then((responses) {
        var categoryResponse = responses[0];
        var servicesResponse = responses[1];

        if (categoryResponse["status"] == true) {
          // Handle vibes response if needed
          chooseCategory.clear();
          chooseCategory.addAll(categoryResponse["data"]);
          chooseCategory.insert(0, {'categoryName': 'All'});
        } else {
          // Handle vibes error
          Utils.snackBar('Error', categoryResponse["message"].toString());
        }

        if (servicesResponse["status"] == true) {
          services.clear();
          services.addAll(servicesResponse["data"]);
        } else {
          // Handle preferences error
          Utils.snackBar('Error', servicesResponse["message"].toString());
        }
        categoryLoading.value = false;
        loading.value = false;
      }).onError((error, stackTrace) {
        categoryLoading.value = false;
        loading.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      categoryLoading.value = false;
      loading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void postclickCount({param}) {
    userPreferences.getUserToken().then((token) {
      serviceRepo.clickCount(param, token.toString()).then((value) {
        if (value["status"] == true) {
        } else {
          // Utils.snackBar("Services", value["message"].toString());
        }
      }).catchError((error) {
        searchLoading.value = false;
        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).catchError((error) {
      searchLoading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  String convertUtcDateIntoTime(String date) {
    DateTime localDateTime = DateTime.parse(date).toLocal();
    String formattedTime = DateFormat('hh:mm a').format(localDateTime);
    return formattedTime;
  }
}
