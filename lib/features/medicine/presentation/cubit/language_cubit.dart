import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medpocket/core/localization/app_strings.dart';

enum LanguageSetting { thai, english }

class LanguageCubit extends Cubit<LanguageSetting> {
  LanguageCubit() : super(LanguageSetting.thai);

  void setLanguage(LanguageSetting language) => emit(language);

  String get currentLanguageName {
    switch (state) {
      case LanguageSetting.thai:
        return 'ภาษาไทย';
      case LanguageSetting.english:
        return 'English';
    }
  }

  String getLanguageDisplayName(LanguageSetting language) {
    switch (language) {
      case LanguageSetting.thai:
        return 'ภาษาไทย';
      case LanguageSetting.english:
        return 'English';
    }
  }

  LanguageCode get _currentLanguageCode {
    return state == LanguageSetting.thai ? LanguageCode.thai : LanguageCode.english;
  }

  String getString(String key) => AppStrings.get(key, _currentLanguageCode);
}