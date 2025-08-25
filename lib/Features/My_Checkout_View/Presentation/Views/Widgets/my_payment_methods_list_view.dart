import 'package:flutter/material.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_payment_method_item.dart';

class MyCustomPaymentMethodsListView extends StatefulWidget {
  const MyCustomPaymentMethodsListView({super.key});

  @override
  State<MyCustomPaymentMethodsListView> createState() =>
      _MyCustomPaymentMethodsListViewState();
}

class _MyCustomPaymentMethodsListViewState
    extends State<MyCustomPaymentMethodsListView> {
  final List<String> myPaymentMethodsItemsList = const [
    "Images/Card.svg",
    "Images/PayPaL.svg",
  ];
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: ListView.builder(
        itemCount: myPaymentMethodsItemsList.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(
              onTap: () {
                activeIndex = index;
                setState(() {});
              },
              child: MyCustomPaymentMethodItem(
                image: myPaymentMethodsItemsList[index],
                isActive: activeIndex == index,
              ),
            ),
          );
        },
      ),
    );
  }
}
