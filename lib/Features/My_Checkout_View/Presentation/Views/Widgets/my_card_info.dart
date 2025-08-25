import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MyCustomCardInfo extends StatelessWidget {
  const MyCustomCardInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 305,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 22),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            "Images/Credit_Card.svg",
            colorFilter: const ColorFilter.mode(
              Colors.black,
              BlendMode.overlay,
            ),
          ),
          const SizedBox(width: 23),
          const Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "Credit Card ",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w400,
                    height: 0,
                  ),
                ),
                TextSpan(
                  text: "Mastercard **42",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w400,
                    height: 0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
