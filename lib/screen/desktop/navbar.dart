import 'package:flutter/material.dart';
import 'package:portfolio/provider/theme_provider.dart';
import 'package:portfolio/utils/constants.dart';
import 'package:provider/provider.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  bool _isClicked = false;
  int selectedMenu = 0;
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ThemeProvider>(context);
    return AppBar(
      backgroundColor: AppTheme.appBackgroundColorLight(context),
      automaticallyImplyLeading: false,
      elevation: 0,
      title: Text(
        "NIKRAVIN",
        style: TextStyle(
          color: appPurpleColor,
          fontSize: 26,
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
    );
  }
}
