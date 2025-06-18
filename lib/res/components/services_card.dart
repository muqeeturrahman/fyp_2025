import 'package:Fate/models/login/vendor_model.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ServiceCard extends StatelessWidget {
  final String text;
  final bool isliked;
  final bool showrecommended;
  final dynamic data;
  final Vendor user;

  const ServiceCard({
    super.key,
    this.text = 'Recommended',
    this.isliked = false,
    this.showrecommended = true,
    required this.data,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: Container(
        width: 200,
        // margin: const EdgeInsets.all(10),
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
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: data["media"].isEmpty
                        ? Container()
                        : Image.network(
                            '${AppUrl.imageUrl}${data["media"][0]["file"]}',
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
                                    data["status"].toString() == "opened"
                                        ? Colors.amber
                                        : Colors.red,
                              ),
                              5.horizontalSpace,
                              Text(
                                data["status"].toString() == "opened"
                                    ? "Open"
                                    : data["status"].toString(),
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                        isliked ? Image.asset('assets/heart.png') : Container(),
                      ],
                    ),
                  ),
                ),
                if (user.isSubscribed ?? false)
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
                      user.profileId?.profileImage?.file == null
                          ? const CircleAvatar(
                              radius: 15,
                              backgroundImage: AssetImage('assets/user2.png'))
                          : CircleAvatar(
                              radius: 15,
                              backgroundImage: NetworkImage(
                                  '${AppUrl.imageUrl}${user.profileId?.profileImage?.file}'),
                            ),
                      if (user.isSubscribed ?? false)
                        Positioned(
                          right: 0,
                          child: Image.asset(
                            'assets/tickicon.png',
                            scale: 0.8,
                          ),
                        ),
                    ],
                  ),
                  10.horizontalSpace,
                  Text(
                    user.profileId?.bussinessName ?? "",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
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
              height: 45.h,
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  '${data["activity_type"].toString().capitalize} - ${data["title"].toString().capitalize}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                  overflow: TextOverflow.fade,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${data["budget"]}',
                    style: const TextStyle(
                      color: Colors.amber,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'Rating ${double.tryParse(data["averageRating"].toString()) ?? 0.0}',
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
