import 'package:flutter/material.dart';
import 'package:portfolio/utils/constants.dart';

class HeroScreen extends StatelessWidget {
  const HeroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width / 2.2,
                height: MediaQuery.of(context).size.height,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Hey",
                          style: TextStyle(
                            color: AppTheme.appTextColor(context),
                            fontSize: 45,
                            fontFamily: "bold",
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Container(
                          height: 2,
                          width: MediaQuery.of(context).size.width / 3,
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
                        fontSize: 50,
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
                        fontSize: 45,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 50),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width / 7,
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
                          width: MediaQuery.of(context).size.width / 7,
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
              ),
              SizedBox(
                child: Image.asset(
                  "assets/images/hero-image.png",
                  width: 580,
                  height: 420,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
