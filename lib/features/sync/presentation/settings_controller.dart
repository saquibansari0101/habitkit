import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/github_service.dart';

part 'settings_controller.g.dart';

@riverpod
class SettingsController extends _$SettingsController {
  @override
  FutureOr<void> build() {
    // Initial state is empty/idle
  }

  Future<bool> connect(String token, String owner, String repo) async {
    state = const AsyncValue.loading();
    try {
      final service = ref.read(githubServiceProvider);
      final isValid = await service.verifyConnection(token, owner, repo);
      
      if (isValid) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('github_token', token);
        await prefs.setString('repo_owner', owner);
        await prefs.setString('repo_name', repo);
        state = const AsyncValue.data(null);
        return true;
      } else {
        state = const AsyncValue.error('Connection failed: Invalid credentials or repo not found', StackTrace.empty);
        return false;
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  Future<void> disconnect() async {
     final prefs = await SharedPreferences.getInstance();
     await prefs.remove('github_token');
     await prefs.remove('repo_owner');
     await prefs.remove('repo_name');
  }
}
