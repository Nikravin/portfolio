import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:portfolio/model/whyme.dart';
import 'package:portfolio/utils/constants.dart';
import 'package:portfolio/widget/why_card.dart';
import 'package:portfolio/widget/why_card_desktop.dart';

class WhyMe extends StatelessWidget {
  const WhyMe({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 3,
      // height: MediaQuery.of(context).sizse.height / 1.6,
      // color: Colors.amber,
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

          // WhyCardDesktop(
          //   myIcon: whyWorkWithMe[0]["icon"],
          //   title: whyWorkWithMe[0]["title"],
          //   subtitle: whyWorkWithMe[0]["subtitle"],
          // ),
          Row(
            children: [
              ...List.generate(
                whyWorkWithMe.length,
                (index) => WhyCardDesktop(
                  title: whyWorkWithMe[index]["title"],
                  subtitle: whyWorkWithMe[index]["subtitle"],
                  myIcon: whyWorkWithMe[index]["icon"],
                ),
              ),
            ],
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
