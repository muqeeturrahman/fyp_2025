import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectYourPrefenceEdit extends StatefulWidget {
  const SelectYourPrefenceEdit({super.key});

  @override
  State<SelectYourPrefenceEdit> createState() => _SelectYourPrefenceEditState();
}

class _SelectYourPrefenceEditState extends State<SelectYourPrefenceEdit> {
  final List prefenceData = [
    {'title': 'Social BUtterflies'},
    {'title': 'Foodies'},
    {'title': 'Adventure'},
    {'title': 'Cultural Exploers'},
    {'title': 'Nature Lovers'},
    {'title': 'Homebodies'},
    {'title': 'Fitness Enthusiast'},
    {'title': 'Creatives'},
    {'title': 'Romantic'},
    {'title': 'Intellectual'},
  ];

  List<String> selectPrefenceData = [];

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
                    'Select Your Preferences',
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
                      prefenceData.length,
                      (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (selectPrefenceData
                                  .contains(prefenceData[index]['title'])) {
                                selectPrefenceData
                                    .remove(prefenceData[index]['title']);
                              } else {
                                selectPrefenceData
                                    .add(prefenceData[index]['title']);
                              }
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            child: AppButton(
                              text: prefenceData[index]['title'],
                              minWidth: 0,
                              backgroundColor: selectPrefenceData
                                      .contains(prefenceData[index]['title'])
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
            onTap: () {},
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 40),
              child: const AppButton(
                text: 'Update',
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
