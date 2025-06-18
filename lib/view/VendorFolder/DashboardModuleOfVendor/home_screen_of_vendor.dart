import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/services_card.dart';
import 'package:Fate/res/components/shimmer_placeholders/analytics_shimmer.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_service_place_holder.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/VendorFolder/AdMobileOfVendor/ad_overview_screen_vendor.dart';
import 'package:Fate/view/VendorFolder/ServicesModuleOfVendor/services_detail_screen_vendor.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/viewModels/controller/nav/nav_controller.dart';
import 'package:Fate/viewModels/controller/socket_controller/socket_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:Fate/viewModels/controller/vendor_controller/service/service_controller.dart';
import 'package:Fate/viewModels/controller/weather_api/weather_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class HomeScreenVendor extends StatefulWidget {
  const HomeScreenVendor({super.key});

  @override
  State<HomeScreenVendor> createState() => _HomeScreenVendorState();
}

class _HomeScreenVendorState extends State<HomeScreenVendor> {
  final navController = Get.put(NavController());
  final servicesController = Get.put(ServicesController());
  final vendorController = Get.put(VendorController());
  final weatherController = Get.put(WeatherController());

  @override
  void initState() {
    servicesController.getServicesAndAnalytics();
    WidgetsBinding.instance.addPostFrameCallback((context) async {
      Get.put(SocketController(vendorController: vendorController));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        weatherController.getWeatherDetails();
        servicesController.getServicesAndAnalytics();
      },
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      Container(
                        height: 84.h,
                        width: 363.w,
                        decoration: BoxDecoration(
                          color: AppColors.backgroundColor,
                          border: GradientBoxBorder(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFFFFCE00).withOpacity(0.7),
                                Colors.black,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(21),
                        ),
                        child: Obx(() {
                          return weatherController.loading.value
                              ? Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 24),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Image.asset(AssetsImages.sun),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "...",
                                            style: urbanistFont(
                                                fontsize: 38,
                                                fontweight: FontWeight.w400,
                                                color: Colors.amber),
                                          ),
                                          Text(
                                            '°C',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400,
                                                color: Colors.amber),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Precipitation: 0%',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400),
                                          ),
                                          Text(
                                            'Humidity: ...',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400),
                                          ),
                                          Text(
                                            'Wind: ... m/s',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Weather',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w600),
                                          ),
                                          Text(
                                            DateFormat('EEEE h:mm a')
                                                .format(DateTime.now())
                                                .toString(),
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400),
                                          ),
                                          Text(
                                            '...',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              : Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 24),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      GestureDetector(
                                          onTap: () {
                                            weatherController
                                                .getWeatherDetails();
                                          },
                                          child: Image.network(
                                            "http://openweathermap.org/img/wn/${weatherController.weatherData.weatherIcon}@4x.png",
                                            color: Colors.amber,
                                          )),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            weatherController.weatherData
                                                .temperature!.celsius!
                                                .toStringAsFixed(0),
                                            style: urbanistFont(
                                                fontsize: 38,
                                                fontweight: FontWeight.w400,
                                                color: Colors.amber),
                                          ),
                                          Text(
                                            '°C',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400,
                                                color: Colors.amber),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Precipitation: 0%',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400),
                                          ),
                                          Text(
                                            'Humidity: ${weatherController.weatherData.humidity.toStringAsFixed(0)}%',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400),
                                          ),
                                          Text(
                                            'Wind: ${weatherController.weatherData.windSpeed.toStringAsFixed(0)} m/s',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Weather',
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w600),
                                          ),
                                          Text(
                                            // 'Saturday 6:00 pm'
                                            DateFormat('EEEE h:mm a')
                                                .format(DateTime.now())
                                                .toString(),
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400),
                                          ),
                                          Text(
                                            weatherController
                                                .weatherData.weatherMain
                                                .toString(),
                                            style: urbanistFont(
                                                fontsize: 10,
                                                fontweight: FontWeight.w400),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                        }),
                      ),
                      26.verticalSpace,
                      Text(
                        'Analytics',
                        style: urbanistFont(
                            fontsize: 18, fontweight: FontWeight.w600),
                      ),
                      10.verticalSpace,
                      Obx(() {
                        return servicesController.loading.value
                            ? const AnalyticsShimmer()
                            : Column(
                                children: [
                                  Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10.w),
                                    width: 363.w,
                                    decoration: BoxDecoration(
                                      color: AppColors.backgroundColor,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        10.verticalSpace,
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10.w),
                                          child: Text(
                                            "Weekly Stats",
                                            style: urbanistFont(
                                                fontsize: 18,
                                                fontweight: FontWeight.w700,
                                                color: Colors.amber),
                                          ),
                                        ),
                                        10.verticalSpace,
                                        SizedBox(
                                          height: 200.h,
                                          child: SfCartesianChart(
                                            plotAreaBorderWidth: 0,
                                            primaryXAxis: const CategoryAxis(
                                              majorGridLines:
                                                  MajorGridLines(width: 0),
                                              majorTickLines:
                                                  MajorTickLines(size: 0),
                                              // minorTickLines:
                                              //     const MinorTickLines(size: 0),
                                            ),
                                            primaryYAxis: const NumericAxis(
                                              minimum: 0,
                                              maximum: 35,
                                              interval: 5,
                                              majorGridLines:
                                                  MajorGridLines(width: 0),
                                              majorTickLines:
                                                  MajorTickLines(size: 0),
                                              minorTickLines:
                                                  MinorTickLines(size: 0),
                                            ),
                                            series: <CartesianSeries>[
                                              ColumnSeries<ChartData, String>(
                                                dataSource: servicesController
                                                    .getChartData(),
                                                xValueMapper:
                                                    (ChartData data, _) =>
                                                        data.x,
                                                yValueMapper:
                                                    (ChartData data, _) =>
                                                        data.y,
                                                pointColorMapper:
                                                    (ChartData data, _) =>
                                                        data.color,
                                                borderRadius: BorderRadius.only(
                                                  topLeft:
                                                      Radius.circular(10.r),
                                                  topRight:
                                                      Radius.circular(10.r),
                                                ),
                                                width: 0.4,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  14.verticalSpace,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        height: 97.h,
                                        width: 174.w,
                                        decoration: BoxDecoration(
                                          color: AppColors.backgroundColor,
                                          borderRadius:
                                              BorderRadius.circular(21),
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              servicesController
                                                  .convertToString(
                                                      servicesController
                                                              .anlyticsData[
                                                          "bookingsCount"]),
                                              style: urbanistFont(
                                                  fontsize: 28,
                                                  fontweight: FontWeight.w700,
                                                  color: Colors.amber),
                                            ),
                                            Text(
                                              'Total booking',
                                              style: urbanistFont(
                                                  fontsize: 12,
                                                  fontweight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: 97.h,
                                        width: 174.w,
                                        decoration: BoxDecoration(
                                          color: AppColors.backgroundColor,
                                          borderRadius:
                                              BorderRadius.circular(21),
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              servicesController
                                                  .convertToString(
                                                      servicesController
                                                              .anlyticsData[
                                                          "servicesCount"]),
                                              style: urbanistFont(
                                                  fontsize: 28,
                                                  fontweight: FontWeight.w700,
                                                  color: Colors.amber),
                                            ),
                                            Text(
                                              'Total service',
                                              style: urbanistFont(
                                                  fontsize: 12,
                                                  fontweight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              );
                      }),
                      28.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Services offered',
                            style: urbanistFont(
                                fontsize: 18, fontweight: FontWeight.w600),
                          ),
                          GestureDetector(
                            onTap: () {
                              navController.onItemTaapped(4);
                              Get.to(() => const Nav());
                            },
                            child: Text(
                              'View All',
                              style: urbanistFont(
                                  fontsize: 12,
                                  fontweight: FontWeight.w600,
                                  color: Colors.amber,
                                  decoration: TextDecoration.underline,
                                  decorationcolor: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                10.verticalSpace,
                Obx(
                  () {
                    return !servicesController.loading.value
                        ? servicesController.services.isNotEmpty
                            ? Container(
                                width: 1.sw,
                                padding: EdgeInsets.symmetric(horizontal: 10.w),
                                height: 240.dm,
                                child: GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount:
                                      servicesController.services.length < 2
                                          ? 1
                                          : 2,
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 0.85.dm,
                                    crossAxisSpacing: 5,
                                    mainAxisSpacing: 0,
                                  ),
                                  itemBuilder: (context, index) {
                                    return GestureDetector(
                                      onTap: () {
                                        Get.to(
                                          () => ServicesDetailVendorScreen(
                                            data: servicesController
                                                .services[index],
                                            serviceController:
                                                servicesController,
                                            vendor: vendorController
                                                .vendor.value.user!,
                                            index: index,
                                          ),
                                        );
                                      },
                                      child: ServiceCard(
                                        showrecommended: false,
                                        data:
                                            servicesController.services[index],
                                        user:
                                            vendorController.vendor.value.user!,
                                      ),
                                    );
                                  },
                                ),
                              )
                            : const SizedBox(
                                height: 80,
                                child: Center(
                                  child: Text(
                                    "No Services Found",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              )
                        : Container(
                            width: 1.sw,
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            height: 240.dm,
                            child: GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 2,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.85.dm,
                                crossAxisSpacing: 5,
                                mainAxisSpacing: 0,
                              ),
                              itemBuilder: (context, index) {
                                return const ShimmerServicePlaceHolder(
                                  isShowRecommendedTag: false,
                                );
                              },
                            ),
                          );
                  },
                ),
                30.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
