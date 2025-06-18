import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

class DrawerCard extends StatefulWidget {
  final String text;
  final String image;
  final VoidCallback ontap;
  const DrawerCard(
      {super.key,
      required this.text,
      required this.image,
      required this.ontap});

  @override
  State<DrawerCard> createState() => _DrawerCardState();
}

class _DrawerCardState extends State<DrawerCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      height: 56.h,
      width: 303.w,
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: const GradientBoxBorder(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFCE00),
              Colors.black,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          width: 1,
        ),
      ),
      child: GestureDetector(
        onTap: widget.ontap,
        child: Container(
          margin: const EdgeInsets.only(left: 18),
          child: Row(
            children: [
              Image.asset(widget.image),
              12.horizontalSpace,
              Text(
                widget.text,
                style: urbanistFont(fontsize: 16, fontweight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
