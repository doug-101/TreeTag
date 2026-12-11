// primary_selection.dart, handles primary selection copy/paste for Linux.
// TreeTag, an information storage program with an automatic tree structure.
// Copyright (c) 2026, Douglas W. Bell.
// Free software, GPL v2 or later.

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class PrimarySelection {
  static const _channel = MethodChannel('org.bellz.treetag');

  /// Writes [text] to the Linux primary selection (GDK_SELECTION_PRIMARY).
  ///
  /// Ignores non-Linux platforms or empty strings.
  static Future<void> setText(String text) async {
    if (kIsWeb || !Platform.isLinux || text.isEmpty) return;

    try {
      await _channel.invokeMethod('setPrimary', text);
    } on PlatformException catch (e) {
      debugPrint('Failed to set primary selection: $e');
    }
  }

  /// Reads text from the Linux primary selection (GDK_SELECTION_PRIMARY).
  ///
  /// Ruturns null from non-Linux platforms.
  static Future<String?> getText() async {
    if (kIsWeb || !Platform.isLinux) return null;

    try {
      return await _channel.invokeMethod<String>('getPrimary');
    } on PlatformException catch (e) {
      debugPrint('Failed to get primary selection: $e');
      return null;
    }
  }
}
