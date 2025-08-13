import 'package:flutter/material.dart';
import 'package:portfolio/model/tech_stack_model.dart';
import 'package:portfolio/utils/constants.dart';

class TechStack extends StatelessWidget {
  const TechStack({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 50),

          Text(
            "TECH STACK",
            style: TextStyle(
              fontSize: 30,
              color: AppTheme.appTextColor(context),
              fontFamily: "bold",
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(
            techStackList.length,
            (index) => SizedBox(
              width: MediaQuery.of(context).size.width,
              // color: Colors.amber,
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        techStackList[index]['icon'],
                        size: 20,
                        color: appPurpleColor,
                      ),
                      const SizedBox(width: 15),
                      Text(
                        techStackList[index]['title'],
                        style: TextStyle(
                          color: appPurpleColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          fontFamily: "bold",
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      SizedBox(width: MediaQuery.of(context).size.width / 12),
                      ...List.generate(
                        techStackList[index]['img'].length,
                        (img) => Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 5,
                            horizontal: 10,
                          ),
                          child: Image.asset(
                            techStackList[index]['img'][img],
                            width: 30,
                            height: 30,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
