import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FourSquareRecommendationCard extends StatelessWidget {
  final dynamic fourSquareData;

  const FourSquareRecommendationCard({
    super.key,
    this.fourSquareData,
  });

  @override
  Widget build(BuildContext context) {
    fourSquareData;
    return FittedBox(
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: const Color(0xFF161616),
          borderRadius: BorderRadius.circular(21),
          border: Border.all(color: const Color(0xFF382D00), width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  width: 1.sw,
                  height: 100,
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(12),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: fourSquareData["photo"] != null
                        ? Image.network(
                            "${fourSquareData["photo"]["prefix"]}${fourSquareData["photo"]["width"]}x${fourSquareData["photo"]["height"]}${fourSquareData["photo"]["suffix"]}",
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return NetworkImageProgressIndicator(
                                loadingProgress: loadingProgress,
                              );
                            },
                            errorBuilder: (context, exception, stackTrace) {
                              return const NetworkImageExceptionWidget(
                                showRetryText: false,
                              );
                            },
                            fit: BoxFit.cover,
                          )
                        : Image.network(
                            "https://placehold.co/600x400/png",
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                Positioned(
                  bottom: 15,
                  left: 15,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(100),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 5,
                            spreadRadius: 1,
                          )
                        ]),
                    child: const Text(
                      "Recommended",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 8,
                      ),
                    ),
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // const CircleAvatar(
                  //   radius: 15,
                  //   backgroundImage: AssetImage('assets/user2.png'),
                  // ),
                  Container(
                    width: 40.r,
                    height: 40.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.kPrimary, width: 1),
                      color: const Color(0xFFC7CDCF),
                      boxShadow: const [
                        BoxShadow(
                            color: AppColors.kPrimaryShadowColor,
                            blurRadius: 5,
                            spreadRadius: 1)
                      ],
                      image: fourSquareData["venue"]["categories"].isEmpty
                          ? null
                          : DecorationImage(
                              fit: BoxFit.cover,
                              image: NetworkImage(
                                  "${fourSquareData["venue"]["categories"][0]["icon"]["prefix"]}88${fourSquareData["venue"]["categories"][0]["icon"]["suffix"]}"),
                            ),
                    ),
                  ),

                  10.horizontalSpace,
                  Container(
                    width: 115.w,
                    height: 50,
                    // color: Colors.red,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      fourSquareData["venue"]["name"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                      overflow: TextOverflow.fade,
                      softWrap: true,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 1.sw,
              height: 60,
              // color: Colors.red,
              padding: const EdgeInsets.symmetric(horizontal: 5),
              alignment: Alignment.centerLeft,
              child: Text(
                fourSquareData["venue"]["location"]["formattedAddress"]
                    .join('\n'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
                overflow: TextOverflow.fade,
              ),
            ),
            10.verticalSpace,
          ],
        ),
      ),
    );
  }
}
