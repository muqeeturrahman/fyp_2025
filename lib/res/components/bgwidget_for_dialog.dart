import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BgwidgetDialog extends StatelessWidget {
  const BgwidgetDialog({
    super.key,
    this.url = 'assets/bgfordialogpaymnert.png',
    required this.children,
  });

  final String? url;
  final Widget children;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1.sh,
      width: 1.sw,
      decoration: BoxDecoration(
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
