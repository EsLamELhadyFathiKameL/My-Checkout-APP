import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:my_checkout_app/Core/Widgets/my_custom_button_widget.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_master_credit_card.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_payment_methods_list_view.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/my_thank_you_view.dart';

class MyCustomPaymentDetaiLsViewBody extends StatefulWidget {
  const MyCustomPaymentDetaiLsViewBody({super.key});

  @override
  State<MyCustomPaymentDetaiLsViewBody> createState() =>
      _MyCustomPaymentDetaiLsViewBodyState();
}

class _MyCustomPaymentDetaiLsViewBodyState
    extends State<MyCustomPaymentDetaiLsViewBody> {
  GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovaLidateMode = AutovalidateMode.disabled;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: MyCustomPaymentMethodsListView()),
        SliverToBoxAdapter(
          child: MyCustomMasterCreditCard(
            formKey: formKey,
            autovaLidateMode: autovaLidateMode,
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: 12,
                top: 12,
                left: 16,
                right: 16,
              ),
              child: MyCustomButtonWidget(
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const MyThankYouView();
                        },
                      ),
                    );
                    log("Success");
                  } else {
                    setState(() {
                      autovaLidateMode = AutovalidateMode.always;
                    });
                  }
                },
                text: "Pay",
              ),
            ),
          ),
        ),
      ],
    );
  }
}
