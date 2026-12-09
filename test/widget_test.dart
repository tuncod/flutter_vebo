import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vebo_flutter/app/vebo_app.dart';

void main() {
  testWidgets('shows the VEBO app shell', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: VeboApp()));

    expect(find.text('VEBO'), findsOneWidget);
    expect(find.text('Your watch life, in one place.'), findsOneWidget);
  });
}
