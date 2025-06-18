import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BgWidget2 extends StatelessWidget {
  const BgWidget2({
    super.key,
    this.url = 'assets/newbackground.png',
    required this.children,
  });

  final String? url;
  final Widget children;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1.sh,
      width: 1.sw,
      padding: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: Colors.black,
        image: DecorationImage(
          image: AssetImage(
            url!,
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: children,
    );
  }
}
