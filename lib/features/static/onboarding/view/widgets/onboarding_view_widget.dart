import 'package:flutter/material.dart';

import '../../../../../utils/comman/my_text.dart';

class OnboradingView extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  const OnboradingView(
      {super.key,
      required this.image,
      required this.title,
      required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: height * 0.03,
            horizontal: width * 0.045,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: height * 0.12),
              SizedBox(
                width: width,
                height: height * 0.4,
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                ),
              ),
              MyTextSansPro(
                text: title,
                fontSize: width * 0.09,
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: height * 0.01),
              MyTextPoppines(
                text: subtitle,
                fontSize: width * 0.035,
                color: Colors.black.withValues(alpha: 0.4),
                textAlign: TextAlign.center,
                maxLines: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
