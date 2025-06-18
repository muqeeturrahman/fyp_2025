import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/sessionModule/select_your_preferences_and_vibes.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ChooseLocationSAndScreen extends StatefulWidget {
  const ChooseLocationSAndScreen({super.key});

  @override
  State<ChooseLocationSAndScreen> createState() =>
      _ChooseLocationSAndScreenState();
}

class _ChooseLocationSAndScreenState extends State<ChooseLocationSAndScreen> {
  final List chooseLocation = [
    {'title': 'Indoor'},
    {'title': 'Outdoor'},
  ];
  String selectLocation = '';

  final List vibedata = [
    {'title': 'Driving'},
    {'title': 'Hiking'},
    {'title': 'Cooking'},
    {'title': 'Reading'},
    {'title': 'Creativity'},
    {'title': 'Empathy'},
    {'title': 'Loyalty'},
    {'title': 'Aggressive'},
    {'title': 'Hope'},
  ];
  List<String> selectVibeData = [];
  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            backgroundColor: AppColors.transparentcolor,
            leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset(AssetsImages.backbutton),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Choose Your Location',
                    style: urbanistFont(
                      color: const Color(0xffFFFFFF),
                      fontsize: 24,
                      fontweight: FontWeight.w700,
                    ),
                  ),
                  16.verticalSpace,
                  Text(
                    'Set your vibes to get tailored recommendations',
                    style: urbanistFont(
                      color: const Color(0xffFFFFFF),
                      fontsize: 12,
                      fontweight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  24.verticalSpace,
                  SizedBox(
                    height: 35,
                    child: ListView.builder(
                      itemCount: chooseLocation.length,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectLocation = chooseLocation[index]['title'];
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            child: AppButton(
                              text: chooseLocation[index]['title'],
                              minWidth: 100,
                              backgroundColor: selectLocation ==
                                      chooseLocation[index]['title']
                                  ? Colors.amber
                                  : Colors.transparent,
                              borderColor:
                                  const Color.fromARGB(255, 143, 123, 34),
                              verticalMargin: 6,
                              horizontalMargin: 0,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  32.verticalSpace,
                  Text(
                    'Select Your Interest',
                    style: urbanistFont(
                      color: const Color(0xffFFFFFF),
                      fontsize: 24,
                      fontweight: FontWeight.w700,
                    ),
                  ),
                  16.verticalSpace,
                  Text(
                    'Select your likes to match with users who have similar interests',
                    style: urbanistFont(
                      color: const Color(0xffFFFFFF),
                      fontsize: 12,
                      fontweight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  24.verticalSpace,
                  Wrap(
                    children: List.generate(
                      vibedata.length,
                      (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (selectVibeData
                                  .contains(vibedata[index]['title'])) {
                                selectVibeData.remove(vibedata[index]['title']);
                              } else {
                                selectVibeData.add(vibedata[index]['title']);
                              }
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            child: AppButton(
                              text: vibedata[index]['title'],
                              minWidth: 0,
                              backgroundColor: selectVibeData
                                      .contains(vibedata[index]['title'])
                                  ? Colors.amber
                                  : Colors.transparent,
                              borderColor:
                                  const Color.fromARGB(255, 143, 123, 34),
                              verticalMargin: 6,
                              horizontalMargin: 0,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Container(
            margin: const EdgeInsets.only(bottom: 25),
            child: AppButton(
              onPress: () {
                Get.to(() => const SelectYourPreferencesAndVibes());
              },
              text: 'Next',
              backgroundColor: Colors.amber,
              textColor: AppColors.blackColor,
            ),
          ),
        ),
      ),
    );
  }
}
