import 'package:flutter/material.dart';
import 'package:portfolio/utils/responsive.dart';
import 'package:portfolio/view/desktop_view.dart';
import 'package:portfolio/view/mobile_view.dart';
import 'package:portfolio/view/tablet_view.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (Responsive.isMobile(context)) {
      return const MobileView();
    } else if (Responsive.isTablet(context)) {
      return const TabletView();
    } else {
      return const DesktopView();
    }
  }
}
