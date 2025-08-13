import 'package:flutter/material.dart';
import 'package:portfolio/screen/mobile/footer_screen.dart';
import 'package:portfolio/utils/constants.dart';
import 'package:url_launcher/url_launcher.dart';

class Contact extends StatelessWidget {
  const Contact({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController userEmailAddress = TextEditingController();
    TextEditingController emailSubject = TextEditingController();
    TextEditingController emailBody = TextEditingController();

    Future<void> launchEmail() async {
      final String userEmail = userEmailAddress.text.trim();
      final String subject = Uri.encodeComponent(emailSubject.text.trim());
      final String message = Uri.encodeComponent(
        'From: $userEmail\n\n${emailBody.text.trim()}',
      );

      final Uri emailUri = Uri.parse(
        'mailto:megauravsharma9@gmail.com?subject=$subject&body=$message',
      );

      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);

        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('email send')));
      } else {
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open email app')),
        );
      }
    }

    return SizedBox(
      child: Column(
        children: [
          SizedBox(height: 30),
          Text(
            "Contact With Email",
            style: TextStyle(
              color: AppTheme.appTextColor(context),
              fontSize: 24,
              fontFamily: "bold",
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 30),
          SizedBox(
            child: Column(
              children: [
                const SizedBox(height: 10),
                TextFormField(
                  controller: emailSubject,
                  maxLength: 30,
                  style: TextStyle(
                    color: AppTheme.appBackgroundColorLight(context),
                    fontSize: 16,
                    fontFamily: "bold",
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    counterText: '',
                    filled: true,
                    prefixIcon: Icon(
                      Icons.subject,
                      color: AppTheme.appBackgroundColorLight(context),
                    ),
                    fillColor: AppTheme.appTextColor(context),
                    border: InputBorder.none,
                    hintText: "email subject",
                    hintStyle: TextStyle(
                      color: AppTheme.appBackgroundColorLight(context),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: emailBody,
                  maxLines: 6,
                  style: TextStyle(
                    color: AppTheme.appBackgroundColorLight(context),
                    fontSize: 16,
                    fontFamily: "bold",
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppTheme.appTextColor(context),
                    border: InputBorder.none,
                    hintText: "email body",
                    hintStyle: TextStyle(
                      color: AppTheme.appBackgroundColorLight(context),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    launchEmail();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.appTextColor(context),
                    foregroundColor: AppTheme.appBackgroundColorLight(context),
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const SizedBox(
                    width: 60,
                    child: Row(
                      children: [Text("Send"), Spacer(), Icon(Icons.send)],
                    ),
                  ),
                ),
                const SizedBox(height: 80),
                Row(
                  children: [
                    Icon(Icons.email, color: appSubHeadingColorLight),
                    const SizedBox(width: 10),
                    Text(
                      "megauravsharma9@gmail.com",
                      style: TextStyle(
                        color: appSubHeadingColorLight,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.phone, color: appSubHeadingColorLight),
                    const SizedBox(width: 10),
                    Text(
                      "+91 7982420368",
                      style: TextStyle(
                        color: appSubHeadingColorLight,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          FooterScreen(),
        ],
      ),
    );
  }
}
