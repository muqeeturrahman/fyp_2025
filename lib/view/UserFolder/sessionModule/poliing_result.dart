import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/custom_polling_result.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PollingResultScreen extends StatefulWidget {
  const PollingResultScreen({super.key});

  @override
  State<PollingResultScreen> createState() => _PollingResultScreenState();
}

class _PollingResultScreenState extends State<PollingResultScreen> {
  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.transparentcolor,
            leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset(AssetsImages.backbutton),
            ),
            title: Text(
              'Polling Result',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: const Column(
            children: [
              CustomPollingResult(
                value: 0.8,
                percentage: "80%",
              ),
              CustomPollingResult(
                percentage: '60%',
                value: 0.6,
              ),
              CustomPollingResult(
                percentage: '45%',
                value: 0.45,
              ),
              CustomPollingResult(
                percentage: '15%',
                value: 0.15,
              ),
            ],
          ),
          bottomNavigationBar: Container(
            margin: const EdgeInsets.only(bottom: 25),
            child: AppButton(
              onPress: () {
                Get.back();
              },
              text: 'Continue',
              textColor: AppColors.blackColor,
              backgroundColor: Colors.amber,
            ),
          ),
        ),
      ),
    );
  }
}
