import 'package:flutter/material.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_styles.dart';

class MyCustomOrderInfoItem extends StatelessWidget {
  const MyCustomOrderInfoItem({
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
        Text(titLe, style: MyCustomStyLes.myStyLe18),
        const Spacer(),
        Text(vaLue, style: MyCustomStyLes.myStyLe18),
      ],
    );
  }
}
