import 'package:flutter/material.dart';
import 'package:portfolio/provider/theme_provider.dart';
import 'package:portfolio/utils/constants.dart';
import 'package:provider/provider.dart';

class MyAppbar extends StatefulWidget {
  const MyAppbar({super.key});

  @override
  State<MyAppbar> createState() => _MyAppbarState();
}

class _MyAppbarState extends State<MyAppbar> {
  bool _isClicked = false;
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ThemeProvider>(context);
    return AppBar(
      backgroundColor: AppTheme.appBackgroundColorLight(context),
      automaticallyImplyLeading: false,
      elevation: 0,
      leading: Builder(
        builder: (context) => IconButton(
          onPressed: () => Scaffold.of(context).openDrawer(),
          icon: Icon(Icons.arrow_forward_ios, color: appPurpleColor, size: 26),
        ),
      ),
      title: Text(
        "NIKRAVIN",
        style: TextStyle(
          color: appPurpleColor,
          fontSize: 30,
          fontFamily: "bold",
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            setState(() {
              _isClicked = !_isClicked;
            });
            provider.setTheme();
          },
          icon: _isClicked
              ? Icon(Icons.light_mode, size: 26, color: appPurpleColor)
              : Icon(Icons.dark_mode, size: 26, color: appPurpleColor),
        ),
      ],
      centerTitle: true,
    );
  }
}
