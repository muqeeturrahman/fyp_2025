import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/custom_detail_screen_image.dart';
import 'package:Fate/res/components/custom_location.dart';
import 'package:Fate/res/components/description_custom_card.dart';
import 'package:Fate/res/components/review_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:Fate/utils/utils.dart';

class SessionDetailScreen extends StatefulWidget {
  const SessionDetailScreen({super.key});

  @override
  State<SessionDetailScreen> createState() => _SessionDetailScreenState();
}

class _SessionDetailScreenState extends State<SessionDetailScreen> {
  var startindex = 0;
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  final List<Review> reviews = [
    Review(
      reviewerName: 'Sarah Watson',
      rating: 4.8,
      reviewText:
          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
    ),
    Review(
      reviewerName: 'Sarah Watson',
      rating: 4.8,
      reviewText:
          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
    ),
    Review(
      reviewerName: 'Sarah Watson',
      rating: 4.8,
      reviewText:
          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
    ),
    Review(
      reviewerName: 'Sarah Watson',
      rating: 4.8,
      reviewText:
          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
    ),
    Review(
      reviewerName: 'Sarah Watson',
      rating: 4.8,
      reviewText:
          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
    ),
    Review(
      reviewerName: 'Sarah Watson',
      rating: 4.8,
      reviewText:
          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
    ),
  ];

  Future<void> _selectDate(
      BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        controller.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: Colors.transparent,
            leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Image.asset('assets/backbutton.png'),
            ),
            title: Text(
              'Details',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            actions: const [
              AppButton(
                text: 'Recommended',
                backgroundColor: Colors.amber,
                textColor: AppColors.blackColor,
                minWidth: 0,
                verticalMargin: 0,
                horizontalMargin: 5,
              )
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 20,
                            backgroundImage: AssetImage('assets/user1.png'),
                          ),
                          15.horizontalSpace,
                          Text(
                            'GenX Act',
                            style: urbanistFont(
                              fontsize: 16,
                              fontweight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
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
                            const CircleAvatar(
                              radius: 5,
                              backgroundColor: Colors.amber,
                            ),
                            5.horizontalSpace,
                            const Text(
                              'Open',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                10.verticalSpace,
                SizedBox(
                  height: 200,
                  width: 1.sw,
                  child: const CustomImage(),
                ),
                20.verticalSpace,
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Gaming Activity - Call Of Duty \nCompetition',
                        style: urbanistFont(
                            fontsize: 18, fontweight: FontWeight.w600),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Image.asset('assets/heart.png'),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextField(
                              controller: startTimeController,
                              readOnly: true,
                              style: urbanistFont(
                                  color: const Color(0xFFBDBDBD),
                                  fontweight: FontWeight.w400),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: const Color(0xFF161616),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    25.r,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    25.r,
                                  ),
                                ),
                                hintText: '2024-05-7',
                                hintStyle: urbanistFont(
                                    color: const Color(0xFFBDBDBD),
                                    fontweight: FontWeight.w400),
                                suffixIcon: GestureDetector(
                                  onTap: () =>
                                      _selectDate(context, startTimeController),
                                  child: const Icon(
                                    FontAwesomeIcons.calendar,
                                    color: Colors.white,
                                  ),
                                ),
                                border: const OutlineInputBorder(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextField(
                              onTap: () => Utils.selectTime(
                                context,
                                endTimeController,
                                previousTimeValidation: true,
                                initialEntryMode: TimePickerEntryMode.input,
                              ),
                              controller: endTimeController,
                              readOnly: true,
                              style: urbanistFont(
                                  color: const Color(0xFFBDBDBD),
                                  fontweight: FontWeight.w400),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: const Color(0xFF161616),
                                labelStyle: urbanistFont(
                                    color: const Color(0xFFBDBDBD),
                                    fontweight: FontWeight.w400),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    25.r,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    25.r,
                                  ),
                                ),
                                hintText: '10:0032',
                                hintStyle: urbanistFont(
                                    color: const Color(0xFFBDBDBD),
                                    fontweight: FontWeight.w400),
                                suffixIcon: GestureDetector(
                                  onTap: () => Utils.selectTime(
                                    context,
                                    endTimeController,
                                    previousTimeValidation: true,
                                    initialEntryMode: TimePickerEntryMode.input,
                                  ),
                                  child: const Icon(
                                    FontAwesomeIcons.clock,
                                    color: Colors.white,
                                  ), // Replace with your clock image asset path
                                ),
                                border: const OutlineInputBorder(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    AppButton(
                      onPress: () {
                        startindex = 0;
                        setState(() {});
                      },
                      text: 'Description',
                      textColor: startindex == 0 ? Colors.black : Colors.white,
                      backgroundColor: startindex == 0
                          ? Colors.amber
                          : const Color(0xFF161616),
                      minWidth: 110,
                      horizontalMargin: 15,
                      verticalMargin: 15,
                    ),
                    AppButton(
                      onPress: () {
                        startindex = 1;
                        setState(() {});
                      },
                      text: 'Reviews',
                      textColor: startindex == 1 ? Colors.black : Colors.white,
                      backgroundColor: startindex == 1
                          ? Colors.amber
                          : const Color(0xFF161616),
                      minWidth: 110,
                      horizontalMargin: 10,
                      verticalMargin: 15,
                    ),
                    AppButton(
                      onPress: () {
                        startindex = 2;
                        setState(() {});
                      },
                      text: 'Location',
                      textColor: startindex == 2 ? Colors.black : Colors.white,
                      backgroundColor: startindex == 2
                          ? Colors.amber
                          : const Color(0xFF161616),
                      minWidth: 110,
                      horizontalMargin: 5,
                      verticalMargin: 15,
                    ),
                  ],
                ),
                20.verticalSpace,
                startindex == 0
                    ? const DescriptionWidget()
                    : startindex == 1
                        ? ReviewsSection(
                            reviewCount: reviews.length,
                            reviews: reviews,
                          )
                        : const CustomLocation(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
