import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';

/// Shared HTTP client for REST-style endpoints, uploads, and platform APIs.
///
/// GraphQL requests use [graphQlClientProvider] instead. Better Auth session
/// cookies/tokens must be integrated deliberately; don't assume this Dio
/// instance shares the auth package's session store.
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: const {
        'Accept': 'application/json',
      },
    ),
  );

  ref.onDispose(() => dio.close());

  return dio;
});
