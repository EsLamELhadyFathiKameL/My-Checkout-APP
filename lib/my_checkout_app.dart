import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_api_keys.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/my_cart_view.dart';

void main() async {
  Stripe.publishableKey = MyCustomAPIKeys.kPubLishabLeAPIKey;
  runApp(const MyCheckoutAPP());
}

class MyCheckoutAPP extends StatelessWidget {
  const MyCheckoutAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyCartView(),
    );
  }
}
