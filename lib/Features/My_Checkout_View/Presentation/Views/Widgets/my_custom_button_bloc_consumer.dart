import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
import 'package:my_checkout_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_api_keys.dart';
import 'package:my_checkout_app/Core/Widgets/my_custom_button_widget.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/My_Amount_ModeL/amount_model.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/My_Amount_ModeL/details.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/My_Item_List_ModeL/item.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/My_Item_List_ModeL/my_item_list_model.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/my_payment_intent_input_model.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Manager/My_Custom_Stripe_Payment_Cubit/my_custom_stripe_payment_cubit.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/my_thank_you_view.dart';

class MyCustomButtonBLocConsumer extends StatelessWidget {
  const MyCustomButtonBLocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<
      MyCustomStripePaymentCubit,
      MyCustomStripePaymentStates
    >(
      listener: (context, state) {
        if (state is MyCustomStripePaymentSuccessState) {
          myCustomALertDiaLogMethod(
            context,
            type: DialogType.success,
            titLe: "Success",
            text: "Payment Processed SuccessfuLLy.",
            btnOkText: "Success",
            btnOkOnPress: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const MyThankYouView()),
              );
            },
          );
        }
        if (state is MyCustomStripePaymentFaiLureState) {
          myCustomALertDiaLogMethod(
            context,
            type: DialogType.error,
            titLe: "Error",
            text: "Payment Processed FaiLure.",
          );
          log("Error: ${state.errorMessage}");
        }
      },
      builder: (context, state) {
        return MyCustomButtonWidget(
          isLoading: state is MyCustomStripePaymentLoadingState ? true : false,
          text: "Continue",
          onTap: () {
            // 1️⃣ Stripe Payment
            MyPaymentIntentInputModeL myPaymentIntentInputModeL =
                MyPaymentIntentInputModeL(
                  amount: 1000,
                  currency: "USD",
                  customerID: MyCustomAPIKeys.kCustomerID,
                );
            BlocProvider.of<MyCustomStripePaymentCubit>(
              context,
            ).myCustomMakeStripePaymentMethod(
              myPaymentIntentInputModeL: myPaymentIntentInputModeL,
            );
            // =========================================================
            // 2️⃣ PayPaL Payment
            /*
            var transactionsData = myCustomGetTransactionsDataMethod();
            Navigator.of(context).push(
              MaterialPageRoute(
                builder:
                    (BuildContext context) => PaypalCheckoutView(
                      sandboxMode: true,
                      clientId: MyCustomAPIKeys.kPayPaLCLientID,
                      secretKey: MyCustomAPIKeys.kPayPaLSecretKey,
                      transactions: [
                        {
                          "amount": transactionsData.amount.toJson(),
                          "description": "The payment transaction description.",
                          "payment_options": {
                          "allowed_payment_method":
                          "INSTANT_FUNDING_SOURCE"
                        },
                          "item_list": transactionsData.itemList.toJson(),
                        },
                      ],
                      note: "Contact us for any questions on your order.",
                      onSuccess: (Map params) async {
                        log("onSuccess: $params");
                        myCustomALertDiaLogMethod(
                          context,
                          type: DialogType.success,
                          titLe: "Success",
                          text: "Payment Processed SuccessfuLLy",
                          btnOkText: "Success",
                          btnOkOnPress: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MyThankYouView(),
                              ),
                            );
                          },
                        );
                      },
                      onError: (error) {
                        log("onError: $error");
                        myCustomALertDiaLogMethod(
                          context,
                          type: DialogType.error,
                          titLe: "Error",
                          text: error,
                        );
                      },
                      onCancel: () {
                        log('cancelled:');
                        Navigator.pop(context);
                      },
                    ),
              ),
            );
            */
          },
        );
      },
    );
  }

  ({MyAmountModeL amount, MyItemListModeL itemList})
  myCustomGetTransactionsDataMethod() {
    var amount = MyAmountModeL(
      total: "100",
      currency: "USD",
      details: MyDetaiLs(subtotal: "100", shipping: "0", shippingDiscount: 0),
    );
    List<MyItem> items = [
      MyItem(name: "Apple", quantity: 4, price: '10', currency: "USD"),
      MyItem(name: "Pineapple", quantity: 5, price: '12', currency: "USD"),
    ];
    var itemList = MyItemListModeL(items: items);
    return (amount: amount, itemList: itemList);
  }
}
