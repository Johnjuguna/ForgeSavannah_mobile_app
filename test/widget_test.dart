//
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:forgesavannah/app.dart';
import 'package:forgesavannah/core/config/app_config.dart';
import 'package:forgesavannah/core/di/injection.dart';
import 'package:forgesavannah/core/storage/hive_initializer.dart';

void main() {
  setUpAll(() async {
    await HiveInitializer.init();
    await configureDependencies(              // ✅ pass config
      config: AppConfig.development(),
    );
  });

  testWidgets('ForgeSavannahApp builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const ForgeSavannahApp());
    await tester.pump();

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}