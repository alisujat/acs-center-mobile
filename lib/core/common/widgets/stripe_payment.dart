import 'dart:convert';
import 'package:blog_app/core/utils/shared_prefrences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  Map<String, dynamic>? paymentIntent;

  Future<void> makePayment() async {
    try {
      // 1. Create payment intent on your backend
      final response = await http.post(
        Uri.parse(
            'https://acs-node-api-sujatali271-gmailcoms-projects.vercel.app/api/create-intent'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'amount': 10000, 'currency': 'inr'}),
      );

      final jsonResponse = jsonDecode(response.body);
      final clientSecret = jsonResponse['clientSecret'];

      // 2. Initialize payment sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Test Name',
        ),
      );

      // 3. Display payment sheet
      await Stripe.instance.presentPaymentSheet();

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Payment Successful"),
      ));
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Payment failed: ${e.toString()}"),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stripe Payment")),
      body: Center(
        child: ElevatedButton(
          onPressed: makePayment,
          child: Text("Pay ₹10"),
        ),
      ),
    );
  }
}
