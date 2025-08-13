import 'package:flutter/material.dart';
import 'package:portfolio/model/tech_stack_model.dart';
import 'package:portfolio/utils/constants.dart';

class TechStack extends StatelessWidget {
  const TechStack({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Column(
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
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ...List.generate(techStackListForDesktop.length, (index) {
                return Image.asset(
                  techStackListForDesktop[index],
                  width: 50,
                  height: 50,
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
