import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/cancel_booking_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class AdOngoingScreen extends StatelessWidget {
  const AdOngoingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BgWidget2(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: Colors.transparent,
            title: Text(
              'Ad Overview',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
            leading: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Image.asset(AssetsImages.backbutton)),
          ),
          body: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Performance Overview',
                      style: urbanistFont(
                          fontsize: 18, fontweight: FontWeight.w700),
                    ),
                    Container(
                      height: 38.h,
                      width: 114.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.amber,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Monthly',
                            style: urbanistFont(
                              fontsize: 16,
                              fontweight: FontWeight.w500,
                              color: AppColors.blackColor,
                            ),
                          ),
                          5.horizontalSpace,
                          const Icon(
                            FontAwesomeIcons.chevronDown,
                            size: 18,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
                10.verticalSpace,
                Container(
                  height: 385.h,
                  width: 363.w,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 13, top: 19),
                        child: Text(
                          'Data Traffic',
                          style: urbanistFont(
                              fontsize: 16,
                              fontweight: FontWeight.w600,
                              color: Colors.amber),
                        ),
                      ),
                      20.verticalSpace,
                      SfCartesianChart(
                        plotAreaBorderWidth: 0,
                        primaryXAxis:const CategoryAxis(
                          majorGridLines:  MajorGridLines(width: 0),
                          majorTickLines:  MajorTickLines(size: 0),
                          // minorTickLines: const MinorTickLines(size: 0),
                        ),
                        primaryYAxis: const NumericAxis(
                          minimum: 0,
                          maximum: 50,
                          interval: 10,
                          majorGridLines: MajorGridLines(width: 0),
                          majorTickLines: MajorTickLines(size: 0),
                          minorTickLines: MinorTickLines(size: 0),
                        ),
                        series: <CartesianSeries>[
                          ColumnSeries<ChartData, String>(
                            dataSource: getChartData2(),
                            xValueMapper: (ChartData data, _) => data.x,
                            yValueMapper: (ChartData data, _) => data.y,
                            pointColorMapper: (ChartData data, _) => data.color,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10.r),
                              topRight: Radius.circular(10.r),
                            ),
                            width: 0.4,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                14.verticalSpace,
                Row(
                  children: [
                    Container(
                      height: 97.h,
                      width: 166.w,
                      decoration: BoxDecoration(
                        color: AppColors.backgroundColor,
                        borderRadius: BorderRadius.circular(21),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '12',
                            style: urbanistFont(
                                fontsize: 28,
                                fontweight: FontWeight.w700,
                                color: Colors.amber),
                          ),
                          Text(
                            'Total booking',
                            style: urbanistFont(
                                fontsize: 12, fontweight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                    15.horizontalSpace,
                    Container(
                      height: 97.h,
                      width: 170.w,
                      decoration: BoxDecoration(
                        color: AppColors.backgroundColor,
                        borderRadius: BorderRadius.circular(21),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '16',
                            style: urbanistFont(
                                fontsize: 28,
                                fontweight: FontWeight.w700,
                                color: Colors.amber),
                          ),
                          Text(
                            'Total service',
                            style: urbanistFont(
                                fontsize: 12, fontweight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                28.verticalSpace,
                FittedBox(
                  child: Row(
                    children: [
                      AppButton(
                        text: 'Pause Ad',
                        backgroundColor: Colors.amber,
                        textColor: AppColors.blackColor,
                        minWidth: 170,
                        horizontalMargin: 0,
                        onPress: () {
                          showDialog(
                              barrierColor: Colors.black,
                              context: context,
                              builder: (BuildContext context) {
                                return CancelBookingDialog(
                                  ontap1: () {
                                    Get.close(2);
                                  },
                                  ontap2: () {},
                                  text1: 'Pause Ad campaign',
                                  text2:
                                      'Are you sure you want to \n           pause Ad?',
                                );
                              });
                        },
                      ),
                      17.horizontalSpace,
                      AppButton(
                        text: 'Delete Ad',
                        backgroundColor: AppColors.blackColor,
                        textColor: AppColors.whiteColor,
                        minWidth: 170,
                        horizontalMargin: 0,
                        onPress: () {
                          showDialog(
                              barrierColor: Colors.black,
                              context: context,
                              builder: (BuildContext context) {
                                return CancelBookingDialog(
                                  ontap1: () {
                                    Get.close(2);
                                  },
                                  ontap2: () {},
                                  text1: 'Delete Ad',
                                  text2:
                                      'Are you sure you want to \n           delete Ad?',
                                );
                              });
                        },
                        borderColor: AppColors.whiteColor,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

List<ChartData> getChartData2() {
  return [
    ChartData('MON', 5, Colors.grey),
    ChartData('TUE', 10, Colors.grey),
    ChartData('WED', 15, Colors.grey),
    ChartData('THU', 20, Colors.grey),
    ChartData('FRI', 25, Colors.grey),
    ChartData('SAT', 30, Colors.grey),
    ChartData('SUN', 35, Colors.amber),
  ];
}

class ChartData {
  ChartData(this.x, this.y, this.color);
  final String x;
  final double y;
  final Color color;
}
