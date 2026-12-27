import 'package:dio/dio.dart';

import 'const.dart';

/// Thrown when one of the calls that build a Paymob payment key fails.
class PaymobException implements Exception {
  const PaymobException(this.message);

  final String message;

  @override
  String toString() => 'PaymobException: $message';
}

/// Builds the payment key that the Paymob iframe needs: authentication token,
/// then an order, then the key itself.
class PaymobManager {
  PaymobManager({Dio? dio}) : _dio = dio ?? Dio();

  final Dio _dio;

  /// [amount] is in major units (pounds); Paymob expects the smallest unit.
  Future<String> getPaymentKey(int amount, String currency) async {
    final amountCents = (100 * amount).toString();
    try {
      final authenticationToken = await _getAuthenticationToken();
      final orderId = await _getOrderId(
        authenticationToken: authenticationToken,
        amount: amountCents,
        currency: currency,
      );
      return await _getPaymentKey(
        authenticationToken: authenticationToken,
        orderId: orderId.toString(),
        amount: amountCents,
        currency: currency,
      );
    } on DioException catch (error) {
      throw PaymobException(
        'Could not create a Paymob payment key: ${error.message}',
      );
    }
  }

  Future<String> _getAuthenticationToken() async {
    final response = await _dio.post<dynamic>(
      'https://accept.paymob.com/api/auth/tokens',
      data: <String, dynamic>{'api_key': KConstants.apiKey},
    );
    return _readField<String>(response, 'token');
  }

  Future<int> _getOrderId({
    required String authenticationToken,
    required String amount,
    required String currency,
  }) async {
    final response = await _dio.post<dynamic>(
      'https://accept.paymob.com/api/ecommerce/orders',
      data: <String, dynamic>{
        'auth_token': authenticationToken,
        'amount_cents': amount,
        'currency': currency,
        'delivery_needed': 'false',
        'items': <dynamic>[],
      },
    );
    return _readField<int>(response, 'id');
  }

  Future<String> _getPaymentKey({
    required String authenticationToken,
    required String orderId,
    required String amount,
    required String currency,
  }) async {
    final response = await _dio.post<dynamic>(
      'https://accept.paymob.com/api/acceptance/payment_keys',
      data: <String, dynamic>{
        'expiration': 3600,
        'auth_token': authenticationToken,
        'order_id': orderId,
        'integration_id': KConstants.cardPaymentMethodIntegrationId,
        'amount_cents': amount,
        'currency': currency,
        'billing_data': <String, dynamic>{
          'first_name': 'Mohamed',
          'last_name': 'Nabil',
          'email': 'claudette09@exa.com',
          'phone_number': '+201095974599',
          // Optional fields; Paymob accepts "NA".
          'apartment': 'NA',
          'floor': 'NA',
          'street': 'NA',
          'building': 'NA',
          'shipping_method': 'NA',
          'postal_code': 'NA',
          'city': 'NA',
          'country': 'NA',
          'state': 'NA',
        },
      },
    );
    return _readField<String>(response, 'token');
  }

  /// Reads [key] from a Paymob response and fails loudly when it is missing,
  /// instead of throwing a bare type error on a null cast.
  T _readField<T>(Response<dynamic> response, String key) {
    final data = response.data;
    if (data is! Map<String, dynamic> || data[key] is! T) {
      throw PaymobException('Paymob response did not contain "$key".');
    }
    return data[key] as T;
  }
}
