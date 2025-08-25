import 'package:flutter/material.dart';
import 'package:my_checkout_app/Core/Widgets/my_custom_app_bar_widget.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_cart_view_body.dart';

class MyCartView extends StatelessWidget {
  const MyCartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomAPPBarWidget(titLe: "My Cart"),
      body: const MyCustomCartViewBody(),
    );
  }
}
