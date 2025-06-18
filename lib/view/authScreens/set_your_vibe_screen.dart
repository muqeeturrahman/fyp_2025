import 'package:Fate/view/authScreens/set_your_prefence.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/row_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SetYourVibeScreen extends StatefulWidget {
  const SetYourVibeScreen({super.key});

  @override
  State<SetYourVibeScreen> createState() => _SetYourVibeScreenState();
}

class _SetYourVibeScreenState extends State<SetYourVibeScreen> {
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
                    'Set Your Vibes',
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
                  )
                ],
              ),
            ),
          ),
          bottomNavigationBar: RowButton(
            ontap1: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SetYourPreferences(),
                ),
              );
            },
            ontap2: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SetYourPreferences(),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
