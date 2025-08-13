import 'package:flutter/material.dart';
import 'package:portfolio/screen/desktop/about_me.dart';
import 'package:portfolio/screen/desktop/hero_screen.dart';
import 'package:portfolio/screen/desktop/navbar.dart';
import 'package:portfolio/screen/desktop/tech_stack.dart';
import 'package:portfolio/screen/desktop/why_me.dart';
import 'package:portfolio/utils/constants.dart';

class DesktopView extends StatelessWidget {
  const DesktopView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.appBackgroundColorLight(context),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: Navbar(),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              HeroScreen(),
              AboutMe(),
              TechStack(),
              WhyMe(),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
