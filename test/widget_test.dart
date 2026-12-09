import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vebo_flutter/app/vebo_app.dart';

void main() {
  testWidgets('shows the redesigned VEBO home screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: VeboApp()));
    await tester.pumpAndSettle();

    expect(find.text('VEBO'), findsOneWidget);
    expect(find.text('YOUR WORLD OF STORIES'), findsOneWidget);
    expect(find.text('A fresh start.'), findsOneWidget);
    expect(find.text('DEVELOPER PREVIEW'), findsOneWidget);
  });
}
