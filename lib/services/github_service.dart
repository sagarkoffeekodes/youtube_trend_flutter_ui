import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;

class GithubService {
  String? _username;
  String? _repo;
  String? _branch;
  String? _defaultRegion;

  Future<void> loadConfig() async {
    final raw = await rootBundle.loadString('assets/config.json');
    final data = jsonDecode(raw);
    _username = data['github_username'];
    _repo = data['repo'];
    _branch = data['branch'];
    _defaultRegion = data['default_region'];
  }

  String get defaultRegion => _defaultRegion ?? 'IN';

  Future<String> fetchTrendingMarkdown({required String date}) async {
    final u = _username ?? '';
    final r = _repo ?? '';
    final b = _branch ?? 'main';
    final url =
        'https://raw.githubusercontent.com/$u/$r/$b/trending/$date-trends.md';
    final res = await http.get(Uri.parse(url));
    if (res.statusCode != 200) {
      throw Exception('Report not found for $date. HTTP ${res.statusCode}');
    }
    return res.body;
  }
}
