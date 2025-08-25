import 'package:dartz/dartz.dart';
import 'package:my_checkout_app/Core/Errors/my_custom_failures.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/my_payment_intent_input_model.dart';

abstract class MyCustomCheckoutRepo {
  Future<Either<MyCustomFaiLures, void>> myCustomMakeStripePaymentMethod({
    required MyPaymentIntentInputModeL myPaymentIntentInputModeL,
  });
}
