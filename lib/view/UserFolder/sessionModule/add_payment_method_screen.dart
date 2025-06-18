import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';

import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/your_booking_cancelled_dialog.dart';
import 'package:Fate/view/UserFolder/sessionModule/payment_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddPaymentScreen extends StatelessWidget {
  const AddPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BgWidget2(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            backgroundColor: AppColors.transparentcolor,
            centerTitle: true,
            leading: Builder(builder: (context) {
              return GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Image.asset(AssetsImages.backbutton));
            }),
            title: Text(
              'Add Payment Method',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ),
          body: Column(
            children: [
              AppInput(
                placeHolder: 'Credit Card',
                label: 'Card Type',
                verticalPadding: 10,
                postfixIcon: Image.asset('assets/dropdown.png'),
                backColor: AppColors.transparentcolor,
              ),
              const AppInput(
                placeHolder: 'Enter Name',
                label: 'Enter Name',
                verticalPadding: 10,
              ),
              const AppInput(
                placeHolder: '**********',
                label: 'Card Number',
                verticalPadding: 10,
              ),
              const Row(
                children: [
                  AppInput(
                    placeHolder: 'MM/YY',
                    label: 'Expiry',
                    inputWidth: 150,
                    verticalPadding: 10,
                  ),
                  AppInput(
                    placeHolder: 'CVC',
                    label: 'CVC',
                    inputWidth: 150,
                    verticalPadding: 10,
                  ),
                ],
              ),
              10.verticalSpace,
              AppButton(
                onPress: () {
                  showDialog(
                      barrierColor: Colors.black,
                      context: context,
                      builder: (BuildContext context) {
                        return YourBookingCancelled(
                          text1: 'Card Added',
                          text2: 'Your Card has been added',
                          textbutton: 'Go Back',
                          onpress: () {
                            Get.offAll(() => const PaymentScreen(page: '',));
                          },
                        );
                      });
                },
                text: 'Add Payment Method',
                textColor: AppColors.blackColor,
                backgroundColor: Colors.amber,
              )
            ],
          ),
        ),
      ),
    );
  }
}
