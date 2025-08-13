import 'package:flutter/material.dart';
import 'package:portfolio/utils/constants.dart';

class HeroScreen extends StatelessWidget {
  const HeroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      // decoration: BoxDecoration(color: Colors.amber),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Hey",
                style: TextStyle(
                  color: AppTheme.appTextColor(context),
                  fontSize: 25,
                  fontFamily: "bold",
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 20),
              Container(
                height: 2,
                width: MediaQuery.of(context).size.width / 1.5,
                color: AppTheme.appTextColor(context),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            "I AM GAURAV SHARMA",
            style: TextStyle(
              color: appPurpleColor,
              fontFamily: "bold",
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Full Stack Developer",
            style: TextStyle(
              color: AppTheme.appTextColor(context),
              letterSpacing: 5,
              fontFamily: "bold",
              fontSize: 25,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 50),
          Image.asset("assets/images/hero-image.png", width: 480, height: 320),
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: MediaQuery.of(context).size.width / 3,
                height: 60,
                decoration: BoxDecoration(
                  // color: appWidgetColor,
                  gradient: appGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    "HIRE ME",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontFamily: "bold",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width / 3,
                height: 60,
                decoration: BoxDecoration(
                  // color: appWidgetColor,
                  gradient: appGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    "GET CV",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontFamily: "bold",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
