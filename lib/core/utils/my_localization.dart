import 'package:bloc_base/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension MyLocalization on BuildContext {
  AppLocalizations get translate => AppLocalizations.of(this)!;
}
