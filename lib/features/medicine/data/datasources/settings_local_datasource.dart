import 'package:shared_preferences/shared_preferences.dart';

abstract class SettingsLocalDataSource {
  Future<int?> getThemeMode();
  Future<void> setThemeMode(int mode);
  Future<bool> getOnboardingDone();
  Future<void> setOnboardingDone(bool done);
}

class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  final SharedPreferences prefs;
  SettingsLocalDataSourceImpl(this.prefs);

  @override
  Future<int?> getThemeMode() async => prefs.getInt('theme_mode');

  @override
  Future<void> setThemeMode(int mode) async => prefs.setInt('theme_mode', mode);

  @override
  Future<bool> getOnboardingDone() async => prefs.getBool('onboarding_done') ?? false;

  @override
  Future<void> setOnboardingDone(bool done) async => prefs.setBool('onboarding_done', done);
}
