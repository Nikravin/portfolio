import 'package:flutter/material.dart';

class TechstackSliderDesktop extends StatelessWidget {
  final String image;
  const TechstackSliderDesktop({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 80,
      color: Colors.amber,
      child: Center(child: Image.asset(image, height: 60, width: 60,)),
    );
  }
}
