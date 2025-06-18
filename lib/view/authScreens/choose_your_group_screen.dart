import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/shimmer_placeholders/vibes_shimmer_widget.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/sessionModule/create_session_screen.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/viewModels/controller/prefence_controller/prefence_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ChooseYourGroupScreen extends StatefulWidget {
  final String from;
  const ChooseYourGroupScreen({super.key, required this.from});

  @override
  State<ChooseYourGroupScreen> createState() => _ChooseYourGroupScreenState();
}

class _ChooseYourGroupScreenState extends State<ChooseYourGroupScreen> {
  final prefenceController = Get.put(PrefenceController());
  final userController = Get.put(UserController());

  @override
  void initState() {
    super.initState();
    prefenceController.initializeState(widget.from);
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: Obx(() {
              return prefenceController.index.value == 0
                  ? widget.from == AppKeys.createSessionKey
                      ? GestureDetector(
                          onTap: () {
                            Get.delete<PrefenceController>();
                            Get.close(1);
                          },
                          child: Image.asset('assets/backbutton.png'),
                        )
                      : Container()
                  : GestureDetector(
                      onTap: () {
                        prefenceController.goBackPreviousIndex();
                      },
                      child: Image.asset('assets/backbutton.png'),
                    );
            }),
          ),
          body: SingleChildScrollView(
            child: Obx(() {
              if (prefenceController.index.value == 0) {
                return Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Choose Your Group Size',
                        style: urbanistFont(
                          color: const Color(0xffFFFFFF),
                          fontsize: 24,
                          fontweight: FontWeight.w700,
                        ),
                      ),
                      16.verticalSpace,
                      Text(
                        'Select the participants',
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
                          itemCount: prefenceController.groupSizeData.length,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () => prefenceController.setGroupSizeData(
                                  index, context),
                              child: Obx(() {
                                return Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: AppButton(
                                    text: prefenceController
                                        .groupSizeData[index]['title'],
                                    minWidth: 100,
                                    backgroundColor: prefenceController
                                                .groupSizeSelectedTab.value ==
                                            prefenceController
                                                .groupSizeData[index]['title']
                                        ? Colors.amber
                                        : Colors.transparent,
                                    borderColor:
                                        const Color.fromARGB(255, 143, 123, 34),
                                    verticalMargin: 6,
                                    horizontalMargin: 0,
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                      ),
                      34.verticalSpace,
                      Text(
                        'Preferred Distance',
                        style: urbanistFont(
                          color: const Color(0xffFFFFFF),
                          fontsize: 24,
                          fontweight: FontWeight.w700,
                        ),
                      ),
                      16.verticalSpace,
                      Text(
                        'Set your Preferred distance in miles',
                        style: urbanistFont(
                          color: const Color(0xffFFFFFF),
                          fontsize: 12,
                          fontweight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          14.verticalSpace,
                          SizedBox(
                            height: 15,
                            child: Slider(
                              secondaryTrackValue: 20,
                              secondaryActiveColor: Colors.amber,
                              inactiveColor: Colors.white,
                              thumbColor: Colors.amber,
                              activeColor: Colors.white,
                              value: prefenceController.distanceValue.value,
                              max: 100,
                              divisions: 20,
                              label: prefenceController.distanceValue
                                  .round()
                                  .toString(),
                              onChanged: (double value) {
                                prefenceController.distanceValue.value = value;
                              },
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '0 M',
                                  style: TextStyle(color: Colors.white),
                                ),
                                Text(
                                  '100 M',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      34.verticalSpace,
                      Text(
                        'Choose Your Time',
                        style: urbanistFont(
                          color: const Color(0xffFFFFFF),
                          fontsize: 24,
                          fontweight: FontWeight.w700,
                        ),
                      ),
                      16.verticalSpace,
                      Text(
                        'Are you an Early Bird? Or A Night Owl?',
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
                          itemCount: prefenceController.chooseTime.length,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                prefenceController.selectChooseTime.value =
                                    prefenceController.chooseTime[index]
                                        ['title'];
                              },
                              child: Obx(() {
                                return Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: AppButton(
                                    text: prefenceController.chooseTime[index]
                                        ['title'],
                                    minWidth: 100,
                                    backgroundColor: prefenceController
                                                .selectChooseTime.value ==
                                            prefenceController.chooseTime[index]
                                                ['title']
                                        ? Colors.amber
                                        : Colors.transparent,
                                    borderColor:
                                        const Color.fromARGB(255, 143, 123, 34),
                                    verticalMargin: 6,
                                    horizontalMargin: 0,
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                      ),
                      34.verticalSpace,
                      Text(
                        'Choose Your Setting',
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
                          itemCount: prefenceController.chooseLocation.length,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                prefenceController.selectLocation.value =
                                    prefenceController.chooseLocation[index]
                                        ['title'];
                              },
                              child: Obx(() {
                                return Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  child: AppButton(
                                    text: prefenceController
                                        .chooseLocation[index]['title'],
                                    minWidth: 100,
                                    backgroundColor: prefenceController
                                                .selectLocation.value ==
                                            prefenceController
                                                .chooseLocation[index]['title']
                                        ? Colors.amber
                                        : Colors.transparent,
                                    borderColor:
                                        const Color.fromARGB(255, 143, 123, 34),
                                    verticalMargin: 6,
                                    horizontalMargin: 0,
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              } else if (prefenceController.index.value == 1) {
                return Padding(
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
                      Obx(() {
                        return !prefenceController.loadingVibesAndPre.value
                            ? Wrap(
                                children: List.generate(
                                  prefenceController.vibedata.length,
                                  (index) {
                                    return GestureDetector(
                                      onTap: () {
                                        prefenceController
                                            .selectVibeToggle(index);
                                      },
                                      child: Container(
                                        margin:
                                            const EdgeInsets.only(right: 10),
                                        child: AppButton(
                                          text: prefenceController
                                              .vibedata[index]['vibesName']
                                              .toString()
                                              .capitalize!,
                                          minWidth: 0,
                                          backgroundColor: prefenceController
                                                  .selectVibeData
                                                  .contains(prefenceController
                                                      .vibedata[index]['_id'])
                                              ? Colors.amber
                                              : Colors.transparent,
                                          borderColor: const Color.fromARGB(
                                              255, 143, 123, 34),
                                          verticalMargin: 6,
                                          horizontalMargin: 0,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              )
                            : VibesShimmerWidget(
                                chipCount: 12,
                              );
                      })
                    ],
                  ),
                );
              } else {
                return Padding(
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
                      Obx(() {
                        return !prefenceController.loadingVibesAndPre.value
                            ? Wrap(
                                children: List.generate(
                                  prefenceController.preferencesData.length,
                                  (index) {
                                    return GestureDetector(
                                      onTap: () {
                                        prefenceController
                                            .selectPreferenceToggle(index);
                                      },
                                      child: Container(
                                        margin:
                                            const EdgeInsets.only(right: 10),
                                        child: AppButton(
                                          text: prefenceController
                                              .preferencesData[index]
                                                  ['prefenceName']
                                              .toString()
                                              .capitalize!,
                                          minWidth: 0,
                                          backgroundColor: prefenceController
                                                  .selectPreferencesData
                                                  .contains(prefenceController
                                                          .preferencesData[
                                                      index]['_id'])
                                              ? Colors.amber
                                              : Colors.transparent,
                                          borderColor: const Color.fromARGB(
                                              255, 143, 123, 34),
                                          verticalMargin: 6,
                                          horizontalMargin: 0,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              )
                            : VibesShimmerWidget(
                                chipCount: 12,
                              );
                      })
                    ],
                  ),
                );
              }
            }),
          ),
          bottomNavigationBar: Obx(() {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  widget.from == AppKeys.createSessionKey ||
                          widget.from == AppKeys.joinSessionKey
                      ? const SizedBox.shrink()
                      : Expanded(
                          child: AppButton(
                            onPress: () {
                              if (!prefenceController.loading.value) {
                                prefenceController.index.value = 0;
                                Get.delete<PrefenceController>();
                                Get.to(() => const Nav());
                              }
                            },
                            text: "Skip",
                            backgroundColor: Colors.transparent,
                            textColor: Colors.white,
                            borderColor: Colors.white,
                            minWidth: 150,
                            horizontalMargin: 0,
                            verticalMargin: 20,
                          ),
                        ),
                  widget.from == AppKeys.createSessionKey
                      ? 0.horizontalSpace
                      : 10.horizontalSpace,
                  Expanded(
                    child: AppButton(
                      onPress: () {
                        if (widget.from == AppKeys.createSessionKey) {
                          if (prefenceController.goToSessionNextIndex(
                              prefenceController.index.value)) {
                            Get.to(() => CreateSessionScreen(
                                prefenceController: prefenceController));
                          }
                        } else if (widget.from == AppKeys.joinSessionKey) {
                          if (prefenceController.goToSessionNextIndex(
                              prefenceController.index.value)) {
                            // set preferences and join session
                            prefenceController.joinSessionController
                                .setPreferenceAndJoinSession(
                                    prefenceController.getPreferencesData());
                          }
                        } else {
                          if (widget.from == AppKeys.setMoodKey) {
                            if (prefenceController.index.value == 1) {
                              prefenceController.setMood();
                            } else {
                              prefenceController.goToNextIndex();
                            }
                          } else {
                            if (prefenceController.index.value == 2) {
                              prefenceController.setMood();
                            } else {
                              prefenceController.goToNextIndex();
                            }
                          }
                        }
                      },
                      text: "Next",
                      backgroundColor: Colors.amber,
                      textColor: Colors.black,
                      minWidth: 150,
                      horizontalMargin: 0,
                      verticalMargin: 20,
                      buttonLoader: widget.from == AppKeys.joinSessionKey
                          ? prefenceController
                              .joinSessionController.loading.value
                          : prefenceController.loading.value,
                    ),
                  )
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
