import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';

/// Announces results that appear without a focus change (search finished, N results).
void announce(BuildContext context, String message) =>
    SemanticsService.sendAnnouncement(View.of(context), message, Directionality.of(context));

/// Shortens non-essential animations when the user asked for reduced motion.
Duration motion(BuildContext context, Duration normal) =>
    MediaQuery.disableAnimationsOf(context) ? Duration.zero : normal;
