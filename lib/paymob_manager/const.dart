/// Paymob credentials, read at build time with `--dart-define`
/// (`PAYMOB_API_KEY` and `PAYMOB_INTEGRATION_ID`).
/// See `core/utils/api_keys.dart` for the full list.
abstract class KConstants {
  static const String apiKey = String.fromEnvironment('PAYMOB_API_KEY');
  static const int cardPaymentMethodIntegrationId =
      int.fromEnvironment('PAYMOB_INTEGRATION_ID');
}
