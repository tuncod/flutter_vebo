import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vebo_flutter/app/vebo_app.dart';
import 'package:vebo_flutter/features/discovery/data/tmdb_repository.dart';

void main() {
  testWidgets('shows VEBO discovery navigation', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          trendingProvider.overrideWith((ref) async => <TmdbItem>[]),
          popularMoviesProvider.overrideWith((ref) async => <TmdbItem>[]),
          popularShowsProvider.overrideWith((ref) async => <TmdbItem>[]),
        ],
        child: const VeboApp(),
      ),
    );

    await tester.pump();

    expect(find.text('VEBO'), findsOneWidget);
    expect(find.text('YOUR WORLD OF STORIES'), findsOneWidget);
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Watchlist'), findsOneWidget);
  });
}
