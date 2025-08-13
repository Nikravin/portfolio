import 'dart:convert';
import 'package:http/http.dart' as http;

final String owner = "Nikravin";

Future<List<dynamic>> fetchGitHubRepo() async {
  final url = "https://api.github.com/users/$owner/repos";
  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final List<dynamic> getData = json.decode(response.body);
    return getData;
  } else {
    throw Exception('Faild to fetch the repos: ${response.statusCode}');
  }
}
