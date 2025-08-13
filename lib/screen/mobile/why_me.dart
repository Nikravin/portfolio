import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:portfolio/model/whyme.dart';
import 'package:portfolio/utils/constants.dart';
import 'package:portfolio/widget/why_card.dart';

class WhyMe extends StatelessWidget {
  const WhyMe({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 50),
          Text(
            "WHY WORK WITH ME",
            style: TextStyle(
              fontSize: 30,
              color: AppTheme.appTextColor(context),
              fontFamily: "bold",
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 30),
          CarouselSlider(
            items: whyWorkWithMe
                .map(
                  (items) =>
                      WhyCard(myIcon: items["icon"], title: items["title"], subtitle: items["subtitle"],),
                )
                .toList(),
            options: CarouselOptions(
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 3),
              autoPlayAnimationDuration: Duration(milliseconds: 800),
              enlargeCenterPage: true,
              aspectRatio: 16 / 9,
              viewportFraction: 1,
            ),
          ),
          const SizedBox(height: 50), 
        ],
      ),
    );
  }
}
