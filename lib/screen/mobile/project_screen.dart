import 'package:flutter/material.dart';
import 'package:portfolio/model/git_repo.dart';
import 'package:portfolio/utils/constants.dart';
import 'package:portfolio/widget/project_card.dart';
import 'package:visibility_detector/visibility_detector.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  bool _isVisible = false;
  List<dynamic> _myRepos = [];

  getOnLoad() async {
    List<dynamic> repos = await fetchGitHubRepo();
    setState(() {
      _myRepos = repos;
    });
  }

  @override
  void initState() {
    super.initState();
    getOnLoad();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 50),
          Text(
            "PROJECTS",
            style: TextStyle(
              fontSize: 30,
              color: AppTheme.appTextColor(context),
              fontFamily: "bold",
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: VisibilityDetector(
              key: const Key('project_counter'),
              onVisibilityChanged: (info) {
                if (info.visibleFraction > 0.5 && !_isVisible) {
                  setState(() {
                    _isVisible = true;
                  });
                }
              },
              child: Center(
                child: _isVisible
                    ? TweenAnimationBuilder(
                        tween: IntTween(begin: 0, end: _myRepos.length),
                        duration: const Duration(seconds: 3),
                        builder: (context, value, child) => Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '$value+',
                              style: TextStyle(
                                color: appPurpleColor,
                                fontFamily: "bold",
                                fontSize: 80,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              "Projects\nCompleted.",
                              style: TextStyle(
                                color: AppTheme.appTextColor(context),
                                fontFamily: "bold",
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      )
                    : const SizedBox(height: 100),
              ),
            ),
          ),
          const SizedBox(height: 30),
          ...List.generate(
            _myRepos.length >= 3 ? 3 : _myRepos.length,
            (index) => ProjectCard(
              title: _myRepos[index]["name"] ?? "No title",
              description: _myRepos[index]["description"] ?? "No description",
              techStack: (_myRepos[index]["topics"] as List<dynamic>? ?? []).cast<String>() ,
              repoUrl: _myRepos[index]["html_url"] ?? "No url",
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
