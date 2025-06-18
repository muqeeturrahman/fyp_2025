import 'dart:io';

import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomImagesBox extends StatefulWidget {
  final String path;
  final VoidCallback onRemove;
  final String? imageType;
  final Function()? onReload;

  const CustomImagesBox({
    super.key,
    required this.path,
    required this.onRemove,
    this.onReload,
    this.imageType = 'File',
  });

  @override
  State<CustomImagesBox> createState() => _CustomImagesBoxState();
}

class _CustomImagesBoxState extends State<CustomImagesBox> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Container(
            margin: const EdgeInsets.only(top: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.white,
                width: 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: widget.imageType! == 'File'
                  ? Image.file(
                      height: 100,
                      width: 80,
                      File(widget.path),
                      fit: BoxFit.cover,
                    )
                  : widget.imageType! == 'Http'
                      ? Image.network(
                          height: 100,
                          width: 80,
                          widget.path,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return NetworkImageProgressIndicator(
                              loadingProgress: loadingProgress,
                            );
                          },
                          errorBuilder: (context, exception, stackTrace) {
                            return NetworkImageExceptionWidget(
                              exceptionWidget: 0.2,
                              iconSize: 20,
                              showRetryText: false,
                              onPress: widget.onReload ?? () {},
                            );
                          },
                        )
                      : Image.asset(
                          height: 100,
                          width: 80,
                          widget.path,
                          fit: BoxFit.cover,
                        ),
            ),
          ),
        ),
        Positioned(
          right: 5,
          top: 0,
          child: GestureDetector(
            onTap: widget.onRemove,
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.whiteColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                FontAwesomeIcons.xmark,
                size: 15,
                color: AppColors.blackColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
