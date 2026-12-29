import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../l10n/app_localizations.dart';

const appLocalizationDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  _PidginMaterialDelegate(),
  _PidginCupertinoDelegate(),
];

/// Flutter does not ship framework translations for Nigerian Pidgin.
/// Keep common controls consistent with the app's Pidgin catalogue.
class _PidginMaterial extends DefaultMaterialLocalizations {
  const _PidginMaterial();

  @override
  String get cancelButtonLabel => 'Cancel am';
  @override
  String get closeButtonLabel => 'Close am';
  @override
  String get backButtonTooltip => 'Go back';
  @override
  String get searchFieldLabel => 'Find';
  @override
  String get saveButtonLabel => 'Save am';
  @override
  String get datePickerHelpText => 'Pick date';
  @override
  String get timePickerDialHelpText => 'Pick time';
}

class _PidginMaterialDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _PidginMaterialDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'pcm';

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      SynchronousFuture(const _PidginMaterial());

  @override
  bool shouldReload(_PidginMaterialDelegate old) => false;
}

class _PidginCupertino extends DefaultCupertinoLocalizations {
  const _PidginCupertino();

  @override
  String get alertDialogLabel => 'Notice';
  @override
  String get searchTextFieldPlaceholderLabel => 'Find';
  @override
  String get backButtonLabel => 'Go back';
  @override
  String get cancelButtonLabel => 'Cancel am';
}

class _PidginCupertinoDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _PidginCupertinoDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'pcm';

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture(const _PidginCupertino());

  @override
  bool shouldReload(_PidginCupertinoDelegate old) => false;
}
