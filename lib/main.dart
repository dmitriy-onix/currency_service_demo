import 'dart:async';

import 'package:currency_service_demo/app/app.dart';
import 'package:currency_service_demo/app/app_initialization.dart';
import 'package:flutter/material.dart';

void main() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await Initialization.I.initApp();
      runApp(const App());
    },
    (error, stack) {
      debugPrint('Caught error: $error');
    },
  );
}
