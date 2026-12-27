/// Credentials for the payment providers this demo talks to.
///
/// Nothing secret is committed here: every value is read at build time with
/// `--dart-define`, for example
///
/// ```bash
/// flutter run \
///   --dart-define=STRIPE_PUBLISHABLE_KEY=pk_test_xxx \
///   --dart-define=STRIPE_SECRET_KEY=sk_test_xxx \
///   --dart-define=PAYPAL_CLIENT_ID=xxx \
///   --dart-define=PAYPAL_SECRET_KEY=xxx \
///   --dart-define=PAYMOB_API_KEY=xxx \
///   --dart-define=PAYMOB_INTEGRATION_ID=123456
/// ```
///
/// The Stripe secret key is only used because this demo calls the Stripe API
/// straight from the app. A real app keeps that key on a backend and the app
/// calls the backend instead, so the key never ships inside the binary.
abstract class ApiKeys {
  static const String publishableKey =
      String.fromEnvironment('STRIPE_PUBLISHABLE_KEY');
  static const String secretKey = String.fromEnvironment('STRIPE_SECRET_KEY');
  static const String clientID = String.fromEnvironment('PAYPAL_CLIENT_ID');
  static const String paypalSecretKey =
      String.fromEnvironment('PAYPAL_SECRET_KEY');
}
