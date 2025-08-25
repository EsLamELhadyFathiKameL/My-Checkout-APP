import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:my_checkout_app/Core/Errors/my_custom_failures.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_stripe_service.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/my_payment_intent_input_model.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/Repos/my_checkout_repo.dart';

class MyCustomCheckoutRepoImpLementation extends MyCustomCheckoutRepo {
  final MyCustomStripeService myCustomStripeService;
  MyCustomCheckoutRepoImpLementation({required this.myCustomStripeService});
  @override
  Future<Either<MyCustomFaiLures, void>> myCustomMakeStripePaymentMethod({
    required MyPaymentIntentInputModeL myPaymentIntentInputModeL,
  }) async {
    try {
      await myCustomStripeService.myCustomMakeStripePaymentMethod(
        myPaymentIntentInputModeL: myPaymentIntentInputModeL,
      );
      return right(null);
    } catch (e) {
      if (e is DioException) {
        return left(MyCustomServerFaiLures.fromDioError(e));
      } else {
        return left(MyCustomServerFaiLures(e.toString()));
      }
    }
  }
}
