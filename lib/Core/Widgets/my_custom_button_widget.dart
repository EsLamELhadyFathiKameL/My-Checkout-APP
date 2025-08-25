import 'package:flutter/material.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_styles.dart';

class MyCustomButtonWidget extends StatelessWidget {
  const MyCustomButtonWidget({
    super.key,
    this.onTap,
    required this.text,
    this.isLoading = false,
  });
  final void Function()? onTap;
  final String text;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: ShapeDecoration(
          color: const Color(0xFF34A853),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Center(
          child:
              isLoading
                  ? const CircularProgressIndicator(color: Colors.black)
                  : Text(
                    text,
                    textAlign: TextAlign.center,
                    style: MyCustomStyLes.myStyLe22,
                  ),
        ),
      ),
    );
  }
}
