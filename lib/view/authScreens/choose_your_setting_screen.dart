import 'package:Fate/view/authScreens/set_your_vibe_screen.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/row_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChooseYourSettingScreen extends StatefulWidget {
  const ChooseYourSettingScreen({super.key});

  @override
  State<ChooseYourSettingScreen> createState() =>
      _ChooseYourSettingScreenState();
}

class _ChooseYourSettingScreenState extends State<ChooseYourSettingScreen> {
  final List chooseLocation = [
    {'title': 'Indoor'},
    {'title': 'Outdoor'},
  ];

  String selectLocation = '';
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
                    'Choose Your Settings',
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
                ],
              ),
            ),
          ),
          bottomNavigationBar: RowButton(
            ontap1: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SetYourVibeScreen(),
                ),
              );
            },
            ontap2: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SetYourVibeScreen(),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
