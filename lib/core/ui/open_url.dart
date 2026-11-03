import 'package:flutter/material.dart';
import 'package:top_dub/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens [url] in the browser, or shows a snackbar when that isn't possible.
Future<void> openExternalUrl(BuildContext context, String url) async {
  final uri = Uri.tryParse(url);
  final opened = uri != null && await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!opened && context.mounted) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).couldNotOpenLink)));
  }
}
