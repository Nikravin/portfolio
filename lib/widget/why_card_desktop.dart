import 'package:flutter/material.dart';
import 'package:portfolio/utils/constants.dart';

class WhyCardDesktop extends StatelessWidget {
  final String title, subtitle;
  final IconData myIcon;
  const WhyCardDesktop({
    super.key,
    required this.title,
    required this.subtitle,
    required this.myIcon,
  });

  void _showDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.appBackgroundColorLight(context),
          content: SizedBox(
            width: MediaQuery.of(context).size.width / 4,
            height: 500,
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.close,
                        color: AppTheme.appTextColor(context),
                        size: 28,
                      ),
                    ),
                  ],
                ),
                Icon(myIcon, size: 100, color: appPurpleColor),
                const SizedBox(height: 30),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.appTextColor(context),
                    fontSize: 24,
                    fontFamily: "bold",
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  subtitle,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: const Color.fromARGB(255, 146, 146, 146),
                    fontSize: 20,
                    fontFamily: "bold",
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          image: AssetImage("assets/images/card.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Stack(
          children: [
            Positioned(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(myIcon, color: Colors.white, size: 40),
                    const SizedBox(height: 10),
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: "bold",
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              right: 20,
              child: GestureDetector(
                onTap: () {
                  _showDetails(context);
                },
                child: Container(
                  width: 70,
                  height: 25,
                  decoration: BoxDecoration(
                    // color: Colors.amber,
                    border: Border(
                      bottom: BorderSide(width: 0.5, color: Colors.white),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Details",
                      style: TextStyle(
                        letterSpacing: 2,
                        color: Colors.white,
                        fontSize: 14,
                        fontFamily: "bold",
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
