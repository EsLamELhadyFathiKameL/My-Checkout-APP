import 'package:flutter/material.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_custom_button_bloc_consumer.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_payment_methods_list_view.dart';

class MyCustomPaymentMethodsBottomSheet extends StatelessWidget {
  const MyCustomPaymentMethodsBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 16),
          MyCustomPaymentMethodsListView(),
          SizedBox(height: 32),
          MyCustomButtonBLocConsumer(),
        ],
      ),
    );
  }
}
