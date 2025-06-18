import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/VendorFolder/AdMobileOfVendor/ad_overview_screen_vendor.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/home_custom_card.dart';
import 'package:Fate/res/components/your_booking_cancelled_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AdsRuninngScreen extends StatefulWidget {
  const AdsRuninngScreen({super.key});

  @override
  State<AdsRuninngScreen> createState() => _AdsRuninngScreenState();
}

class _AdsRuninngScreenState extends State<AdsRuninngScreen> {
  var startindex = 0;
  @override
  Widget build(BuildContext context) {
    return BgWidget2(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Ads Management',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
            backgroundColor: AppColors.transparentcolor,
            leading: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Image.asset(AssetsImages.backbutton)),
          ),
          body: Container(
            margin: const EdgeInsets.only(top: 20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      AppButton(
                        onPress: () {
                          startindex = 0;
                          setState(() {});
                        },
                        text: 'On Going',
                        textColor:
                            startindex == 0 ? Colors.black : Colors.white,
                        backgroundColor: startindex == 0
                            ? Colors.amber
                            : const Color(0xFF161616),
                        minWidth: 110,
                        horizontalMargin: 15,
                        verticalMargin: 12,
                      ),
                      AppButton(
                        onPress: () {
                          startindex = 1;
                          setState(() {});
                        },
                        text: 'Approved',
                        textColor:
                            startindex == 1 ? Colors.black : Colors.white,
                        backgroundColor: startindex == 1
                            ? Colors.amber
                            : const Color(0xFF161616),
                        minWidth: 110,
                        horizontalMargin: 10,
                        verticalMargin: 12,
                      ),
                      AppButton(
                        onPress: () {
                          startindex = 2;
                          setState(() {});
                        },
                        text: 'Denied',
                        textColor:
                            startindex == 2 ? Colors.black : Colors.white,
                        backgroundColor: startindex == 2
                            ? Colors.amber
                            : const Color(0xFF161616),
                        minWidth: 110,
                        horizontalMargin: 5,
                        verticalMargin: 12,
                      ),
                    ],
                  ),
                  if (startindex == 0)
                    SizedBox(
                      height: 1.sh,
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 4,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Get.to(() => const AdOngoingScreen());
                            },
                            child: const AvtivityCard(
                              isverified: false,
                              showrecommended: false,
                            ),
                          );
                        },
                      ),
                    ),
                  if (startindex == 1)
                    SizedBox(
                      height: 1.sh,
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 4,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              showDialog(
                                  barrierColor: AppColors.blackColor,
                                  context: context,
                                  builder: (BuildContext context) {
                                    return YourBookingCancelled(
                                      text1: 'Ad Campaign Approved',
                                      text2:
                                          'Your Ad Campaign has been Approved \nby Admin',
                                      textbutton: 'Continue',
                                      onpress: () {
                                        Get.close(1);
                                      },
                                    );
                                  });
                            },
                            child: const AvtivityCard(
                              isverified: false,
                              showrecommended: false,
                            ),
                          );
                        },
                      ),
                    ),
                  if (startindex == 2)
                    Container(
                      color: Colors.red,
                      padding: EdgeInsets.all(10.r),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 8,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              showDialog(
                                  barrierColor: AppColors.blackColor,
                                  context: context,
                                  builder: (BuildContext context) {
                                    return YourBookingCancelled(
                                      text1: 'Ad Campaign Denied',
                                      text2:
                                          'Your Ad Campaign has been Denied \nby Admin',
                                      textbutton: 'Continue',
                                      onpress: () {
                                        Get.close(1);
                                      },
                                    );
                                  });
                            },
                            child: const AvtivityCard(
                              isverified: false,
                              showrecommended: false,
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AvtivityCard extends StatelessWidget {
  final bool isverified;
  final String text;
  final bool isliked;
  final bool showrecommended;

  const AvtivityCard({
    super.key,
    this.isverified = false,
    this.text = 'Recommended',
    this.isliked = false,
    this.showrecommended = true,
  });

  @override
  Widget build(BuildContext context) {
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
                    child: Image.asset(
                      "assets/cardpic.png",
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
                                  radius: 5, backgroundColor: Colors.amber),
                              5.horizontalSpace,
                              Text(
                                'Open',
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
                                onTap: () {},
                                child: Image.asset('assets/heart.png'))
                            : Container(),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 15,
                  left: 15,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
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
                            image: AssetImage(
                              "assets/user1.png",
                            ),
                          ),
                        ),
                      ),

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
                      "Timber",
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
                'Music - Concert',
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
                      '\$900',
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
                        'Rating 4.8',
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
