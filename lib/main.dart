import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:test_payment/checkout.dart';
import 'package:test_payment/payment2.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set publishable key from Stripe dashboard (test key)
  Stripe.publishableKey =
      '';
  // Optionally set merchantIdentifier for Apple Pay, etc.
  // Stripe.merchantIdentifier = 'merchant.com.yourapp';

  await Stripe.instance.applySettings();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: PaymentScreen());
  }
}
