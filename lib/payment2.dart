import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool _isGooglePayAvailable = false;

  @override
  void initState() {
    super.initState();
    _checkGooglePayAvailability();
  }

  Future<void> _checkGooglePayAvailability() async {
    try {
      bool isAvailable = await Stripe.instance.isPlatformPaySupported(
        googlePay: IsGooglePaySupportedParams(
          supportsTapToPay: true,
          existingPaymentMethodRequired: true
          // supportsTapToPay: bool.fromEnvironment(),
        ),
      );
      setState(() {
        _isGooglePayAvailable = isAvailable;
      });
    } catch (e) {
      print('Error checking Google Pay availability: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _initPaymentSheet,
              child: const Text('Pay with Card'),
            ),
            if (_isGooglePayAvailable)
              ElevatedButton(
                onPressed: _payWithGooglePay,
                child: const Text('Pay with Google Pay'),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _initPaymentSheet() async {
    // Your code to create PaymentIntent and initialize PaymentSheet here
  }

  Future<void> _payWithGooglePay() async {
    // You can just call the same PaymentSheet after enabling Google Pay
    try {
      await _initPaymentSheet();
      await Stripe.instance.presentPaymentSheet();
    } catch (e) {
      print('Payment failed: $e');
    }
  }
}
