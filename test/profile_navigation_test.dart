import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart' show ValueKey;
import 'package:mapagu_mobprog/main.dart';

void main() {
  testWidgets('Profile tab opens the profile screen', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('profile-name')), findsOneWidget);
    expect(find.text('1,000 followers  ·  500 following'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
