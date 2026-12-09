import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vebo_flutter/app/vebo_app.dart';

void main(){
  testWidgets('shows VEBO discovery navigation',(tester)async{
    await tester.pumpWidget(const ProviderScope(child:VeboApp()));
    await tester.pump();
    expect(find.text('VEBO'),findsOneWidget);
    expect(find.text('YOUR WORLD OF STORIES'),findsOneWidget);
    expect(find.text('Discover'),findsOneWidget);
    expect(find.text('Search'),findsOneWidget);
    expect(find.text('Watchlist'),findsOneWidget);
  });
}
