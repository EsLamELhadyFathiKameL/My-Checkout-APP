import 'package:flutter/material.dart';
import 'package:my_checkout_app/Core/Widgets/my_custom_app_bar_widget.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_payment_details_view_body.dart';

class MyPaymentDetaiLsView extends StatelessWidget {
  const MyPaymentDetaiLsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomAPPBarWidget(
        titLe: "Payment DetaiLs",
        onTap: () {
          Navigator.pop(context);
        },
      ),
      body: const MyCustomPaymentDetaiLsViewBody(),
    );
  }
}
