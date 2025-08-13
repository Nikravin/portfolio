import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:portfolio/utils/constants.dart';

class AboutMe extends StatelessWidget {
  const AboutMe({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      "assets/images/about-us.png",
                      width: 680,
                      height: 520,
                    ),
                    Row(
                      children: [
                        Column(
                          children: [
                            Text(
                              "GAURAV SHARMA",
                              style: TextStyle(
                                color: AppTheme.appTextColor(context),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Iconsax.location5,
                                  color: appPurpleColor,
                                  size: 20,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  "DELHI, INDIA",
                                  style: TextStyle(
                                    color: AppTheme.appTextColor(context),
                                    letterSpacing: 1,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width / 2.5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "LET ME INTRODUCE MYSELF",
                      style: TextStyle(
                        fontSize: 35,
                        color: AppTheme.appTextColor(context),
                        fontFamily: "bold",
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "I’m an enthusiastic and fast-learning Flutter developer with a strong passion for building beautiful, high-performance mobile applications. While I’m at the start of my professional journey, I bring a solid foundation in Flutter, Dart, and Python — and a proven ability to quickly turn ideas into working prototypes and polished apps.\n\nIn addition to mobile development, I have hands-on experience using Python for backend scripting, automation tasks, and creating lightweight APIs. I take pride in writing clean, maintainable code and am always exploring new tools, technologies, and best practices to improve my skills.\n\nWhat sets me apart is my strong work ethic, eagerness to learn, and a mindset focused on solving real-world problems. I may be early in my career, but I’m fully committed to delivering high-quality results, growing with your team, and making a meaningful contribution from day one.",
                      style: TextStyle(
                        fontSize: 18,
                        color: appSubHeadingColorLight,
                        fontFamily: "bold",
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
