import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/add_card_custom_layout.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/sessionModule/add_payment_method_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddScreenCard extends StatefulWidget {
  const AddScreenCard({super.key});

  @override
  State<AddScreenCard> createState() => _AddScreenCardState();
}

class _AddScreenCardState extends State<AddScreenCard> {
  @override
  Widget build(BuildContext context) {
    return BgWidget2(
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
              'Add Card',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ),
          body: SizedBox(
            height: 1.sh,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: (context, index) {
                return const CustomPaymentCard();
              },
            ),
          ),
          bottomNavigationBar: Container(
            margin: const EdgeInsets.only(bottom: 15),
            child: AppButton(
              onPress: () {
                Get.to(() => const AddPaymentScreen());
              },
              text: 'Add payment method',
              backgroundColor: Colors.amber,
              textColor: AppColors.blackColor,
            ),
          ),
        ),
      ),
    );
  }
}
