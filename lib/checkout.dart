import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  CheckoutPageState createState() => CheckoutPageState();
}

class CheckoutPageState extends State<CheckoutPage> {
  bool loading = false;

  Future<Map<String, dynamic>> _createPaymentIntent(int amount) async {
    // Your cloud function URL (use the function URL from firebase deploy)
    final url = Uri.parse(
      'https://us-central1-hbgapp-c3c88.cloudfunctions.net/createPaymentIntent',
    );
    final resp = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'amount': amount, 'currency': 'usd'}),
    );
    return jsonDecode(resp.body);
  }

  Future<void> pay() async {
    setState(() => loading = true);
    try {
      // Example: $5.00 => amount 500 cents
      final paymentData = await _createPaymentIntent(500);
      final clientSecret = paymentData['clientSecret'];

      // Initialize Payment Sheet
      // await Stripe.instance.initPaymentSheet(
      //   paymentSheetParameters: SetupPaymentSheetParameters(
      //     paymentIntentClientSecret: clientSecret,
      //     // Customize UI and merchant display name
      //     merchantDisplayName: 'Example, Inc.',
      //   ),
      // );

await Stripe.instance.initPaymentSheet(
  paymentSheetParameters: SetupPaymentSheetParameters(
    paymentIntentClientSecret: clientSecret, // From your Firebase function
    merchantDisplayName: 'HabitBeGone',
    style: ThemeMode.light,
    googlePay: const PaymentSheetGooglePay(
      merchantCountryCode: 'US', // change to your country
      testEnv: true,              // set to false in production
    ),
    applePay: const PaymentSheetApplePay(
      merchantCountryCode: 'US',
    ),
  ),
);


      // Present
      await Stripe.instance.presentPaymentSheet();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Payment complete!')));
    } catch (e) {
      print('Payment error: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Payment failed: $e')));
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Center(
        child: ElevatedButton(
          onPressed: loading ? null : pay,
          child: loading ? CircularProgressIndicator() : Text('Pay \$5'),
        ),
      ),
    );
  }
}
