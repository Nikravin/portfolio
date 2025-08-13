import 'package:flutter/material.dart';
import 'package:portfolio/screen/mobile/about_me.dart';
import 'package:portfolio/screen/mobile/contact.dart';
import 'package:portfolio/screen/mobile/portfolio.dart';
import 'package:portfolio/utils/constants.dart';

class SidebarPage extends StatefulWidget {
  final String name;
  const SidebarPage({super.key, required this.name});

  @override
  State<SidebarPage> createState() => _SidebarPageState();
}

class _SidebarPageState extends State<SidebarPage> {
  late Widget page;
  String pageName = "";
  @override
  void initState() {
    super.initState();
    if (widget.name == "ABOUT") {
      page = AboutMe();
      pageName = "ABOUT";
    } else if (widget.name == "PORTFOLIO") {
      page = Portfolio();
      pageName = "PORTFOLIO";
    } else if (widget.name == "CONTACT") {
      page = Contact();
      pageName = "CONTACT";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.appBackgroundColorLight(context),
      appBar: AppBar(
        backgroundColor: AppTheme.appBackgroundColorLight(context),
        automaticallyImplyLeading: false,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: appPurpleColor,
              size: 26,
            ),
          ),
        ),
        title: Text(
          pageName,
          style: TextStyle(
            color: appPurpleColor,
            fontSize: 30,
            fontFamily: "bold",
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 50),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: page,
        ),
      ),
    );
  }
}
