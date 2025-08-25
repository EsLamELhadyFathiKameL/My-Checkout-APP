import 'package:flutter/material.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_check_icon.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_dashed_line.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_thank_you_master_card.dart';

class MyCustomThankYouViewBody extends StatelessWidget {
  const MyCustomThankYouViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const MyCustomThankYouMasterCard(),
          Positioned(
            left: 20 + 8,
            right: 20 + 8,
            bottom: MediaQuery.of(context).size.height * 0.2 + 20,
            child: const MyCustomDashedLine(),
          ),
          Positioned(
            left: -20,
            bottom: MediaQuery.of(context).size.height * 0.2,
            child: const CircleAvatar(backgroundColor: Colors.white),
          ),
          Positioned(
            right: -20,
            bottom: MediaQuery.of(context).size.height * 0.2,
            child: const CircleAvatar(backgroundColor: Colors.white),
          ),
          const Positioned(
            left: 0,
            right: 0,
            top: -50,
            child: MyCustomCheckIcon(),
          ),
        ],
      ),
    );
  }
}
