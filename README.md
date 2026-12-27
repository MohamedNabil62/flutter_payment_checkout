# flutter_payment_checkout

A checkout and payment UI in Flutter: an order summary, a payment method
picker (card through Stripe, PayPal, Paymob) and a thank-you screen.

## Stack

- Flutter / Dart
- flutter_stripe for the card payment sheet
- flutter_bloc + bloc for state
- Dio for the network layer, dartz for `Either` results
- flutter_svg, font_awesome_flutter for the icons

## Running

Nothing secret is committed: every key is read at build time with
`--dart-define`.

```bash
flutter run \
  --dart-define=STRIPE_PUBLISHABLE_KEY=pk_test_xxx \
  --dart-define=STRIPE_SECRET_KEY=sk_test_xxx \
  --dart-define=PAYPAL_CLIENT_ID=xxx \
  --dart-define=PAYPAL_SECRET_KEY=xxx \
  --dart-define=PAYMOB_API_KEY=xxx \
  --dart-define=PAYMOB_INTEGRATION_ID=123456
```

Without them the app still starts; the provider you pick will just refuse the
payment.

## Notes

- This is a demo, so it calls the Stripe API straight from the app and needs
  the secret key there. A production app keeps `sk_...` on a backend and ships
  only the publishable key.
- The Paymob path builds a payment key and opens the iframe in the browser.
- `flutter analyze` and `flutter test` are clean.

## Structure

```
lib/
  Features/checkout/
    data/          models, repository + implementation
    presentation/  cubit, views and widgets
  core/            api service, stripe service, keys, styles, shared widgets
  paymob_manager/  Paymob payment-key flow
```
