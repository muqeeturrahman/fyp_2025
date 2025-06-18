import 'package:Fate/res/components/error_info.dart';
import 'package:Fate/utils/error_screens_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class EmptySessionWidget extends StatelessWidget {
  const EmptySessionWidget({
    super.key,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final String title;
  final String description;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: 0.8.sh,
      alignment: Alignment.center,
      child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        SvgPicture.string(
          height: 0.35.sh,
          ErrorAssetsSvg.noResultsIllistration,
        ),
        ErrorInfo(
          title: title,
          description: description,
          // button: you can pass your custom button,
          btnText: "Check again",
          press: onTap,
        ),
      ]),
    );
  }
}
