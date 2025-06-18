import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectYourPreferencesAndVibes extends StatefulWidget {
  const SelectYourPreferencesAndVibes({super.key});

  @override
  State<SelectYourPreferencesAndVibes> createState() =>
      _SelectYourPreferencesAndVibesState();
}

class _SelectYourPreferencesAndVibesState
    extends State<SelectYourPreferencesAndVibes> {
  final List vibedata = [
    {'title': 'Foodie'},
    {'title': 'Intellectual'},
    {'title': 'Romantic'},
    {'title': 'Rugged Outdoors'},
    {'title': 'Theatre'},
    {'title': 'Here for the snow'},
    {'title': 'Gaming'},
    {'title': 'Shopping'},
    {'title': 'Entertainment'},
  ];
  List<String> selectVibeData = [];

  final List preferencesData = [
    {'title': 'SocialButterflies'},
    {'title': 'Foodies'},
    {'title': 'Adventures'},
    {'title': 'Cultural Explores'},
    {'title': 'Nature Lovers'},
    {'title': 'Homebodies'},
    {'title': 'Fitness Enthusiast'},
    {'title': 'Creative'},
    {'title': 'Romantic'},
    {'title': 'Intellectuals'},
  ];

  List<String> selectPreferencesData = [];

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Image.asset('assets/backbutton.png')),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Set Your Preferences',
                    style: urbanistFont(
                      color: const Color(0xffFFFFFF),
                      fontsize: 24,
                      fontweight: FontWeight.w700,
                    ),
                  ),
                  10.verticalSpace,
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
                  Wrap(
                    children: List.generate(
                      preferencesData.length,
                      (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (selectPreferencesData
                                  .contains(preferencesData[index]['title'])) {
                                selectPreferencesData
                                    .remove(preferencesData[index]['title']);
                              } else {
                                selectPreferencesData
                                    .add(preferencesData[index]['title']);
                              }
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            child: AppButton(
                              text: preferencesData[index]['title'],
                              minWidth: 0,
                              backgroundColor: selectPreferencesData
                                      .contains(preferencesData[index]['title'])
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
                    'Set Your Vibes',
                    style: urbanistFont(
                      color: const Color(0xffFFFFFF),
                      fontsize: 24,
                      fontweight: FontWeight.w700,
                    ),
                  ),
                  10.verticalSpace,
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
                // Get.to(() =>
                //     const FriendsGettogetherScreen(page: 'join a session'));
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
