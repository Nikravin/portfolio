import 'package:flutter/material.dart';
import 'package:portfolio/provider/theme_provider.dart';
import 'package:provider/provider.dart';

class AppTheme {
  static Color appBackgroundColorLight(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDark;
    return isDark
        ? const Color.fromARGB(255, 0, 16, 43)
        : const Color(0XFFFFFFFF);
  }

  static Color appTextColor(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDark;
    return isDark
        ? const Color(0XFFFFFFFF)
        : const Color.fromARGB(255, 0, 16, 43);
  }
  static Color socialColor(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDark;
    return isDark
        ? const Color(0XFFFFFFFF)
        : const Color.fromARGB(255, 0, 16, 43);
  }
  static Color sidebarBackgroundColor(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDark;
    return isDark
        ? const Color.fromARGB(255, 0, 16, 43)
        : const Color.fromARGB(255, 106, 58, 226);
  }
  static Color sidebarSelecteColor(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDark;
    return isDark
        ? const Color.fromARGB(255, 106, 58, 226)
        : const Color.fromARGB(255, 0, 16, 43);
  }
}

Color appHeadingColorLight = Colors.black;
Color appSubHeadingColorLight = const Color(0xffBCBCBC);
Color appCardColor = const Color.fromARGB(80, 106, 58, 226);
Color appWidgetColor = const Color.fromARGB(255, 0, 16, 43);
Color appBlueColor = const Color.fromARGB(255, 67, 79, 216);
Color appPurpleColor = const Color.fromARGB(255, 106, 58, 226);
LinearGradient appGradient = const LinearGradient(
  colors: [Color.fromARGB(255, 67, 79, 216), Color.fromARGB(255, 106, 58, 226)],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
