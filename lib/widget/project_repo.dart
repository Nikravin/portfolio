import 'package:flutter/material.dart';
import 'package:portfolio/utils/constants.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ProjectRepo extends StatefulWidget {
  final String repoUrl;
  const ProjectRepo({super.key, required this.repoUrl});

  @override
  State<ProjectRepo> createState() => _ProjectRepoState();
}

class _ProjectRepoState extends State<ProjectRepo> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            setState(() {
              _isLoading = false;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.repoUrl));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
            "NIKRAVIN",
            style: TextStyle(
              color: appPurpleColor,
              fontSize: 30,
              fontFamily: "bold",
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: _isLoading ? Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          color: AppTheme.appBackgroundColorLight(context),
          child: Center(child: CircularProgressIndicator(),),
        ) : WebViewWidget(controller: _controller),
      ),
    );
  }
}
