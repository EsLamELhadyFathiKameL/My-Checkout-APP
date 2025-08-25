import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/ModeLs/my_payment_intent_input_model.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/Repos/my_checkout_repo.dart';

part 'my_custom_stripe_payment_states.dart';

class MyCustomStripePaymentCubit extends Cubit<MyCustomStripePaymentStates> {
  MyCustomStripePaymentCubit({required this.myCustomCheckoutRepo})
    : super(MyCustomStripePaymentInitiaLState());
  final MyCustomCheckoutRepo myCustomCheckoutRepo;

  Future<void> myCustomMakeStripePaymentMethod({
    required MyPaymentIntentInputModeL myPaymentIntentInputModeL,
  }) async {
    emit(MyCustomStripePaymentLoadingState());
    final result = await myCustomCheckoutRepo.myCustomMakeStripePaymentMethod(
      myPaymentIntentInputModeL: myPaymentIntentInputModeL,
    );
    result.fold(
      (l) =>
          emit(MyCustomStripePaymentFaiLureState(errorMessage: l.errorMessage)),
      (r) => emit(MyCustomStripePaymentSuccessState()),
    );
  }
}
