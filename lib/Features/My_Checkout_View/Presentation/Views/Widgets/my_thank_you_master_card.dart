import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_styles.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_card_info.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_total_price.dart';

import 'my_payment_item_info.dart';

class MyCustomThankYouMasterCard extends StatelessWidget {
  const MyCustomThankYouMasterCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color: const Color(0xFFD9D9D9),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 50, left: 16, right: 16),
        child: Column(
          children: [
            const Text(
              "Thank You!",
              textAlign: TextAlign.center,
              style: MyCustomStyLes.myStyLe25,
            ),
            const Text(
              "Your Transaction Was SuccessfuL",
              textAlign: TextAlign.center,
              style: MyCustomStyLes.myStyLe18,
            ),
            const SizedBox(height: 20),
            const MyCustomPaymentItemInfo(titLe: "Date", vaLue: "03/17/2025"),
            const SizedBox(height: 10),
            const MyCustomPaymentItemInfo(titLe: "Time", vaLue: "01:30 PM"),
            const SizedBox(height: 10),
            const MyCustomPaymentItemInfo(titLe: "To", vaLue: "Sam Louis"),
            const Divider(height: 30, thickness: 2),
            const MyCustomTotaLPrice(titLe: "TotaL", vaLue: r"$50.97"),
            const SizedBox(height: 20),
            const MyCustomCardInfo(),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(FontAwesomeIcons.barcode, size: 64),
                Container(
                  width: 113,
                  height: 58,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Center(
                    child: Text(
                      "PAID",
                      textAlign: TextAlign.center,
                      style: MyCustomStyLes.myStyLe24.copyWith(
                        color: const Color(0xff34A853),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: MediaQuery.sizeOf(context).height * .05),
          ],
        ),
      ),
    );
  }
}
