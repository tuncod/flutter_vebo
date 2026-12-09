class AppConfig {
  AppConfig._();

  static const apiBaseUrl = String.fromEnvironment(
    'VEBO_API_URL',
    defaultValue: 'https://vebo-eta.vercel.app/api',
  );

  static const graphQlUrl = String.fromEnvironment(
    'VEBO_GRAPHQL_URL',
    defaultValue: 'https://vebo-eta.vercel.app/api/graphql',
  );

  static const authBaseUrl = String.fromEnvironment(
    'VEBO_AUTH_URL',
    defaultValue: 'https://vebo-eta.vercel.app/api/auth',
  );
}
