import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:portfolio/utils/constants.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterScreen extends StatefulWidget {
  const FooterScreen({super.key});

  @override
  State<FooterScreen> createState() => _FooterScreenState();
}

class _FooterScreenState extends State<FooterScreen> {
  Future<void> _socialUrl(Uri url) async {
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(url, mode: LaunchMode.inAppBrowserView);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          const SizedBox(height: 50),
          Text(
            "FOLLOW ME ON SOCIAL MEDIA",
            style: TextStyle(
              color: AppTheme.appTextColor(context),
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () {
                  _socialUrl(Uri.parse("https://www.instagram.com/nikravin"));
                },
                child: SvgPicture.asset(
                  "assets/images/insta.svg",
                  height: 52,
                  width: 52,
                  colorFilter: ColorFilter.mode(
                    AppTheme.socialColor(context),
                    BlendMode.srcIn,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  _socialUrl(Uri.parse("https://github.com/Nikravin"));
                },
                child: SvgPicture.asset(
                  "assets/images/github.svg",
                  height: 40,
                  width: 40,
                  colorFilter: ColorFilter.mode(
                    AppTheme.socialColor(context),
                    BlendMode.srcIn,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  _socialUrl(
                    Uri.parse("https://www.linkedin.com/in/nikravin/"),
                  );
                },
                child: SvgPicture.asset(
                  "assets/images/linkedin.svg",
                  height: 37,
                  width: 37,
                  colorFilter: ColorFilter.mode(
                    AppTheme.socialColor(context),
                    BlendMode.srcIn,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  _socialUrl(Uri.parse("https://x.com/menikravin"));
                },
                child: SvgPicture.asset(
                  "assets/images/x.svg",
                  height: 45,
                  width: 45,
                  colorFilter: ColorFilter.mode(
                    AppTheme.socialColor(context),
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "MADE WITH",
                style: TextStyle(
                  color: appPurpleColor,
                  fontFamily: "bold",
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 5),
              Image.asset("assets/images/heart.png", width: 16, height: 16),
              const SizedBox(width: 5),
              Text(
                "BY",
                style: TextStyle(
                  color: appPurpleColor,
                  fontFamily: "bold",
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Text(
            "GAURAV SHARMA",
            style: TextStyle(
              color: appPurpleColor,
              fontFamily: "bold",
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
