import 'package:Fate/res/colors/app_colors.dart';
import 'package:flutter/material.dart';

class NetworkImageProgressIndicator extends StatelessWidget {
  final dynamic loadingProgress;
  const NetworkImageProgressIndicator({
    super.key,
    required this.loadingProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: AppColors.kPrimary,
        value: loadingProgress.expectedTotalBytes != null
            ? loadingProgress.cumulativeBytesLoaded /
                loadingProgress.expectedTotalBytes!
            : null,
      ),
    );
  }
}
