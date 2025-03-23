import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

class S {
  static S of(BuildContext context) => Localizations.of<S>(context, S)!;

  static final LocalizationsDelegate<S> delegate = _AppLocalizationsDelegate();

  String get hello => Intl.message(
    'Hello',
    name: 'hello',
    desc: 'Greeting message',
  );

  String get welcome => Intl.message(
    'Welcome to our app!',
    name: 'welcome',
    desc: 'Welcome message',
  );
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<S> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar', 'es', 'fr', 'hi'].contains(locale.languageCode);

  @override
  Future<S> load(Locale locale) async {
    Intl.defaultLocale = locale.languageCode;
    return S();
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<S> old) => false;
}
