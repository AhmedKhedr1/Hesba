
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hesba/Core/services/shared_preferences_singelton.dart';

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(
  LocaleNotifier.new,
);

class LocaleNotifier extends Notifier<Locale> {
  static const _key = 'app_locale';

  @override
  Locale build() {
    final savedLanguage = Prefs.getString(_key);

    return savedLanguage == 'en'
        ? const Locale('en')
        : const Locale('ar', 'EG');
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await Prefs.setString(_key, locale.languageCode);
  }
}
