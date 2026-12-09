import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import '../config/app_config.dart';

final graphQlClientProvider = Provider<GraphQLClient>((ref) {
  final httpLink = HttpLink(AppConfig.graphQlUrl);

  // Compose the Better Auth link here after verifying the package's
  // session/token API against the existing VEBO auth configuration.
  return GraphQLClient(
    link: httpLink,
    cache: GraphQLCache(store: InMemoryStore()),
  );
});
