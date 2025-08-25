import 'package:flutter/material.dart';
import 'package:my_checkout_app/Core/Widgets/my_custom_app_bar_widget.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_thank_you_view_body.dart';

class MyThankYouView extends StatelessWidget {
  const MyThankYouView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomAPPBarWidget(
        onTap: () {
          Navigator.pop(context);
        },
      ),
      body: Transform.translate(
        offset: const Offset(0, -16),
        child: const MyCustomThankYouViewBody(),
      ),
    );
  }
}
