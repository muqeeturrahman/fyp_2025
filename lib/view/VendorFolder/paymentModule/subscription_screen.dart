import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/sessionModule/payment_screen.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int selectedIndex = -1;

  void onCardSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
    Get.to(() => const PaymentScreen(
          page: 'Subscriptionscreen',
        )); // Replace with your destination screen
  }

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
              'Subscription',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: Container(
            margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset(AssetsImages.lampsubscription),
                    17.horizontalSpace,
                    Text(
                      'Buy our subscription to get \n more features',
                      style: urbanistFont(
                        fontsize: 16,
                        fontweight: FontWeight.w500,
                        color: Colors.amber,
                      ),
                    ),
                  ],
                ),
                9.verticalSpace,
                Text(
                  'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industrys standard. Lorem Ipsum has been the industrys',
                  style:
                      urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
                ),
                30.verticalSpace,
                SubscriptionCard(
                  index: 0,
                  title: '\$15/Month',
                  subtitle: 'Verified Vendor',
                  description:
                      'Lorem Ipsum is simply dummy text of the printing \nand typesetting industry. Lorem Ipsum has',
                  isSelected: true,
                  onSelected: onCardSelected,
                ),
                20.verticalSpace,
                SubscriptionCard(
                  index: 1,
                  title: 'Buy Spotlight',
                  subtitle: 'Add-On',
                  description:
                      'Lorem Ipsum is simply dummy text of the printing \nand typesetting industry. Lorem Ipsum has',
                  isSelected: false,
                  onSelected: onCardSelected,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SubscriptionCard extends StatefulWidget {
  final int index;
  final String title;
  final String subtitle;
  final String description;
  final bool isSelected;
  final ValueChanged<int> onSelected;

  const SubscriptionCard({
    required this.index,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.isSelected,
    required this.onSelected,
    super.key,
  });

  @override
  State<SubscriptionCard> createState() => _SubscriptionCardState();
}

class _SubscriptionCardState extends State<SubscriptionCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.index == 0 ? () {} : widget.onSelected(widget.index);
      },
      child: Container(
        width: 333.w,
        height: 140.h,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: urbanistFont(
                      fontsize: 16,
                      fontweight: FontWeight.w600,
                      color: Colors.amber),
                ),
                Text(
                  widget.subtitle,
                  style: urbanistFont(
                      fontsize: 14,
                      fontweight: FontWeight.w500,
                      color: Colors.white),
                ),
                8.verticalSpace,
                Text(
                  widget.description,
                  style: urbanistFont(
                      fontsize: 12,
                      fontweight: FontWeight.w400,
                      color: Colors.white),
                ),
              ],
            ),
            Container(
              width: 12.w,
              height: 12.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.isSelected ? Colors.amber : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
