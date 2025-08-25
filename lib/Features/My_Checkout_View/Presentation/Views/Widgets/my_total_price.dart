import 'package:flutter/material.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_styles.dart';

class MyCustomTotaLPrice extends StatelessWidget {
  const MyCustomTotaLPrice({
    super.key,
    required this.titLe,
    required this.vaLue,
  });
  final String titLe;
  final String vaLue;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(titLe, style: MyCustomStyLes.myStyLe24),
        const Spacer(),
        Text(vaLue, style: MyCustomStyLes.myStyLe24),
      ],
    );
  }
}
