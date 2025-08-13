import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:portfolio/model/sidebar.dart';
import 'package:portfolio/screen/mobile/sidebar_page.dart';
import 'package:portfolio/utils/constants.dart';

class Sidebar extends StatefulWidget {
  const Sidebar({super.key});

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  int selectedMenu = 0;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.sidebarBackgroundColor(context),
      child: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: IconButton(
                    onPressed: () => Scaffold.of(context).closeDrawer(),
                    icon: Icon(Icons.arrow_back_ios_new, color: appPurpleColor),
                  ),
                ),
                const SizedBox(width: 20),
              ],
            ),
            const SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  ...List.generate(
                    sideBarModel.length,
                    (index) => FadeInLeft(
                      delay: Duration(milliseconds: (index + 1) * 100),
                      child: Stack(
                        children: [
                          selectedMenu == index
                              ? Positioned(
                                  height: 56,
                                  width: 250,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppTheme.sidebarSelecteColor(
                                        context,
                                      ),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                )
                              : SizedBox(),
                          ListTile(
                            onTap: () {
                              setState(() {
                                selectedMenu = index;
                              });
                              if (sideBarModel[index]["name"] == "HOME") {
                                Scaffold.of(context).closeDrawer();
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SidebarPage(
                                      name: sideBarModel[index]["name"],
                                    ),
                                  ),
                                );
                              }
                            },
                            splashColor: Colors.transparent,
                            leading: Icon(
                              sideBarModel[index]["icon"],
                              size: 26,
                              color: Colors.white,
                            ),
                            title: Text(
                              sideBarModel[index]["name"],
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                                fontFamily: "bold",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "MADE WITH",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "bold",
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(width: 5),
                Image.asset("assets/images/heart.png", width: 16, height: 16),
                const SizedBox(width: 5),
                Text(
                  "BY",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "bold",
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              "GAURAV SHARMA",
              style: TextStyle(
                color: Colors.white,
                fontFamily: "bold",
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
