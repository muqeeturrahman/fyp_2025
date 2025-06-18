import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/four_square_components/foursquare_recommendation_card.dart';
import 'package:Fate/res/components/home_custom_card.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_service_place_holder.dart';
import 'package:Fate/res/components/shimmer_placeholders/tap_shimmer_widget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/Dashboard/card_detail_screen.dart';
import 'package:Fate/view/UserFolder/Dashboard/four_square_detail.screen.dart';
import 'package:Fate/view/UserFolder/Dashboard/search_screen.dart';
import 'package:Fate/viewModels/controller/location/location_controller.dart';
import 'package:Fate/viewModels/controller/socket_controller/socket_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/home/user_home_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:Fate/viewModels/controller/weather_api/weather_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final weatherController = Get.put(WeatherController());
  final homeController = Get.put(UserHomeController());
  final userController = Get.put(UserController());
  final locationController = Get.put(LocationController());

  @override
  void initState() {
    homeController.getCategoryAndServicesByCategory();
    // homeController.getFourSquareRecommendation(
    //   locationController.latitude.value,
    //   locationController.longitude.value,
    //   userController.user.value.user!.userMood!.moodVibes ?? [],
    // );
    WidgetsBinding.instance.addPostFrameCallback((context) async {
      Get.put(SocketController(userController: userController));
    });
    super.initState();
  }

  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: _refreshIndicatorKey,
      color: Colors.amber,
      backgroundColor: AppColors.backgroundColor,
      onRefresh: () async {
        homeController.getCategoryAndServicesByCategory();
        // homeController.getFourSquareRecommendation(
        //   locationController.latitude.value,
        //   locationController.longitude.value,
        //   userController.user.value.user!.userMood!.moodVibes ?? [],
        // );
      },
      child: SafeArea(
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          drawer: Container(
            color: Colors.white,
            width: 0.7.sw,
            height: 1.sh,
          ),
          key: scaffoldKey,
          backgroundColor: Colors.transparent,
          body: Container(
            margin: const EdgeInsets.symmetric(horizontal: 15),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(() {
                        return weatherController.loading.value
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        height: 38,
                                        width: 38,
                                        decoration: const BoxDecoration(
                                          image: DecorationImage(
                                            image: AssetImage('assets/sun.png'),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      10.horizontalSpace,
                                      const Text(
                                        '...°C',
                                        style: TextStyle(
                                            fontSize: 24, color: Colors.white),
                                      ),
                                    ],
                                  ),
                                  15.verticalSpace,
                                  SizedBox(
                                    width: 0.9.sw,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Precipitation: 0%',
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white),
                                            ),
                                            Text(
                                              'Humidity: ...%',
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white),
                                            ),
                                            Text(
                                              'Wind: ... m/s',
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white),
                                            ),
                                          ],
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Weather',
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white,
                                                  fontweight: FontWeight.w600),
                                            ),
                                            Text(
                                              DateFormat('EEEE h:mm a')
                                                  .format(DateTime.now())
                                                  .toString(),
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white),
                                            ),
                                            Text(
                                              '...',
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        height: 38,
                                        width: 38,
                                        alignment: Alignment.center,
                                        // decoration: BoxDecoration(
                                        //   image: DecorationImage(

                                        //     image: NetworkImage(
                                        //         "http://openweathermap.org/img/wn/${weatherController.weatherData.weatherIcon}@4x.png"),
                                        //     fit: BoxFit.cover,
                                        //   ),
                                        // ),
                                        child: Image.network(
                                            "http://openweathermap.org/img/wn/${weatherController.weatherData.weatherIcon}@4x.png",
                                            color: Colors.amber,
                                            fit: BoxFit.cover),
                                      ),
                                      10.horizontalSpace,
                                      Text(
                                        '${weatherController.weatherData.temperature!.celsius!.toStringAsFixed(0)}°C',
                                        style: const TextStyle(
                                            fontSize: 24, color: Colors.white),
                                      ),
                                    ],
                                  ),
                                  15.verticalSpace,
                                  SizedBox(
                                    width: 0.9.sw,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Precipitation: 0%',
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white),
                                            ),
                                            Text(
                                              'Humidity: ${weatherController.weatherData.humidity.toStringAsFixed(0)}%',
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white),
                                            ),
                                            Text(
                                              'Wind: ${weatherController.weatherData.windSpeed.toStringAsFixed(0)} m/s',
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white),
                                            ),
                                          ],
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Weather',
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white,
                                                  fontweight: FontWeight.w600),
                                            ),
                                            Text(
                                              DateFormat('EEEE h:mm a')
                                                  .format(DateTime.now())
                                                  .toString(),
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white),
                                            ),
                                            Text(
                                              weatherController
                                                  .weatherData.weatherMain
                                                  .toString(),
                                              style: urbanistFont(
                                                  fontsize: 10,
                                                  color: Colors.white),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              );
                      }),
                    ],
                  ),
                  AppInput(
                    placeHolder: "Search activities",
                    verticalPadding: 0,
                    controller: homeController.serachEditingController.value,
                    postfixIcon: GestureDetector(
                      onTap: () {
                        Get.to(
                          () => SearchScreen(controller: homeController),
                        );
                      },
                      child: Image.asset(
                        'assets/search.png',
                        color: Colors.white,
                      ),
                    ),
                    borderColor: Colors.white,
                  ),

                  10.verticalSpace,
                  Text(
                    'Category',
                    style: urbanistFont(
                        fontsize: 18,
                        fontweight: FontWeight.w600,
                        color: Colors.white),
                  ),
                  15.verticalSpace,
                  Obx(() {
                    return !homeController.categoryLoading.value
                        ? SizedBox(
                            height: 35,
                            child: ListView.builder(
                              itemCount: homeController.chooseCategory.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    homeController.selectCategoryAndGetServices(
                                        homeController.chooseCategory[index]
                                            ['categoryName']);
                                    // homeController.selectCategory.value =
                                    //     homeController.chooseCategory[index]
                                    //         ['vibesName'];
                                  },
                                  child: Obx(() {
                                    return Container(
                                      margin: const EdgeInsets.only(right: 10),
                                      child: AppButton(
                                        text: homeController
                                            .chooseCategory[index]
                                                ['categoryName']
                                            .toString()
                                            .capitalize!,
                                        minWidth: 0,
                                        backgroundColor: homeController
                                                    .selectCategory.value ==
                                                homeController
                                                        .chooseCategory[index]
                                                    ['categoryName']
                                            ? Colors.amber
                                            : Colors.transparent,
                                        borderColor: const Color.fromARGB(
                                            255, 143, 123, 34),
                                        verticalMargin: 6,
                                        horizontalMargin: 0,
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                          )
                        : TapShimmerWidget();
                  }),
                  10.verticalSpace,
                  Text(
                    'Near By',
                    style: urbanistFont(
                        fontsize: 18,
                        fontweight: FontWeight.w600,
                        color: Colors.white),
                  ),
                  10.verticalSpace,
                  Obx(() {
                    return !homeController.loading.value
                        ? homeController.services.isNotEmpty
                            ? GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: homeController.services.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.8.dm,
                                  crossAxisSpacing: 15,
                                  mainAxisSpacing: 15,
                                ),
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                      onTap: () {
                                        homeController.postclickCount(
                                            param: homeController
                                                .services[index]["_id"]);
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                CardDetailScreen(
                                              controller: homeController,
                                              serviceData: homeController
                                                  .services[index],
                                              index: index,
                                            ),
                                          ),
                                        );
                                      },
                                      child: CustomActivityCard(
                                        isverified: true,
                                        showrecommended:
                                            homeController.services[index]
                                                        ["recommended"] ==
                                                    null
                                                ? false
                                                : true,
                                        serviceData:
                                            homeController.services[index],
                                      ));
                                },
                              )
                            : Container(
                                height: 50,
                                width: 1.sw,
                                // color: Colors.amber,
                                alignment: Alignment.center,
                                child: const Text(
                                  "No Services Found",
                                  style: TextStyle(color: Colors.white),
                                ),
                              )
                        : SizedBox(
                            height: 240,
                            child: GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 2,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.8.dm,
                                crossAxisSpacing: 0,
                                mainAxisSpacing: 0,
                              ),
                              itemBuilder: (context, index) {
                                return const ShimmerServicePlaceHolder();
                              },
                            ),
                          );
                  }),
                  10.verticalSpace,
                  Obx(() {
                    return AppButton(
                      text: 'Get More Recommendation',
                      backgroundColor: Colors.amber,
                      textColor: Colors.black,
                      verticalMargin: 15,
                      buttonLoader: homeController.recommendationLoading.value,
                      onPress: () {
                        homeController.getMoreRecommendations();
                      },
                    );
                  }),
                  5.verticalSpace,
                  Container(
                    margin: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 10),
                    height: 80,
                    width: 1.sw,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      image: DecorationImage(
                          image: AssetImage(
                            'assets/banner.jpeg',
                          ),
                          fit: BoxFit.cover),
                    ),
                  ),
                  // SizedBox(
                  //   height: 250,
                  //   child: GridView.builder(
                  //     itemCount: 6,
                  //     gridDelegate:
                  //         const SliverGridDelegateWithFixedCrossAxisCount(
                  //       crossAxisCount: 2,
                  //       childAspectRatio: 0.85,
                  //       crossAxisSpacing: 0,
                  //       mainAxisSpacing: 0,
                  //     ),
                  //     itemBuilder: (context, index) {
                  //       return const CustomActivityCard(isverified: true);
                  //     },
                  //   ),
                  // ),

                  Text(
                    'Four Square Recommendations',
                    style: urbanistFont(
                        fontsize: 18,
                        fontweight: FontWeight.w600,
                        color: Colors.white),
                  ),
                  10.verticalSpace,
                  // Obx(() {
                  //   return !homeController.fourSquareLoading.value
                  //       ? homeController.fourSquareRecommendation.isNotEmpty
                  //           ? GridView.builder(
                  //               shrinkWrap: true,
                  //               physics: const NeverScrollableScrollPhysics(),
                  //               itemCount: homeController
                  //                   .fourSquareRecommendation.length,
                  //               gridDelegate:
                  //                   SliverGridDelegateWithFixedCrossAxisCount(
                  //                 crossAxisCount: 2,
                  //                 childAspectRatio: 0.8.dm,
                  //                 crossAxisSpacing: 0,
                  //                 mainAxisSpacing: 15,
                  //               ),
                  //               itemBuilder: (context, index) {
                  //                 return GestureDetector(
                  //                     onTap: () {
                  //                       Get.to(
                  //                         () => FourSquareDetailScreen(
                  //                           controller: homeController,
                  //                           serviceData: homeController
                  //                                   .fourSquareRecommendation[
                  //                               index],
                  //                           venueID: homeController
                  //                                   .fourSquareRecommendation[
                  //                               index]["venue"]["id"],
                  //                         ),
                  //                       );
                  //                     },
                  //                     child: FourSquareRecommendationCard(
                  //                       fourSquareData: homeController
                  //                           .fourSquareRecommendation[index],
                  //                     ));
                  //               },
                  //             )
                  //           : Container(
                  //               height: 50,
                  //               width: 1.sw,
                  //               // color: Colors.amber,
                  //               alignment: Alignment.center,
                  //               child: const Text(
                  //                 "No Four Square Recommendations Found",
                  //                 style: TextStyle(color: Colors.white),
                  //               ),
                  //             )
                  //       : SizedBox(
                  //           height: 240,
                  //           child: GridView.builder(
                  //             physics: const NeverScrollableScrollPhysics(),
                  //             itemCount: 2,
                  //             gridDelegate:
                  //                 const SliverGridDelegateWithFixedCrossAxisCount(
                  //               crossAxisCount: 2,
                  //               childAspectRatio: 0.8,
                  //               crossAxisSpacing: 0,
                  //               mainAxisSpacing: 0,
                  //             ),
                  //             itemBuilder: (context, index) {
                  //               return const ShimmerServicePlaceHolder();
                  //             },
                  //           ),
                  //         );
                  // }),

                  40.verticalSpace,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
