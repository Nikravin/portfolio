import 'package:flutter/material.dart';
import 'package:portfolio/screen/mobile/about_me.dart';
import 'package:portfolio/screen/mobile/appbar.dart';
import 'package:portfolio/screen/mobile/footer_screen.dart';
import 'package:portfolio/screen/mobile/hero_screen.dart';
import 'package:portfolio/screen/mobile/project_screen.dart';
import 'package:portfolio/screen/mobile/tech_stack.dart';
import 'package:portfolio/screen/mobile/why_me.dart';
import 'package:portfolio/utils/constants.dart';
import 'package:portfolio/widget/sidebar.dart';

class MobileView extends StatelessWidget {
  const MobileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.appBackgroundColorLight(context),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: MyAppbar(),
      ),
      drawer: Sidebar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              HeroScreen(),
              AboutMe(),
              TechStack(),
              WhyMe(),
              ProjectScreen(),
              FooterScreen(),
            ],
          ),
        ),
      ),
    );
  }
}
