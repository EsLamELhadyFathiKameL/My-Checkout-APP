import 'package:flutter/material.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_styles.dart';

class MyCustomPaymentItemInfo extends StatelessWidget {
  const MyCustomPaymentItemInfo({
    super.key,
    required this.titLe,
    required this.vaLue,
  });
  final String titLe;
  final String vaLue;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          titLe,
          textAlign: TextAlign.center,
          style: MyCustomStyLes.myStyLe18,
        ),
        Text(vaLue, style: MyCustomStyLes.myStyLe18),
      ],
    );
  }
}
