import 'package:dio/dio.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_api_keys.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_api_service.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/My_EphemeraL_key_ModeL/my_ephemeral_key_model.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/My_Payment_Intent_ModeL/my_payment_intent_model.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/my_init_payment_sheet_model.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/my_payment_intent_input_model.dart';

class MyCustomStripeService {
  final MyCustomAPIService myCustomAPIService;

  MyCustomStripeService({required this.myCustomAPIService});
  Future<MyPaymentIntentModeL> myCustomCreatePaymentIntentMethod({
    required MyPaymentIntentInputModeL myPaymentIntentInputModeL,
  }) async {
    var response = await myCustomAPIService.myCustomPostRequestMethod(
      urL: "https://api.stripe.com/v1/payment_intents",
      body: myPaymentIntentInputModeL.toJson(),
      contentType: Headers.formUrlEncodedContentType,
      token: MyCustomAPIKeys.kSecretAPIKey,
    );
    MyPaymentIntentModeL myPaymentIntentModeL = MyPaymentIntentModeL.fromJson(
      response.data,
    );
    return myPaymentIntentModeL;
  }

  Future<void> myCustomInitPaymentSheetMethod({
    required MyInitPaymentSheetModeL myInitPaymentSheetModeL,
  }) async {
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret:
            myInitPaymentSheetModeL.paymentIntentCLientSecret,
        customerEphemeralKeySecret: myInitPaymentSheetModeL.ephemeraLKeySecret,
        customerId: myInitPaymentSheetModeL.customerID,
        merchantDisplayName: "FLutter Stripe Store",
      ),
    );
  }

  Future<void> myCustomPresentPaymentSheetMethod() async {
    await Stripe.instance.presentPaymentSheet();
  }

  Future<void> myCustomMakeStripePaymentMethod({
    required MyPaymentIntentInputModeL myPaymentIntentInputModeL,
  }) async {
    var myPaymentIntentModeL = await myCustomCreatePaymentIntentMethod(
      myPaymentIntentInputModeL: myPaymentIntentInputModeL,
    );
    var myEphemeraLKeySecret = await myCustomCreateEphemeraLKeyMethod(
      customerID: myPaymentIntentModeL.customer!,
    );
    var myInitPaymentSheetModeL = MyInitPaymentSheetModeL(
      paymentIntentCLientSecret: myPaymentIntentModeL.clientSecret!,
      ephemeraLKeySecret: myEphemeraLKeySecret.secret!,
      customerID: myPaymentIntentModeL.customer,
    );
    await myCustomInitPaymentSheetMethod(
      myInitPaymentSheetModeL: myInitPaymentSheetModeL,
    );
    await myCustomPresentPaymentSheetMethod();
  }

  Future<MyEphemeraLKeyModeL> myCustomCreateEphemeraLKeyMethod({
    required String customerID,
  }) async {
    var response = await myCustomAPIService.myCustomPostRequestMethod(
      urL: "https://api.stripe.com/v1/ephemeral_keys",
      body: {"customer": customerID},
      contentType: Headers.formUrlEncodedContentType,
      token: MyCustomAPIKeys.kSecretAPIKey,
      headers: {
        "Authorization": "Bearer ${MyCustomAPIKeys.kSecretAPIKey}",
        "Stripe-Version": "2025-02-24.acacia",
      },
    );
    MyEphemeraLKeyModeL myEphemeraLKeyModeL = MyEphemeraLKeyModeL.fromJson(
      response.data,
    );
    return myEphemeraLKeyModeL;
  }
}
