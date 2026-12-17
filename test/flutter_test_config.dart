import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Charge la vraie police Roboto du SDK : la police de test par défaut a des
/// lettres beaucoup plus larges et provoquerait de faux débordements.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final root = Platform.environment['FLUTTER_ROOT'];
  final font =
      File('$root/bin/cache/artifacts/material_fonts/Roboto-Regular.ttf');
  if (root != null && font.existsSync()) {
    final data = ByteData.sublistView(font.readAsBytesSync());
    for (final family in ['Roboto', 'monospace']) {
      await (FontLoader(family)..addFont(Future.value(data))).load();
    }
  }
  await testMain();
}
