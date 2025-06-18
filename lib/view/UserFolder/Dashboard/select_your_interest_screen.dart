import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/view/UserFolder/Dashboard/select_your_preferences_edit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectYourInterest extends StatefulWidget {
  const SelectYourInterest({super.key});

  @override
  State<SelectYourInterest> createState() => _SelectYourInterestState();
}

class _SelectYourInterestState extends State<SelectYourInterest> {
  final List vibedata = [
    {'title': 'Driving'},
    {'title': 'Hiking'},
    {'title': 'Cooking'},
    {'title': 'Reading'},
    {'title': 'Hiking'},
    {'title': 'Love'},
    {'title': 'Creativity'},
    {'title': 'Empathy'},
    {'title': 'Honestly'},
    {'title': 'Loyalty'},
    {'title': 'Aggresive'},
    {'title': 'Hope'},
    {'title': 'Purity'},
    {'title': 'Character'},
  ];

  List<String> selectVibeData = [];

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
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
                    'Select Your Interests',
                    style: urbanistFont(
                      color: const Color(0xffFFFFFF),
                      fontsize: 24,
                      fontweight: FontWeight.w700,
                    ),
                  ),
                  // 16.verticalSpace,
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
                                  : const Color(0xFF161616),
                              borderColor:
                                  const Color.fromARGB(255, 143, 123, 34),
                              verticalMargin: 6,
                              horizontalMargin: 0,
                            ),
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
          ),
          bottomNavigationBar: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SelectYourPrefenceEdit(),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 40),
              child: const AppButton(
                text: 'Next',
                backgroundColor: Color(0xffFFCE00),
                textColor: Colors.black,
                verticalMargin: 15,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
