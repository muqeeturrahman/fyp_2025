import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';

class DescriptionWidget extends StatelessWidget {
  final String? description;
  const DescriptionWidget({super.key, this.description});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: description != null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      description.toString(),
                      style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
                    style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
      ),
    );
  }
}
