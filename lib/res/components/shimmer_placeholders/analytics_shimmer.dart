import 'package:Fate/models/analytics/analytics_model.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class AnalyticsShimmer extends StatelessWidget {
  const AnalyticsShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 363.w,
          decoration: BoxDecoration(
            color: AppColors.backgroundColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Shimmer(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.verticalSpace,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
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
                        majorGridLines: MajorGridLines(width: 0),
                        majorTickLines: MajorTickLines(size: 0),
                        // minorTickLines: const MinorTickLines(size: 0),
                      ),
                      primaryYAxis: const NumericAxis(
                        minimum: 0,
                        maximum: 35,
                        interval: 5,
                        majorGridLines: MajorGridLines(width: 0),
                        majorTickLines: MajorTickLines(size: 0),
                        minorTickLines: MinorTickLines(size: 0),
                      ),
                      series: <CartesianSeries>[
                        ColumnSeries<ChartData, String>(
                          dataSource: [
                            ChartData("MON", 0.0, Colors.grey.shade100),
                            ChartData("TUE", 0.0, Colors.grey.shade100),
                            ChartData("WED", 0.0, Colors.grey.shade100),
                            ChartData("THU", 0.0, Colors.grey.shade100),
                            ChartData("FRI", 0.0, Colors.grey.shade100),
                            ChartData("SAT", 0.0, Colors.grey.shade100),
                            ChartData("SUN", 0.0, Colors.grey.shade100),
                          ],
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
                  ),
                ],
              ),
            ),
          ),
        ),
        14.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 97.h,
              width: 174.w,
              decoration: BoxDecoration(
                color: AppColors.backgroundColor,
                borderRadius: BorderRadius.circular(21),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child: Shimmer(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '',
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
              ),
            ),
            Container(
              height: 97.h,
              width: 174.w,
              decoration: BoxDecoration(
                color: AppColors.backgroundColor,
                borderRadius: BorderRadius.circular(21),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child: Shimmer(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '',
                        style: urbanistFont(
                          fontsize: 28,
                          fontweight: FontWeight.w700,
                          color: Colors.amber,
                        ),
                      ),
                      Text(
                        'Total Services',
                        style: urbanistFont(
                          fontsize: 12,
                          fontweight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildBar(int height, String day, {bool highlight = false}) {
    return Column(
      children: [
        Container(
          width: 20,
          height: height * 10.0,
          color: highlight ? Colors.yellow : Colors.grey,
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }

  Widget buildStatBox(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.yellow,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }
}
