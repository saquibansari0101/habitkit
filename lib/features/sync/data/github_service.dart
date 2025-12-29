import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'github_service.g.dart';

@riverpod
GithubService githubService(Ref ref) {
  return GithubService();
}

class GithubService {
  static const String _baseUrl = 'https://api.github.com';

  Future<String?> get _token async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('github_token');
  }

  Future<String?> get _repoOwner async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('repo_owner');
  }

  Future<String?> get _repoName async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('repo_name');
  }

  Map<String, String> _headers(String token) {
    return {
      'Authorization': 'token $token',
      'Accept': 'application/vnd.github.v3+json',
      'X-GitHub-Api-Version': '2022-11-28',
    };
  }

  /// Verifies if the token and repo are valid
  Future<bool> verifyConnection(String token, String owner, String repo) async {
    print('🔍 Verifying connection...');
    print('   Owner: $owner');
    print('   Repo: $repo');
    print('   Token: ${token.substring(0, 10)}...');

    final url = '$_baseUrl/repos/$owner/$repo';
    print('   URL: $url');

    try {
      final response = await http.get(Uri.parse(url), headers: _headers(token));

      print('   Response status: ${response.statusCode}');
      print(
        '   Response body: ${response.body.substring(0, response.body.length > 200 ? 200 : response.body.length)}',
      );

      return response.statusCode == 200;
    } catch (e) {
      print('   ❌ Error: $e');
      return false;
    }
  }

  /// Fetches a file content from the repo
  Future<String?> getFileContent(String path) async {
    final token = await _token;
    final owner = await _repoOwner;
    final repo = await _repoName;

    if (token == null || owner == null || repo == null) return null;

    final response = await http.get(
      Uri.parse('$_baseUrl/repos/$owner/$repo/contents/$path'),
      headers: _headers(token),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final content = json['content'].toString().replaceAll('\n', '');
      return utf8.decode(base64.decode(content));
    } else if (response.statusCode == 404) {
      return null;
    } else {
      throw Exception('Failed to load file: ${response.statusCode}');
    }
  }

  /// Creates or updates a file
  Future<void> saveFile(String path, String content, String message) async {
    final token = await _token;
    final owner = await _repoOwner;
    final repo = await _repoName;

    if (token == null || owner == null || repo == null) {
      throw Exception('GitHub credentials not set');
    }

    // First check if file exists to get the SHA (needed for update)
    String? sha;
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/repos/$owner/$repo/contents/$path'),
        headers: _headers(token),
      );
      if (response.statusCode == 200) {
        sha = jsonDecode(response.body)['sha'];
      }
    } catch (_) {}

    final body = {
      'message': message,
      'content': base64.encode(utf8.encode(content)),
      if (sha != null) 'sha': sha,
    };

    final putResponse = await http.put(
      Uri.parse('$_baseUrl/repos/$owner/$repo/contents/$path'),
      headers: _headers(token),
      body: jsonEncode(body),
    );

    if (putResponse.statusCode != 200 && putResponse.statusCode != 201) {
      throw Exception('Failed to save file: ${putResponse.body}');
    }
  }
}
