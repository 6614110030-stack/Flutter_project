import 'package:flutter_bloc/flutter_bloc.dart';

enum ThemeModeSetting { light, dark, system }

class SettingsState {
  final ThemeModeSetting theme;
  final bool notificationSound;

  SettingsState({
    required this.theme,
    this.notificationSound = true,
  });

  SettingsState copyWith({
    ThemeModeSetting? theme,
    bool? notificationSound,
  }) {
    return SettingsState(
      theme: theme ?? this.theme,
      notificationSound: notificationSound ?? this.notificationSound,
    );
  }
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(SettingsState(theme: ThemeModeSetting.system));

  void setTheme(ThemeModeSetting mode) => emit(state.copyWith(theme: mode));
  void setNotificationSound(bool enabled) => emit(state.copyWith(notificationSound: enabled));
}
