import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomActivityCard extends StatelessWidget {
  final bool isverified;
  final String text;
  final bool isliked;
  final bool showrecommended;
  final dynamic serviceData;
  final void Function()? likeTap;

  const CustomActivityCard({
    super.key,
    this.isverified = false,
    this.text = 'Recommended',
    this.isliked = false,
    this.showrecommended = true,
    this.serviceData,
    this.likeTap,
  });

  @override
  Widget build(BuildContext context) {
    serviceData;
    return FittedBox(
      child: Container(
        width: 200,
        // margin: const EdgeInsets.all(5),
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
                  height: 100,
                  width: 1.sw,
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(12),
                    ),
                    //
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: serviceData["media"].isEmpty
                        ? Container()
                        : Image.network(
                            AppUrl.imageUrl + serviceData["media"][0]["file"],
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
                          ),
                  ),
                ),
                Positioned(
                  top: 15,
                  left: 15,
                  child: SizedBox(
                    width: 160,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              color: Colors.grey.withOpacity(0.4),
                              width: 1,
                            ),
                          ),
                          padding: const EdgeInsets.all(5),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 5,
                                backgroundColor:
                                    serviceData["status"] == "opened"
                                        ? Colors.amber
                                        : Colors.red,
                              ),
                              5.horizontalSpace,
                              Text(
                                serviceData["status"] == "opened"
                                    ? 'Open'
                                    : 'Closed',
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                        isliked
                            ? GestureDetector(
                                onTap: likeTap ?? () {},
                                child: Image.asset('assets/heart.png'))
                            : Container(),
                      ],
                    ),
                  ),
                ),
                if (serviceData["user"]["isSubscribed"])
                  Positioned(
                    bottom: 15,
                    left: 15,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF004CFF),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: const Text(
                        'Verified',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: showrecommended
                    ? MainAxisAlignment.spaceBetween
                    : MainAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      // const CircleAvatar(
                      //   radius: 15,
                      //   backgroundImage: AssetImage('assets/user2.png'),
                      // ),
                      Container(
                        width: 30.r,
                        height: 30.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: AppColors.kPrimary, width: 1),
                          boxShadow: const [
                            BoxShadow(
                                color: AppColors.kPrimaryShadowColor,
                                blurRadius: 5,
                                spreadRadius: 1)
                          ],
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(
                              AppUrl.imageUrl +
                                  serviceData["user"]["profileId"]
                                      ["profileImage"]["file"],
                            ),
                          ),
                        ),
                      ),

                      if (serviceData["user"]["isSubscribed"])
                        Positioned(
                          right: 0,
                          child: Image.asset(
                            'assets/tickicon.png',
                            scale: 0.8,
                          ),
                        ),
                    ],
                  ),
                  showrecommended ? 0.horizontalSpace : 10.horizontalSpace,
                  Container(
                    width: 55,
                    height: 40,
                    alignment: Alignment.center,
                    child: Text(
                      serviceData["user"]["profileId"]["bussinessName"] ??
                          "test",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                      overflow: TextOverflow.fade,
                    ),
                  ),
                  if (showrecommended)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        text,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 8,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Container(
              width: 1.sw,
              height: 30,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                '${serviceData["activity_type"].toString().capitalize} - ${serviceData["title"].toString().capitalize}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 75,
                    child: Text(
                      '\$${serviceData["budget"]}',
                      style: const TextStyle(
                        color: Colors.amber,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'Rating ${double.tryParse(serviceData["averageRating"].toString())}',
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 18,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
