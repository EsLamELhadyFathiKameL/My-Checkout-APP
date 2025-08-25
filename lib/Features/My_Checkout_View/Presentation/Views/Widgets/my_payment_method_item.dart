import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MyCustomPaymentMethodItem extends StatelessWidget {
  const MyCustomPaymentMethodItem({
    super.key,
    this.isActive = false,
    required this.image,
  });
  final bool isActive;
  final String image;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 62,
      width: 103,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(
            color: isActive ? const Color(0xFF34A853) : Colors.grey,
            width: 2,
          ),
        ),
        shadows: [
          BoxShadow(
            color: isActive ? const Color(0xFF34A853) : Colors.white,
            blurRadius: 4,
            offset: const Offset(0, 0),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Center(
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
          child: SvgPicture.asset(
            image,
            colorFilter: const ColorFilter.mode(
              Colors.black,
              BlendMode.overlay,
            ),
          ),
        ),
      ),
    );
  }
}
