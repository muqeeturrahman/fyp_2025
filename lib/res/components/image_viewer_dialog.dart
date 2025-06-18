import 'package:flutter/material.dart';
import 'package:get/get.dart'; // If you're using GetX for navigation

class ImageViewerDialog extends StatelessWidget {
  final String imageUrl;

  const ImageViewerDialog({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      alignment: Alignment.center,
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          color: Colors.black54,
          child: InteractiveViewer(
            panAxis: PanAxis.aligned,
            minScale: 0.3,
            maxScale: 4.0,
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
            ),
          ),
        ),
        Positioned(
          top: 30,
          right: 10,
          child: GestureDetector(
            onTap: () {
              Get.close(1); // Closes the dialog
            },
            child: Icon(
              Icons.cancel,
              color: Colors.white,
              size: 35,
              shadows: [
                Shadow(
                  blurRadius: 20,
                  color: Colors.black54,
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
