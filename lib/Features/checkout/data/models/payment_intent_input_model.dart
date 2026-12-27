class PaymentIntentInputModel {
  final String amount;
  final String currency;
  final String customerId;

  PaymentIntentInputModel(
      {required this.customerId, required this.amount, required this.currency});

  /// Stripe expects the amount in the currency's smallest unit, so a 100 USD
  /// charge is sent as 10000.
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'amount': amount,
      'currency': currency,
      'customer': customerId,
    };
  }
}
